package com.manacommunity.api.sports.sample.data;

import com.manacommunity.api.model.Community;
import com.manacommunity.api.service.sample.data.CommunitySeeder;
import com.manacommunity.api.service.sample.data.UserSeeder;
import com.manacommunity.api.sports.model.*;
import com.manacommunity.api.sports.repository.*;
import com.manacommunity.api.user.model.AppUser;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.context.annotation.Profile;
import org.springframework.core.env.Environment;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.*;

/**
 * SportsEventSeeder — Seeds the 45 sports events extracted from the production dump
 * for 'LE Emperians Sports fest 2K26' across Badminton, Table Tennis, Chess, Carrom,
 * Volleyball, Cricket, Basketball, and Skating.
 */
@Slf4j
@Service
@Profile({"local", "test", "test-seed"})
@RequiredArgsConstructor
public class SportsEventSeeder {

    private final SportsEventRepository sportsEventRepo;
    private final SportsEventRegistrationRepository regRepo;
    private final SportsNotificationSchedulerRepository notificationSchedulerRepo;
    private final SportsAuctionConfigRepository auctionConfigRepo;
    private final SportsAuctionConfigCategoryRepository auctionConfigCategoryRepo;
    private final SportsAuctionDisputeCommitteeRepository auctionCommitteeRepo;
    private final SportsAuctionTeamRepository auctionTeamRepo;
    private final SportsAuctionPlayerRepository auctionPlayerRepo;
    private final SportsAuctionBidRepository auctionBidRepo;
    private final SportsAuctionSessionLogRepository auctionSessionLogRepo;
    private final SportsTournamentConfigRepository tournamentConfigRepo;
    private final Environment environment;

    private final CommunitySeeder communitySeeder;
    private final SportsMetaSeeder sportsMetaSeeder;
    private final SportsVenueSeeder venueSeeder;
    private final UserSeeder userSeeder;
    private final SportsPlayerCategorySeeder playerCategorySeeder;

    private boolean isGuardIgnored() {
        return environment != null && Boolean.TRUE.equals(environment.getProperty("app.seed.ignore-registration-guard", Boolean.class, false));
    }

