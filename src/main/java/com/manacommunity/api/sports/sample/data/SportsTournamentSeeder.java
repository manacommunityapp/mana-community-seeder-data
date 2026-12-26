package com.manacommunity.api.sports.sample.data;

import com.manacommunity.api.model.Community;
import com.manacommunity.api.service.sample.data.CommunitySeeder;
import com.manacommunity.api.service.sample.data.UserSeeder;
import com.manacommunity.api.sports.model.SportsEvent;
import com.manacommunity.api.sports.model.SportsEventStatus;
import com.manacommunity.api.sports.model.SportsTournament;
import com.manacommunity.api.sports.repository.SportsEventRegistrationRepository;
import com.manacommunity.api.sports.repository.SportsEventRepository;
import com.manacommunity.api.sports.repository.SportsTournamentRepository;
import com.manacommunity.api.user.model.AppUser;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.context.annotation.Profile;
import org.springframework.core.env.Environment;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

/**
 * SportsTournamentSeeder — Seeds the parent tournament: 'LE Emperians Sports fest 2K26'
 * extracted from the production dump, and links all 45 sub-events.
 */
@Profile({"local", "test", "test-seed"})
@Slf4j
@Service
@RequiredArgsConstructor
public class SportsTournamentSeeder {

    public static final String TOURNAMENT_NAME = "LE Emperians Sports fest 2K26";
    public static final String LEGACY_TOURNAMENT_NAME = "LE 2026 Season Fest";

    private final SportsTournamentRepository tournamentRepo;
    private final SportsEventRepository sportsEventRepo;
    private final SportsEventRegistrationRepository regRepo;
    private final CommunitySeeder communitySeeder;
    private final UserSeeder userSeeder;
    private final Environment environment;

    private boolean isGuardIgnored() {
        return environment != null && Boolean.TRUE.equals(environment.getProperty("app.seed.ignore-registration-guard", Boolean.class, false));
    }

