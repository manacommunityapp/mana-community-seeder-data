package com.manacommunity.api.sports.sample.data;

import com.manacommunity.api.model.Community;
import com.manacommunity.api.service.sample.data.CommunitySeeder;
import com.manacommunity.api.sports.model.SportsCourt;
import com.manacommunity.api.sports.model.SportsVenue;
import com.manacommunity.api.sports.repository.SportsVenueRepository;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.context.annotation.Profile;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.ArrayList;
import java.util.List;

/**
 * SportsVenueSeeder — Seeds community sports venues based on the production dump for Lakshmi's Emperia.
 */
@Slf4j
@Service
@Profile({"local", "test", "test-seed"})
@RequiredArgsConstructor
public class SportsVenueSeeder {

    private final SportsVenueRepository venueRepo;
    private final CommunitySeeder communitySeeder;

    @Transactional
    public void defaultSeed() {
        seed();
    }

    @Transactional
    public void seed() {
        log.info("Seeding community sports venues matching production dump...");
        Community leCommunity = communitySeeder.getLeCommunity();

        // 1. LE Badminton Court (Venue #1)
        List<SportsCourt> badmintonCourts = List.of(
                SportsCourt.builder().name("Badminton Court 1").color("#3b82f6").build(),
                SportsCourt.builder().name("Badminton Court 2").color("#f73bb2").build()
        );
        getOrCreateVenue(
                "LE Badminton Court", "APARTMENT", leCommunity,
                "Hyderabad", "Clubhouse Level 1", "Miyapur",
                "500049", 20, "COMMUNITY",
                "08:00 AM", "08:00 PM",
                "sunil", "9876543210", "test@test.com",
                badmintonCourts
        );

        // 2. LE Table Tennis - 01 (Venue #2)
        getOrCreateVenue(
                "LE Table Tennis - 01", "APARTMENT", leCommunity,
                "Hyderabad", "Games Room TT-1", "Miyapur",
                "500049", 10, "COMMUNITY",
                "08:00 AM", "22:00",
                "K Sunil Kumar Reddy", "8801357225", "kskreddy1989@gmail.com"
        );

        // 3. LE Table Tennis - 02 (Venue #3)
        getOrCreateVenue(
                "LE Table Tennis - 02", "APARTMENT", leCommunity,
                "Hyderabad", "Games Room TT-2", "Miyapur",
                "500049", 10, "COMMUNITY",
                "08:00 AM", "22:00",
                "K Sunil Kumar Reddy", "8801357225", "kskreddy1989@gmail.com"
        );

        // 4. Function Hall (Venue #4) - Chess & indoor events
        getOrCreateVenue(
                "Function Hall", "APARTMENT", leCommunity,
                "Hyderabad", "Main Clubhouse Function Hall", "Miyapur",
                "500049", 200, "COMMUNITY",
                "08:00 AM", "22:00",
                "Sunil Kumar Reddy K", "8801357225", "kskreddy1989@gmail.com"
        );

        // 5. Games Room (Venue #5) - Carroms & board games
        getOrCreateVenue(
                "Games Room", "APARTMENT", leCommunity,
                "Hyderabad", "Clubhouse 1st Floor Games Room", "Miyapur",
                "500049", 50, "COMMUNITY",
                "08:00 AM", "22:00",
                "Sunil Kumar Reddy K", "8801357225", "kskreddy1989@gmail.com"
        );

        // 6. AG Sports Volley Ball Court (Venue #6)
        getOrCreateVenue(
                "AG Sports Volley Ball Court", "APARTMENT", leCommunity,
                "Hyderabad", "External Volleyball Ground", "Miyapur",
                "500049", 100, "OUTSIDE",
                "08:00 AM", "22:00",
                "Sunil Kumar Reddy K", "8801357225", "kskreddy1989@gmail.com"
        );

        // 7. LE Box Cricket (also seeded for compatibility with lifecycle tests)
        getOrCreateVenue(
                "LE Box Cricket", "COMMUNITY", leCommunity,
                "Hyderabad", "Community Back Gate", "Miyapur",
                "500049", 200, "COMMUNITY",
                "10:00 AM", "08:00 PM",
                "sunil", "8801357225", "kskreddy1989@gmail.com"
        );

        log.info("✓ 6 Venues from production dump (plus Box Cricket) seeded successfully.");
    }

    public SportsVenue getVenueByName(String name) {
        return venueRepo.findAll().stream()
                .filter(v -> v.getName() != null && v.getName().equalsIgnoreCase(name))
                .findFirst()
                .orElse(null);
    }

    public SportsVenue getLeBadmintonCourt() {
        return venueRepo.findAll().stream()
                .filter(v -> v.getName() != null && (v.getName().contains("Badminton") || v.getName().equals("LE Badminton Court")))
                .findFirst()
                .orElseThrow(() -> new IllegalStateException("LE Badminton Court venue has not been seeded yet."));
    }

    public SportsVenue getLeBoxCricket() {
        return venueRepo.findAll().stream()
                .filter(v -> v.getName() != null && v.getName().equals("LE Box Cricket"))
                .findFirst()
                .orElseThrow(() -> new IllegalStateException("LE Box Cricket venue has not been seeded yet."));
    }

    public SportsVenue getOrCreateVenue(String name, String venueCategory, Community community,
                                        String city, String address, String area,
                                        String pinCode, Integer capacity, String venueType,
                                        String openingTime, String closingTime,
                                        String contactName, String contactNumber, String contactEmail) {
        return getOrCreateVenue(name, venueCategory, community, city, address, area, pinCode, capacity, venueType,
                openingTime, closingTime, contactName, contactNumber, contactEmail, new ArrayList<>());
    }

    public SportsVenue getOrCreateVenue(String name, String venueCategory, Community community,
                                        String city, String address, String area,
                                        String pinCode, Integer capacity, String venueType,
                                        String openingTime, String closingTime,
                                        String contactName, String contactNumber, String contactEmail,
                                        List<SportsCourt> courts) {
        return venueRepo.findAll().stream()
                .filter(v -> v.getName().equalsIgnoreCase(name))
                .findFirst()
                .orElseGet(() -> {
                    SportsVenue v = SportsVenue.builder()
                            .name(name)
                            .venueCategory(venueCategory)
                            .community(community)
                            .city(city)
                            .address(address)
                            .area(area)
                            .pinCode(pinCode)
                            .capacity(capacity)
                            .venueType(venueType)
                            .openingTime(openingTime)
                            .closingTime(closingTime)
                            .contactName(contactName)
                            .contactNumber(contactNumber)
                            .contactEmail(contactEmail)
                            .courts(new ArrayList<>())
                            .build();

                    if (courts != null && !courts.isEmpty()) {
                        for (SportsCourt c : courts) {
                            c.setVenue(v);
                            v.getCourts().add(c);
                        }
                    }
                    return venueRepo.save(v);
                });
    }
}
