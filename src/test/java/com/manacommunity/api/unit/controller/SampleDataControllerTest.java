package com.manacommunity.api.unit.controller;

import com.manacommunity.api.controller.SampleDataController;
import com.manacommunity.api.service.sample.SampleDataService;
import com.manacommunity.api.service.sample.SqlSeedService;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;

import java.util.Map;

import static org.assertj.core.api.Assertions.assertThat;
import static org.mockito.Mockito.when;

@ExtendWith(MockitoExtension.class)
@DisplayName("SampleDataController SQL Endpoint Unit Tests")
class SampleDataControllerTest {

    @Mock private SampleDataService sampleDataService;
    @Mock private SqlSeedService sqlSeedService;

    @Test
    @DisplayName("Returns 200 OK on successful reference, scenarios, and single scenario seeding")
    void returnsOkOnSuccess() {
        when(sqlSeedService.loadReferenceData()).thenReturn(Map.of("status", "SUCCESS"));
        when(sqlSeedService.loadAllScenarios()).thenReturn(Map.of("status", "SUCCESS", "count", 12));
        when(sqlSeedService.loadScenario("03_hr_workforce")).thenReturn(Map.of("status", "SUCCESS"));

        SampleDataController controller = new SampleDataController(sampleDataService, sqlSeedService);

        assertThat(controller.seedReferenceData().getStatusCode()).isEqualTo(HttpStatus.OK);
        assertThat(controller.seedAllScenarios().getStatusCode()).isEqualTo(HttpStatus.OK);
        assertThat(controller.seedScenario("03_hr_workforce").getStatusCode()).isEqualTo(HttpStatus.OK);
    }

    @Test
    @DisplayName("Returns 400 Bad Request when SqlSeedService returns ERROR")
    void returnsBadRequestOnError() {
        when(sqlSeedService.loadReferenceData()).thenReturn(Map.of("status", "ERROR", "message", "boom"));
        when(sqlSeedService.loadAllScenarios()).thenReturn(Map.of("status", "ERROR", "message", "boom"));
        when(sqlSeedService.loadScenario("bad")).thenReturn(Map.of("status", "ERROR", "message", "invalid"));

        SampleDataController controller = new SampleDataController(sampleDataService, sqlSeedService);

        ResponseEntity<Map<String, Object>> r1 = controller.seedReferenceData();
        ResponseEntity<Map<String, Object>> r2 = controller.seedAllScenarios();
        ResponseEntity<Map<String, Object>> r3 = controller.seedScenario("bad");

        assertThat(r1.getStatusCode()).isEqualTo(HttpStatus.BAD_REQUEST);
        assertThat(r2.getStatusCode()).isEqualTo(HttpStatus.BAD_REQUEST);
        assertThat(r3.getStatusCode()).isEqualTo(HttpStatus.BAD_REQUEST);
    }
}