    @Transactional
    public void seed() {
        java.util.List<String> profiles = environment != null ? java.util.Arrays.asList(environment.getActiveProfiles()) : java.util.List.of();
        if (profiles.contains("prod") || (!profiles.contains("local") && !profiles.contains("test-seed"))) {
            log.warn("Safety guard: SportsTournamentSeeder cannot run outside 'local' or 'test-seed' profiles. Aborting.");
            return;
        }

        long registrationCount = regRepo != null ? regRepo.count() : 0;
        if (registrationCount > 0 && !isGuardIgnored()) {
            log.warn("SAFETY GUARD TRIGGERED: {} user registrations exist in database. " +
                     "Never wiping tournament sample data or deleting tournaments when user registrations exist. Skipping tournament seeding.", registrationCount);
            return;
        }

        log.info("Seeding tournament sample data: '{}' matching production dump...", TOURNAMENT_NAME);
        Community leCommunity = communitySeeder.getLeCommunity();

        // 1. Clean legacy tournaments if present
        List<String> namesToClean = List.of(LEGACY_TOURNAMENT_NAME, "LE 2026 Summer Champ", "LE 2026 Winter Cup");
        for (String name : namesToClean) {
            tournamentRepo.findAll().stream()
                    .filter(tn -> tn.getName() != null && tn.getName().equalsIgnoreCase(name))
                    .toList()
                    .forEach(existing -> {
                        List<SportsEvent> linkedEvents = sportsEventRepo.findByTournamentId(existing.getId());
                        for (SportsEvent e : linkedEvents) {
                            e.setTournament(null);
                            sportsEventRepo.save(e);
                        }
                        sportsEventRepo.flush();
                        try {
                            tournamentRepo.delete(existing);
                            tournamentRepo.flush();
                            log.info("✓ Cleaned existing legacy tournament: {}", name);
                        } catch (Exception e) {
                            log.warn("Could not delete legacy tournament {}: {}", name, e.getMessage());
                        }
                    });
        }

        // 2. Find or create parent tournament fresh matching dump
        SportsTournament tournament = tournamentRepo.findAll().stream()
                .filter(tn -> tn.getName() != null && tn.getName().equalsIgnoreCase(TOURNAMENT_NAME))
                .findFirst()
                .orElse(null);

        AppUser sunil = userSeeder != null ? userSeeder.getSunil() : null;

        if (tournament == null) {
            tournament = SportsTournament.builder()
                    .name(TOURNAMENT_NAME)
                    .description("Lakshmi's Emperia Annual Sports Season Fest 2K26 featuring 45 events across Badminton, Table Tennis, Chess, Carrom, Volleyball, Cricket, Basketball, and Skating.")
                    .eventDateStart(LocalDate.of(2026, 11, 14))
                    .eventDateEnd(LocalDate.of(2027, 1, 24))
                    .registrationDateStart(LocalDate.of(2026, 11, 2))
                    .registrationDateEnd(LocalDate.of(2026, 11, 8))
                    .maxParticipants(1000)
                    .contactName("Sunil Kumar Reddy")
                    .contactNumber("8801357225")
                    .contactEmail("kskreddy1989@gmail.com")
                    .allowAdminChat(false)
                    .startTime("09:00")
                    .dueTime("22:00")
                    .otherContacts("[{\"title\":\"C Coordinator\",\"name\":\"Phanindra kumar a\",\"detail\":\"Flat 706, Block C, Ph: 9490687971\"},{\"title\":\"D Coordinator\",\"name\":\"Anil Kumar ARS\",\"detail\":\"Flat 904, Block D, Ph: 9248320843\"}]")
                    .bannerImage("")
                    .registrationStatus(SportsEventStatus.valueOf("REGISTRATION_CLOSED"))
                    .sportsEvents(new ArrayList<>())
                    .sponsors(new ArrayList<>())
                    .community(leCommunity)
                    .createdBy(sunil)
                    .createdAt(LocalDateTime.now())
                    .updatedAt(LocalDateTime.now())
                    .build();
        } else {
            tournament.setDescription("Lakshmi's Emperia Annual Sports Season Fest 2K26 featuring 45 events across Badminton, Table Tennis, Chess, Carrom, Volleyball, Cricket, Basketball, and Skating.");
            tournament.setEventDateStart(LocalDate.of(2026, 11, 14));
            tournament.setEventDateEnd(LocalDate.of(2027, 1, 24));
            tournament.setRegistrationDateStart(LocalDate.of(2026, 11, 2));
            tournament.setRegistrationDateEnd(LocalDate.of(2026, 11, 8));
            tournament.setMaxParticipants(1000);
            tournament.setContactName("Sunil Kumar Reddy");
            tournament.setContactNumber("8801357225");
            tournament.setContactEmail("kskreddy1989@gmail.com");
            tournament.setStartTime("09:00");
            tournament.setDueTime("22:00");
            tournament.setOtherContacts("[{\"title\":\"C Coordinator\",\"name\":\"Phanindra kumar a\",\"detail\":\"Flat 706, Block C, Ph: 9490687971\"},{\"title\":\"D Coordinator\",\"name\":\"Anil Kumar ARS\",\"detail\":\"Flat 904, Block D, Ph: 9248320843\"}]");
            tournament.setCommunity(leCommunity);
            if (sunil != null) {
                tournament.setCreatedBy(sunil);
            }
            tournament.setUpdatedAt(LocalDateTime.now());
        }
        tournament = tournamentRepo.save(tournament);

        // 3. Link all community sports events to this tournament
        List<SportsEvent> allEvents = sportsEventRepo.findAll();
        int linkedCount = 0;
        for (SportsEvent event : allEvents) {
            if ((event.getTournament() == null || event.getTournament().getId().equals(tournament.getId())) 
                    && event.getCommunity() != null && event.getCommunity().getId().equals(leCommunity.getId())) {
                event.setTournament(tournament);
                sportsEventRepo.save(event);
                linkedCount++;
            }
        }
        sportsEventRepo.flush();

        log.info("✓ Tournament '{}' seeded and linked with {} sports events.", TOURNAMENT_NAME, linkedCount);
    }
}