    @Transactional
    public void seed() {
        java.util.List<String> profiles = environment != null ? java.util.Arrays.asList(environment.getActiveProfiles()) : java.util.List.of();
        if (profiles.contains("prod") || (!profiles.contains("local") && !profiles.contains("test-seed"))) {
            log.warn("Safety guard: SportsEventSeeder cannot run outside 'local' or 'test-seed' profiles. Aborting.");
            return;
        }

        long totalRegistrations = regRepo.count();
        if (totalRegistrations > 0 && !isGuardIgnored()) {
            log.warn("SAFETY GUARD TRIGGERED: {} user registrations exist in database. " +
                     "Never wiping data (regRepo.deleteAll) or re-creating events when user registrations exist.", totalRegistrations);
            return;
        }

        log.info("Seeding 45 community sports events matching production dump...");

        Community leCommunity = communitySeeder.getLeCommunity();
        AppUser sunil = userSeeder.getSunil();

        // #2: Badminton — U12 - Boys
        seedEvent(
            "Badminton — U12 - Boys - Singles",
            "Badminton",
            venueSeeder.getVenueByName("LE Badminton Court"),
            sunil,
            leCommunity,
            List.of("Kid's Under 12"),
            SportsEvent.MatchFormat.SINGLES,
            SportsEvent.TournamentType.KNOCKOUT_SINGLE,
            SportsEventStatus.REGISTRATION_CLOSED,
            5, 11,
            "ALL",
            LocalDate.of(2015, 1, 25),
            true, true, true, false, false
        );
        // #3: Badminton — U12 - Girls-Singles
        seedEvent(
            "Badminton — U12 - Girls-Singles",
            "Badminton",
            venueSeeder.getVenueByName("LE Badminton Court"),
            sunil,
            leCommunity,
            List.of("Girl's Under 12"),
            SportsEvent.MatchFormat.SINGLES,
            SportsEvent.TournamentType.KNOCKOUT_SINGLE,
            SportsEventStatus.REGISTRATION_CLOSED,
            5, 11,
            "FEMALE",
            LocalDate.of(2015, 1, 1),
            true, true, true, false, false
        );
        // #6: Badminton — Mens
        seedEvent(
            "Badminton — Mens - Singles",
            "Badminton",
            venueSeeder.getVenueByName("LE Badminton Court"),
            sunil,
            leCommunity,
            List.of("Men's Above 19-39"),
            SportsEvent.MatchFormat.SINGLES,
            SportsEvent.TournamentType.KNOCKOUT_SINGLE,
            SportsEventStatus.REGISTRATION_CLOSED,
            19, 39,
            "MALE",
            LocalDate.of(1987, 1, 1),
            true, true, true, false, false
        );
        // #7: Badminton — Womens
        seedEvent(
            "Badminton — Womens - Singles",
            "Badminton",
            venueSeeder.getVenueByName("LE Badminton Court"),
            sunil,
            leCommunity,
            List.of("Women's Above 19-40"),
            SportsEvent.MatchFormat.SINGLES,
            SportsEvent.TournamentType.KNOCKOUT_SINGLE,
            SportsEventStatus.REGISTRATION_CLOSED,
            20, 39,
            "FEMALE",
            LocalDate.of(1987, 1, 1),
            true, true, true, false, false
        );
        // #8: Badminton — Senior Mens
        seedEvent(
            "Badminton — Senior Mens - Singles",
            "Badminton",
            venueSeeder.getVenueByName("LE Badminton Court"),
            sunil,
            leCommunity,
            List.of("Men's Above 39"),
            SportsEvent.MatchFormat.SINGLES,
            SportsEvent.TournamentType.KNOCKOUT_SINGLE,
            SportsEventStatus.REGISTRATION_CLOSED,
            40, 50,
            "MALE",
            LocalDate.of(1976, 1, 1),
            true, true, true, false, false
        );
        // #9: Badminton — Senior Womens
        seedEvent(
            "Badminton — Senior Womens - Singles",
            "Badminton",
            venueSeeder.getVenueByName("LE Badminton Court"),
            sunil,
            leCommunity,
            List.of("Women's Above 40"),
            SportsEvent.MatchFormat.SINGLES,
            SportsEvent.TournamentType.KNOCKOUT_SINGLE,
            SportsEventStatus.REGISTRATION_CLOSED,
            40, 60,
            "FEMALE",
            LocalDate.of(1966, 1, 1),
            true, true, true, false, false
        );
        // #12: Badminton — U19 - Boys
        seedEvent(
            "Badminton — U19 - Boys - Doubles",
            "Badminton",
            venueSeeder.getVenueByName("LE Badminton Court"),
            sunil,
            leCommunity,
            List.of("Boy's Under 19"),
            SportsEvent.MatchFormat.DOUBLES,
            SportsEvent.TournamentType.KNOCKOUT_SINGLE,
            SportsEventStatus.REGISTRATION_CLOSED,
            12, 18,
            "MALE",
            LocalDate.of(2008, 1, 25),
            true, true, true, false, false
        );
        // #13: Badminton — U19 - Girls-Doubles
        seedEvent(
            "Badminton — U19 - Girls-Doubles",
            "Badminton",
            venueSeeder.getVenueByName("LE Badminton Court"),
            sunil,
            leCommunity,
            List.of("Girl's 12-19"),
            SportsEvent.MatchFormat.DOUBLES,
            SportsEvent.TournamentType.KNOCKOUT_SINGLE,
            SportsEventStatus.REGISTRATION_CLOSED,
            12, 19,
            "FEMALE",
            LocalDate.of(2007, 1, 1),
            true, true, true, false, false
        );
        // #15: Badminton — Womens
        seedEvent(
            "Badminton — Womens - Doubles",
            "Badminton",
            venueSeeder.getVenueByName("LE Badminton Court"),
            sunil,
            leCommunity,
            List.of("Women's Above 19-40"),
            SportsEvent.MatchFormat.DOUBLES,
            SportsEvent.TournamentType.KNOCKOUT_SINGLE,
            SportsEventStatus.REGISTRATION_CLOSED,
            20, 39,
            "FEMALE",
            LocalDate.of(1987, 1, 1),
            true, true, true, false, false
        );
        // #17: Table Tennis — U12 -  Girls
        seedEvent(
            "Table Tennis — U12 -  Girls",
            "Table Tennis",
            venueSeeder.getVenueByName("LE Table Tennis - 01"),
            sunil,
            leCommunity,
            List.of("Kid's Under 12"),
            SportsEvent.MatchFormat.SINGLES,
            SportsEvent.TournamentType.KNOCKOUT_SINGLE,
            SportsEventStatus.REGISTRATION_CLOSED,
            5, 11,
            "ALL",
            LocalDate.of(2015, 1, 25),
            true, true, true, false, false
        );
        // #18: Table Tennis — U19 - Boys
        seedEvent(
            "Table Tennis — U19 - Boys - Singles",
            "Table Tennis",
            venueSeeder.getVenueByName("LE Table Tennis - 01"),
            sunil,
            leCommunity,
            List.of("Boy's Under 19"),
            SportsEvent.MatchFormat.SINGLES,
            SportsEvent.TournamentType.KNOCKOUT_SINGLE,
            SportsEventStatus.REGISTRATION_CLOSED,
            12, 18,
            "MALE",
            LocalDate.of(2008, 1, 25),
            true, true, true, false, false
        );
        // #19: Table Tennis — U19 - Girls
        seedEvent(
            "Table Tennis — U19 - Girls - Singles",
            "Table Tennis",
            venueSeeder.getVenueByName("LE Table Tennis - 01"),
            sunil,
            leCommunity,
            List.of("Girl's Under 19"),
            SportsEvent.MatchFormat.SINGLES,
            SportsEvent.TournamentType.KNOCKOUT_SINGLE,
            SportsEventStatus.REGISTRATION_CLOSED,
            12, 18,
            "FEMALE",
            LocalDate.of(2008, 1, 25),
            true, true, true, false, false
        );
        // #20: Table Tennis — Mens
        seedEvent(
            "Table Tennis — Mens - Singles",
            "Table Tennis",
            venueSeeder.getVenueByName("LE Table Tennis - 01"),
            sunil,
            leCommunity,
            List.of("Men's 19+"),
            SportsEvent.MatchFormat.SINGLES,
            SportsEvent.TournamentType.KNOCKOUT_SINGLE,
            SportsEventStatus.REGISTRATION_CLOSED,
            19, 100,
            "MALE",
            LocalDate.of(1926, 1, 25),
            true, true, true, false, false
        );
        // #21: Table Tennis — Womens
        seedEvent(
            "Table Tennis — Womens - Singles",
            "Table Tennis",
            venueSeeder.getVenueByName("LE Table Tennis - 01"),
            sunil,
            leCommunity,
            List.of("Women's Above 19"),
            SportsEvent.MatchFormat.SINGLES,
            SportsEvent.TournamentType.KNOCKOUT_SINGLE,
            SportsEventStatus.REGISTRATION_CLOSED,
            19, 50,
            "FEMALE",
            LocalDate.of(1976, 1, 1),
            true, true, true, false, false
        );
        // #22: Table Tennis — U12 - Boys
        seedEvent(
            "Table Tennis — U12 - Boys - Doubles",
            "Table Tennis",
            venueSeeder.getVenueByName("LE Table Tennis - 01"),
            sunil,
            leCommunity,
            List.of("Kid's Under 12"),
            SportsEvent.MatchFormat.DOUBLES,
            SportsEvent.TournamentType.KNOCKOUT_SINGLE,
            SportsEventStatus.REGISTRATION_CLOSED,
            5, 11,
            "MALE",
            LocalDate.of(2015, 1, 25),
            true, true, true, false, false
        );
        // #23: Table Tennis — U12 - Girls
        seedEvent(
            "Table Tennis — U12 - Girls",
            "Table Tennis",
            venueSeeder.getVenueByName("LE Table Tennis - 01"),
            sunil,
            leCommunity,
            List.of("Kid's Under 12"),
            SportsEvent.MatchFormat.DOUBLES,
            SportsEvent.TournamentType.KNOCKOUT_SINGLE,
            SportsEventStatus.REGISTRATION_CLOSED,
            5, 11,
            "FEMALE",
            LocalDate.of(2015, 1, 25),
            true, true, true, false, false
        );
        // #25: Table Tennis — U19 - Girls
        seedEvent(
            "Table Tennis — U19 - Girls - Doubles",
            "Table Tennis",
            venueSeeder.getVenueByName("LE Table Tennis - 01"),
            sunil,
            leCommunity,
            List.of("Girl's Under 19"),
            SportsEvent.MatchFormat.DOUBLES,
            SportsEvent.TournamentType.KNOCKOUT_SINGLE,
            SportsEventStatus.REGISTRATION_CLOSED,
            12, 18,
            "FEMALE",
            LocalDate.of(2008, 1, 25),
            true, true, true, false, false
        );
        // #26: Table Tennis — Mens
        seedEvent(
            "Table Tennis — Mens - Doubles",
            "Table Tennis",
            venueSeeder.getVenueByName("LE Table Tennis - 01"),
            sunil,
            leCommunity,
            List.of("Mens Above 19 - 60"),
            SportsEvent.MatchFormat.DOUBLES,
            SportsEvent.TournamentType.KNOCKOUT_SINGLE,
            SportsEventStatus.REGISTRATION_CLOSED,
            19, 60,
            "MALE",
            LocalDate.of(1966, 1, 1),
            true, true, true, false, false
        );
        // #27: Table Tennis — Womens
        seedEvent(
            "Table Tennis — Womens - Doubles",
            "Table Tennis",
            venueSeeder.getVenueByName("LE Table Tennis - 01"),
            sunil,
            leCommunity,
            List.of("Women's Above 19"),
            SportsEvent.MatchFormat.DOUBLES,
            SportsEvent.TournamentType.KNOCKOUT_SINGLE,
            SportsEventStatus.REGISTRATION_CLOSED,
            19, 50,
            "FEMALE",
            LocalDate.of(1976, 1, 1),
            true, true, true, false, false
        );
        // #28: Chess — U15 - Boys
        seedEvent(
            "Chess — U15 - Boys",
            "Chess",
            venueSeeder.getVenueByName("Function Hall"),
            sunil,
            leCommunity,
            List.of("Boys 5-15"),
            SportsEvent.MatchFormat.SINGLES,
            SportsEvent.TournamentType.KNOCKOUT_SINGLE,
            SportsEventStatus.REGISTRATION_CLOSED,
            5, 14,
            "MALE",
            LocalDate.of(2012, 1, 1),
            true, true, true, false, false
        );
        // #29: Chess — U15 - Girls
        seedEvent(
            "Chess — U15 - Girls",
            "Chess",
            venueSeeder.getVenueByName("Function Hall"),
            sunil,
            leCommunity,
            List.of("Girls 5-15"),
            SportsEvent.MatchFormat.SINGLES,
            SportsEvent.TournamentType.KNOCKOUT_SINGLE,
            SportsEventStatus.REGISTRATION_CLOSED,
            5, 15,
            "FEMALE",
            LocalDate.of(2011, 1, 1),
            true, true, true, false, false
        );
        // #31: Chess — Womens
        seedEvent(
            "Chess — Womens",
            "Chess",
            venueSeeder.getVenueByName("Function Hall"),
            sunil,
            leCommunity,
            List.of("Women's Above 15"),
            SportsEvent.MatchFormat.SINGLES,
            SportsEvent.TournamentType.KNOCKOUT_SINGLE,
            SportsEventStatus.REGISTRATION_CLOSED,
            15, 60,
            "FEMALE",
            LocalDate.of(1966, 1, 1),
            true, true, true, false, false
        );
        // #32: Carrom — U15 - Boys
        seedEvent(
            "Carrom — U15 - Boys - Singles",
            "Carrom",
            venueSeeder.getVenueByName("Games Room"),
            sunil,
            leCommunity,
            List.of("Boys 5-15"),
            SportsEvent.MatchFormat.SINGLES,
            SportsEvent.TournamentType.KNOCKOUT_SINGLE,
            SportsEventStatus.REGISTRATION_CLOSED,
            5, 14,
            "MALE",
            LocalDate.of(2012, 1, 1),
            true, true, true, false, false
        );
        // #33: Carrom — U15 - Girls
        seedEvent(
            "Carrom — U15 - Girls - Singles",
            "Carrom",
            venueSeeder.getVenueByName("Games Room"),
            sunil,
            leCommunity,
            List.of("Girls 5-15"),
            SportsEvent.MatchFormat.SINGLES,
            SportsEvent.TournamentType.KNOCKOUT_SINGLE,
            SportsEventStatus.REGISTRATION_CLOSED,
            5, 15,
            "FEMALE",
            LocalDate.of(2011, 1, 1),
            true, true, true, false, false
        );
        // #34: Carrom — Mens
        seedEvent(
            "Carrom — Mens - Singles",
            "Carrom",
            venueSeeder.getVenueByName("Games Room"),
            sunil,
            leCommunity,
            List.of("Mens Above 15"),
            SportsEvent.MatchFormat.SINGLES,
            SportsEvent.TournamentType.KNOCKOUT_SINGLE,
            SportsEventStatus.REGISTRATION_CLOSED,
            15, 80,
            "MALE",
            LocalDate.of(1946, 1, 1),
            true, true, true, false, false
        );
        // #35: Carrom — Womens
        seedEvent(
            "Carrom — Womens - Singles",
            "Carrom",
            venueSeeder.getVenueByName("Games Room"),
            sunil,
            leCommunity,
            List.of("Women's Above 15"),
            SportsEvent.MatchFormat.SINGLES,
            SportsEvent.TournamentType.KNOCKOUT_SINGLE,
            SportsEventStatus.REGISTRATION_CLOSED,
            15, 60,
            "FEMALE",
            LocalDate.of(1966, 1, 1),
            true, true, true, false, false
        );
        // #36: Carrom — U15 - Boys
        seedEvent(
            "Carrom — U15 - Boys - Doubles",
            "Carrom",
            venueSeeder.getVenueByName("Games Room"),
            sunil,
            leCommunity,
            List.of("Boys 5-15"),
            SportsEvent.MatchFormat.DOUBLES,
            SportsEvent.TournamentType.KNOCKOUT_SINGLE,
            SportsEventStatus.REGISTRATION_CLOSED,
            5, 14,
            "MALE",
            LocalDate.of(2012, 1, 1),
            true, true, true, false, false
        );
        // #37: Carrom — U15 - Girls
        seedEvent(
            "Carrom — U15 - Girls - Doubles",
            "Carrom",
            venueSeeder.getVenueByName("Games Room"),
            sunil,
            leCommunity,
            List.of("Girls 5-15"),
            SportsEvent.MatchFormat.DOUBLES,
            SportsEvent.TournamentType.KNOCKOUT_SINGLE,
            SportsEventStatus.REGISTRATION_CLOSED,
            5, 15,
            "FEMALE",
            LocalDate.of(2011, 1, 1),
            true, true, true, false, false
        );
        // #38: Carrom — Mens
        seedEvent(
            "Carrom — Mens - Doubles",
            "Carrom",
            venueSeeder.getVenueByName("Games Room"),
            sunil,
            leCommunity,
            List.of("Mens Above 15"),
            SportsEvent.MatchFormat.DOUBLES,
            SportsEvent.TournamentType.KNOCKOUT_SINGLE,
            SportsEventStatus.REGISTRATION_CLOSED,
            15, 80,
            "MALE",
            LocalDate.of(1946, 1, 1),
            true, true, true, false, false
        );
        // #39: Carrom — Womens
        seedEvent(
            "Carrom — Womens - Doubles",
            "Carrom",
            venueSeeder.getVenueByName("Games Room"),
            sunil,
            leCommunity,
            List.of("Women's Above 15"),
            SportsEvent.MatchFormat.DOUBLES,
            SportsEvent.TournamentType.KNOCKOUT_SINGLE,
            SportsEventStatus.REGISTRATION_CLOSED,
            15, 60,
            "FEMALE",
            LocalDate.of(1966, 1, 1),
            true, true, true, false, false
        );
        // #40: Volleyball — Mens
        seedEvent(
            "Volleyball — Mens",
            "Volleyball",
            null,
            sunil,
            leCommunity,
            List.of("Mens Above 15"),
            SportsEvent.MatchFormat.TEAM,
            SportsEvent.TournamentType.KNOCKOUT_SINGLE,
            SportsEventStatus.REGISTRATION_CLOSED,
            15, 80,
            "MALE",
            LocalDate.of(1946, 1, 1),
            true, true, true, false, false
        );
        // #41: Badminton — U19 - Boys
        seedEvent(
            "Badminton — U19 - Boys - Singles",
            "Badminton",
            venueSeeder.getVenueByName("LE Badminton Court"),
            sunil,
            leCommunity,
            List.of("Boy's Under 19"),
            SportsEvent.MatchFormat.SINGLES,
            SportsEvent.TournamentType.KNOCKOUT_SINGLE,
            SportsEventStatus.REGISTRATION_CLOSED,
            12, 18,
            "MALE",
            LocalDate.of(2008, 1, 25),
            true, true, true, false, false
        );
        // #42: Badminton — U19 - Girls
        seedEvent(
            "Badminton — U19 - Girls",
            "Badminton",
            null,
            sunil,
            leCommunity,
            List.of("Girl's 12-19"),
            SportsEvent.MatchFormat.SINGLES,
            SportsEvent.TournamentType.KNOCKOUT_SINGLE,
            SportsEventStatus.REGISTRATION_CLOSED,
            12, 19,
            "FEMALE",
            LocalDate.of(2007, 1, 1),
            true, true, true, false, false
        );
        // #43: Badminton — U12 - Boys
        seedEvent(
            "Badminton — U12 - Boys - Doubles",
            "Badminton",
            venueSeeder.getVenueByName("LE Badminton Court"),
            sunil,
            leCommunity,
            List.of("Kid's Under 12"),
            SportsEvent.MatchFormat.DOUBLES,
            SportsEvent.TournamentType.KNOCKOUT_SINGLE,
            SportsEventStatus.REGISTRATION_CLOSED,
            5, 11,
            "MALE",
            LocalDate.of(2015, 1, 25),
            true, true, true, false, false
        );
        // #44: Badminton — U12 - Girls
        seedEvent(
            "Badminton — U12 - Girls",
            "Badminton",
            null,
            sunil,
            leCommunity,
            List.of("Girl's Under 12"),
            SportsEvent.MatchFormat.DOUBLES,
            SportsEvent.TournamentType.KNOCKOUT_SINGLE,
            SportsEventStatus.REGISTRATION_CLOSED,
            5, 11,
            "FEMALE",
            LocalDate.of(2015, 1, 1),
            true, true, true, false, false
        );
        // #45: Badminton — Mens
        seedEvent(
            "Badminton — Mens - Doubles",
            "Badminton",
            venueSeeder.getVenueByName("LE Badminton Court"),
            sunil,
            leCommunity,
            List.of("Men's Above 19-39"),
            SportsEvent.MatchFormat.DOUBLES,
            SportsEvent.TournamentType.KNOCKOUT_SINGLE,
            SportsEventStatus.REGISTRATION_CLOSED,
            19, 39,
            "MALE",
            LocalDate.of(1987, 1, 1),
            true, true, true, false, false
        );
        // #46: Badminton — Senior Mens
        seedEvent(
            "Badminton — Senior Mens - Doubles",
            "Badminton",
            venueSeeder.getVenueByName("LE Badminton Court"),
            sunil,
            leCommunity,
            List.of("Men's Above 39"),
            SportsEvent.MatchFormat.DOUBLES,
            SportsEvent.TournamentType.KNOCKOUT_SINGLE,
            SportsEventStatus.REGISTRATION_CLOSED,
            40, 50,
            "MALE",
            LocalDate.of(1976, 1, 1),
            true, true, true, false, false
        );
        // #47: Badminton — Senior Womens
        seedEvent(
            "Badminton — Senior Womens - Doubles",
            "Badminton",
            venueSeeder.getVenueByName("LE Badminton Court"),
            sunil,
            leCommunity,
            List.of("Women's Above 40"),
            SportsEvent.MatchFormat.DOUBLES,
            SportsEvent.TournamentType.KNOCKOUT_SINGLE,
            SportsEventStatus.REGISTRATION_CLOSED,
            40, 60,
            "FEMALE",
            LocalDate.of(1966, 1, 1),
            true, true, true, false, false
        );
        // #48: Table Tennis — U12 - Boys
        seedEvent(
            "Table Tennis — U12 - Boys - Singles",
            "Table Tennis",
            venueSeeder.getVenueByName("LE Table Tennis - 01"),
            sunil,
            leCommunity,
            List.of("Kid's Under 12"),
            SportsEvent.MatchFormat.SINGLES,
            SportsEvent.TournamentType.KNOCKOUT_DOUBLE,
            SportsEventStatus.REGISTRATION_CLOSED,
            5, 11,
            "MALE",
            LocalDate.of(2015, 1, 25),
            true, true, true, false, false
        );
        // #49: Table Tennis — U19 - Boys
        seedEvent(
            "Table Tennis — U19 - Boys - Doubles",
            "Table Tennis",
            venueSeeder.getVenueByName("LE Table Tennis - 01"),
            sunil,
            leCommunity,
            List.of("Boy's Under 19"),
            SportsEvent.MatchFormat.DOUBLES,
            SportsEvent.TournamentType.KNOCKOUT_SINGLE,
            SportsEventStatus.REGISTRATION_CLOSED,
            12, 18,
            "MALE",
            LocalDate.of(2008, 1, 25),
            true, true, true, false, false
        );
        // #50: Chess — Mens
        seedEvent(
            "Chess — Mens",
            "Chess",
            venueSeeder.getVenueByName("Function Hall"),
            sunil,
            leCommunity,
            List.of("Mens Above 15"),
            SportsEvent.MatchFormat.SINGLES,
            SportsEvent.TournamentType.KNOCKOUT_SINGLE,
            SportsEventStatus.REGISTRATION_CLOSED,
            15, 80,
            "MALE",
            LocalDate.of(1946, 1, 1),
            true, true, true, false, false
        );
        // #51: Cricket (Tennis Ball) — U18 - Boys
        seedEvent(
            "Cricket (Tennis Ball) — U18 - Boys",
            "Cricket (Tennis Ball)",
            null,
            sunil,
            leCommunity,
            List.of("Boys 10-18"),
            SportsEvent.MatchFormat.TEAM,
            SportsEvent.TournamentType.ROUND_ROBIN,
            SportsEventStatus.REGISTRATION_CLOSED,
            10, 18,
            "MALE",
            LocalDate.of(2008, 1, 1),
            true, true, true, false, false
        );
        // #52: Cricket (Tennis Ball) — Mens
        seedEvent(
            "Cricket (Tennis Ball) — Mens",
            "Cricket (Tennis Ball)",
            null,
            sunil,
            leCommunity,
            List.of("Mens Above 18"),
            SportsEvent.MatchFormat.TEAM,
            SportsEvent.TournamentType.ROUND_ROBIN,
            SportsEventStatus.REGISTRATION_CLOSED,
            18, 60,
            "MALE",
            LocalDate.of(1966, 1, 1),
            true, true, true, false, true
        );
        // #53: Basketball — Kids
        seedEvent(
            "Basketball — Kids",
            "Basketball",
            null,
            sunil,
            leCommunity,
            List.of("Boys 6-18"),
            SportsEvent.MatchFormat.TEAM,
            SportsEvent.TournamentType.KNOCKOUT_SINGLE,
            SportsEventStatus.REGISTRATION_CLOSED,
            6, 18,
            "MALE",
            LocalDate.of(2008, 1, 1),
            true, true, true, false, false
        );
        // #54: Skating — Under 18
        seedEvent(
            "Skating — Under 18",
            "Skating",
            venueSeeder.getVenueByName("LE Badminton Court"),
            sunil,
            leCommunity,
            List.of("Under 19"),
            SportsEvent.MatchFormat.SINGLES,
            SportsEvent.TournamentType.KNOCKOUT_SINGLE,
            SportsEventStatus.REGISTRATION_CLOSED,
            5, 19,
            "ALL",
            LocalDate.of(2007, 1, 1),
            true, true, true, false, false
        );

        // Also seed legacy events for backwards-compatibility with tests / life-cycle seeders if missing
        seedCompatibilityEvents(leCommunity, sunil);

        log.info("✓ 45 Sports events from production dump successfully seeded.");
    }

