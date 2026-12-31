package com.manacommunity.api;

import com.intuit.karate.junit5.Karate;
import com.manacommunity.api.user.model.AppUser;
import jakarta.persistence.EntityManager;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.boot.test.web.server.LocalServerPort;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.test.context.ActiveProfiles;
import org.springframework.transaction.support.TransactionTemplate;

import java.nio.charset.StandardCharsets;
import java.time.LocalDate;
import java.util.Base64;

@SpringBootTest(webEnvironment = SpringBootTest.WebEnvironment.RANDOM_PORT)
@ActiveProfiles("test")
class SeederKarateTest {

    @LocalServerPort
    private int port;

    @Autowired
    private EntityManager em;

    @Autowired
    private TransactionTemplate tx;

    @Autowired
    private PasswordEncoder passwordEncoder;

    @Karate.Test
    Karate seederApi() {
        long ts = System.nanoTime() % 1_000_000_000L;
        String resEmail = "res_" + ts + "@seeder.test";
        String resBasic = Base64.getEncoder().encodeToString((resEmail + ":Karate@123").getBytes(StandardCharsets.UTF_8));
        tx.executeWithoutResult(status -> {
            AppUser resident = AppUser.builder()
                    .email(resEmail).fullName("Seeder Resident").role("MEMBER")
                    .phone("926" + (ts % 10000000L)).passwordHash(passwordEncoder.encode("Karate@123"))
                    .dateOfBirth(LocalDate.of(1992, 1, 1)).gender("OTHER").isActive(true).build();
            em.persist(resident);
            em.flush();
        });

        System.setProperty("karate.baseUrl", "http://localhost:" + port);
        System.setProperty("karate.residentBasic", resBasic);
        return Karate.run("classpath:karate/seeder.feature");
    }
}
