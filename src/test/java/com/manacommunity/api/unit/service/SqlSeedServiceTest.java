package com.manacommunity.api.unit.service;

import com.manacommunity.api.service.sample.SqlSeedService;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.ArgumentCaptor;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.springframework.core.env.Environment;
import org.springframework.jdbc.core.JdbcTemplate;

import java.util.List;
import java.util.Map;

import static org.assertj.core.api.Assertions.assertThat;
import static org.mockito.ArgumentMatchers.anyString;
import static org.mockito.Mockito.*;

@ExtendWith(MockitoExtension.class)
@DisplayName("SqlSeedService Unit Tests")
class SqlSeedServiceTest {

    @Mock private JdbcTemplate jdbcTemplate;
    @Mock private Environment environment;

    @Test
    @DisplayName("Blocks reference and scenario execution when prod profile is active")
    void blocksInProdProfile() {
        when(environment.getActiveProfiles()).thenReturn(new String[]{"prod"});
        SqlSeedService service = new SqlSeedService(jdbcTemplate, environment);

        assertThat(service.loadReferenceData().get("status")).isEqualTo("BLOCKED");
        assertThat(service.loadAllScenarios().get("status")).isEqualTo("BLOCKED");
        assertThat(service.loadScenario("01_household_flats").get("status")).isEqualTo("BLOCKED");

        verify(jdbcTemplate, never()).execute(anyString());
    }

    @Test
    @DisplayName("Rejects path traversal and invalid scenario script names")
    void rejectsInvalidScenarioNames() {
        when(environment.getActiveProfiles()).thenReturn(new String[]{"test-seed"});
        SqlSeedService service = new SqlSeedService(jdbcTemplate, environment);

        assertThat(service.loadScenario("../application.yaml").get("status")).isEqualTo("ERROR");
        assertThat(service.loadScenario("bad;drop table x").get("status")).isEqualTo("ERROR");
        assertThat(service.loadScenario("does_not_exist").get("status")).isEqualTo("ERROR");

        verify(jdbcTemplate, never()).execute(anyString());
    }

    @Test
    @DisplayName("Strips psql backslash meta-commands when loading 01_reference_data.sql and syncs sequences")
    void stripsBackslashCommandsAndSyncsSequences() {
        when(environment.getActiveProfiles()).thenReturn(new String[]{"test-seed"});
        SqlSeedService service = new SqlSeedService(jdbcTemplate, environment);

        Map<String, Object> result = service.loadReferenceData();

        assertThat(result.get("status")).isEqualTo("SUCCESS");
        ArgumentCaptor<String> sqlCaptor = ArgumentCaptor.forClass(String.class);
        verify(jdbcTemplate, times(2)).execute(sqlCaptor.capture());

        String refSql = sqlCaptor.getAllValues().get(0);
        assertThat(refSql).doesNotContain("\n\\restrict");
        assertThat(refSql).doesNotContain("\n\\unrestrict");
        assertThat(refSql).contains("service_domain");

        String syncSql = sqlCaptor.getAllValues().get(1);
        assertThat(syncSql).contains("setval");
    }

    @Test
    @DisplayName("Executes all 12 scenarios in sorted filename order followed by sequence sync")
    void loadsAllScenariosInOrder() {
        when(environment.getActiveProfiles()).thenReturn(new String[]{"test-seed"});
        SqlSeedService service = new SqlSeedService(jdbcTemplate, environment);

        Map<String, Object> result = service.loadAllScenarios();

        assertThat(result.get("status")).isEqualTo("SUCCESS");
        assertThat(result.get("count")).isEqualTo(12);
        @SuppressWarnings("unchecked")
        List<String> scripts = (List<String>) result.get("scripts");
        assertThat(scripts.get(0)).isEqualTo("01_household_flats.sql");
        assertThat(scripts.get(11)).isEqualTo("12_finops_forensics_recovery_localization.sql");
        // 12 scenario executions + 1 sequence sync
        verify(jdbcTemplate, times(13)).execute(anyString());
    }
}