    private void seedCompatibilityEvents(Community leCommunity, AppUser user) {
        // Annual 2026 Cricket Cup (used by auction test / getSummerCup)
        if (sportsEventRepo.findAll().stream().noneMatch(e -> "Annual 2026 Cricket Cup".equalsIgnoreCase(e.getName()))) {
            SportsMeta cricket = sportsMetaSeeder.getOrCreateSport("Cricket", "🏏");
            SportsVenue venue = venueSeeder.getLeBoxCricket();
            SportsPlayerCategory cat = playerCategorySeeder.getCategoryByName("Mens Above 18");
            if (cat == null) cat = playerCategorySeeder.getCategoryByName("Men's Above 19");

            SportsEvent event = SportsEvent.builder()
                    .name("Annual 2026 Cricket Cup")
                    .active(true)
                    .sport(cricket)
                    .community(leCommunity)
                    .venue(venue)
                    .createdBy(user)
                    .status(SportsEventStatus.REGISTRATION_OPEN)
                    .tournamentType(SportsEvent.TournamentType.GROUP_PLAYOFF)
                    .registrationDateStart(LocalDate.of(2026, 11, 2))
                    .registrationDateEnd(LocalDate.of(2026, 11, 8))
                    .eventDateStart(LocalDate.of(2026, 11, 14))
                    .eventDateEnd(LocalDate.of(2027, 1, 24))
                    .maxParticipants(500)
                    .categories(cat != null ? Set.of(cat) : Collections.emptySet())
                    .minAge(18)
                    .maxAge(60)
                    .gender("MALE")
                    .auctionEnabled(true)
                    .createdAt(LocalDateTime.now())
                    .updatedAt(LocalDateTime.now())
                    .build();
            event.setFormat(List.of(SportsEvent.MatchFormat.TEAM));
            sportsEventRepo.save(event);
        }
    }

