package com.manacommunity.api.service.sample;

import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.context.annotation.Profile;
import org.springframework.core.io.ClassPathResource;
import org.springframework.core.io.Resource;
import org.springframework.core.io.support.PathMatchingResourcePatternResolver;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Service;

import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.nio.charset.StandardCharsets;
import java.util.*;
import java.util.stream.Collectors;

/**
 * Executes classpath reference and scenario SQL scripts safely via JDBC.
 * Automatically strips psql-only backslash meta-commands (such as restrict/unrestrict).
 */
@Slf4j
@Service
@Profile({"local", "test", "test-seed"})
@RequiredArgsConstructor
public class SqlSeedService {

    private static final String REFERENCE_SCRIPT = "db/reference/01_reference_data.sql";
    private static final String SCENARIOS_PATTERN = "classpath:db/scenarios/*.sql";
    private static final String SYNC_SEQUENCES_SCRIPT = "db/sync_sequences.sql";

    private final JdbcTemplate jdbcTemplate;
    private final org.springframework.core.env.Environment environment;

    private boolean isProdActive() {
        return environment != null && Arrays.asList(environment.getActiveProfiles()).contains("prod");
    }

    public Map<String, Object> loadReferenceData() {
        if (isProdActive()) {
            return Map.of("status", "BLOCKED", "message", "SQL seeding is blocked in 'prod' profile.");
        }
        try {
            executeSqlResource(new ClassPathResource(REFERENCE_SCRIPT));
            syncSequencesSafely();
            return Map.of("status", "SUCCESS", "script", REFERENCE_SCRIPT);
        } catch (Exception e) {
            log.error("Failed to execute reference SQL script {}", REFERENCE_SCRIPT, e);
            return Map.of("status", "ERROR", "script", REFERENCE_SCRIPT, "message", e.getMessage());
        }
    }

    public Map<String, Object> loadAllScenarios() {
        if (isProdActive()) {
            return Map.of("status", "BLOCKED", "message", "SQL seeding is blocked in 'prod' profile.");
        }
        List<String> executed = new ArrayList<>();
        try {
            PathMatchingResourcePatternResolver resolver = new PathMatchingResourcePatternResolver();
            Resource[] resources = resolver.getResources(SCENARIOS_PATTERN);
            Arrays.sort(resources, Comparator.comparing(r -> Objects.toString(r.getFilename(), "")));
            for (Resource resource : resources) {
                executeSqlResource(resource);
                executed.add(resource.getFilename());
            }
            syncSequencesSafely();
            return Map.of("status", "SUCCESS", "count", executed.size(), "scripts", executed);
        } catch (Exception e) {
            log.error("Failed while executing scenario scripts (completed={})", executed, e);
            return Map.of("status", "ERROR", "completed", executed, "message", e.getMessage());
        }
    }

    public Map<String, Object> loadScenario(String name) {
        if (isProdActive()) {
            return Map.of("status", "BLOCKED", "message", "SQL seeding is blocked in 'prod' profile.");
        }
        if (name == null || !name.matches("[a-zA-Z0-9_-]+(\\.sql)?")) {
            return Map.of("status", "ERROR", "message", "Invalid scenario script name.");
        }
        String fileName = name.endsWith(".sql") ? name : name + ".sql";
        String path = "db/scenarios/" + fileName;
        ClassPathResource resource = new ClassPathResource(path);
        if (!resource.exists()) {
            return Map.of("status", "ERROR", "message", "Scenario script not found: " + fileName);
        }
        try {
            executeSqlResource(resource);
            syncSequencesSafely();
            return Map.of("status", "SUCCESS", "script", fileName);
        } catch (Exception e) {
            log.error("Failed to execute scenario script {}", fileName, e);
            return Map.of("status", "ERROR", "script", fileName, "message", e.getMessage());
        }
    }

    private void executeSqlResource(Resource resource) throws Exception {
        String sql;
        try (BufferedReader reader = new BufferedReader(new InputStreamReader(resource.getInputStream(), StandardCharsets.UTF_8))) {
            sql = reader.lines()
                    .filter(line -> !line.stripLeading().startsWith("\\"))
                    .collect(Collectors.joining("\n"));
        }
        log.info("Executing SQL seed resource: {}", resource.getFilename());
        jdbcTemplate.execute(sql);
        log.info("✓ Executed SQL seed resource: {}", resource.getFilename());
    }

    private void syncSequencesSafely() {
        ClassPathResource syncScript = new ClassPathResource(SYNC_SEQUENCES_SCRIPT);
        if (!syncScript.exists()) {
            return;
        }
        try {
            executeSqlResource(syncScript);
        } catch (Exception e) {
            log.warn("Could not synchronize sequences after SQL seed: {}", e.getMessage());
        }
    }
}