    private void seedEvent(String name, String sportName, SportsVenue venue, AppUser createdBy, Community community,
                           List<String> categoryNames, SportsEvent.MatchFormat format,
                           SportsEvent.TournamentType tournamentType, SportsEventStatus status,
                           int minAge, int maxAge, String gender, LocalDate playersBorn,
                           boolean allowHigherAge, boolean allowMultipleCats, boolean mandatoryMixed,
                           boolean captainNomOpen, boolean auctionEnabled) {

        SportsMeta sport = sportsMetaSeeder.getOrCreateSport(sportName, getSportIcon(sportName));

        Set<SportsPlayerCategory> categories = new HashSet<>();
        if (categoryNames != null) {
            for (String cname : categoryNames) {
                SportsPlayerCategory cat = playerCategorySeeder.getCategoryByName(cname);
                if (cat != null) {
                    categories.add(cat);
                }
            }
        }

        SportsEvent existing = sportsEventRepo.findAll().stream()
                .filter(e -> e.getName() != null && e.getName().equalsIgnoreCase(name))
                .findFirst()
                .orElse(null);

        if (existing != null) {
            existing.setSport(sport);
            existing.setVenue(venue);
            existing.setCommunity(community);
            existing.setMinAge(minAge);
            existing.setMaxAge(maxAge);
            existing.setGender(gender);
            existing.setPlayersBorn(playersBorn);
            existing.setTournamentType(tournamentType);
            existing.setStatus(status);
            existing.setAllowHigherAgeCategory(allowHigherAge);
            existing.setAllowMultipleCategories(allowMultipleCats);
            existing.setMandatoryMixedDoubles(mandatoryMixed);
            existing.setCaptainNominationOpen(captainNomOpen);
            existing.setAuctionEnabled(auctionEnabled);
            existing.setCategories(categories);
            existing.setFormat(List.of(format));
            existing.setUpdatedAt(LocalDateTime.now());
            sportsEventRepo.save(existing);
            return;
        }

        SportsEvent event = SportsEvent.builder()
                .name(name)
                .active(true)
                .sport(sport)
                .community(community)
                .venue(venue)
                .createdBy(createdBy)
                .status(status)
                .tournamentType(tournamentType)
                .tournamentLevel("Standard")
                .registrationDateStart(LocalDate.of(2026, 11, 2))
                .registrationDateEnd(LocalDate.of(2026, 11, 8))
                .eventDateStart(LocalDate.of(2026, 11, 14))
                .eventDateEnd(LocalDate.of(2027, 1, 24))
                .maxParticipants(1000)
                .startTime("09:00")
                .dueTime("22:00")
                .contactName("Sunil Kumar Reddy")
                .contactNumber("8801357225")
                .contactEmail("kskreddy1989@gmail.com")
                .categories(categories)
                .minAge(minAge)
                .maxAge(maxAge)
                .gender(gender)
                .playersBorn(playersBorn)
                .allowHigherAgeCategory(allowHigherAge)
                .allowMultipleCategories(allowMultipleCats)
                .mandatoryMixedDoubles(mandatoryMixed)
                .captainNominationOpen(captainNomOpen)
                .auctionEnabled(auctionEnabled)
                .createdAt(LocalDateTime.now())
                .updatedAt(LocalDateTime.now())
                .build();
        event.setFormat(List.of(format));
        sportsEventRepo.save(event);
    }

    private String getSportIcon(String sportName) {
        String s = sportName.toLowerCase();
        if (s.contains("badminton")) return "🏸";
        if (s.contains("table tennis")) return "🏓";
        if (s.contains("chess")) return "♟️";
        if (s.contains("carrom")) return "🔴";
        if (s.contains("volleyball")) return "🏐";
        if (s.contains("cricket")) return "🏏";
        if (s.contains("basketball")) return "🏀";
        if (s.contains("skating")) return "🛼";
        return "⚽";
    }

    public SportsEvent getSummerCup() {
        return sportsEventRepo.findAll().stream()
                .filter(e -> e.getName() != null && (
                        e.getName().equalsIgnoreCase("Annual 2026 Cricket Cup") ||
                        e.getName().equalsIgnoreCase("Annual Summer Cricket Cup") ||
                        e.getName().toLowerCase().contains("cricket (tennis ball) — mens")))
                .findFirst()
                .orElseThrow(() -> new IllegalStateException("Cricket tournament event has not been seeded yet."));
    }
}
