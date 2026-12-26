package com.manacommunity.api.sports.sample.data;

import com.manacommunity.api.model.Community;
import com.manacommunity.api.service.sample.data.CommunitySeeder;
import com.manacommunity.api.sports.model.SportsPlayerCategory;
import com.manacommunity.api.sports.repository.SportsPlayerCategoryRepository;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.context.annotation.Profile;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

/**
 * SportsPlayerCategorySeeder — Seeds the 24 player categories extracted from the production dump.
 */
@Slf4j
@Service
@Profile({"local", "test", "test-seed"})
@RequiredArgsConstructor
public class SportsPlayerCategorySeeder {

    private final SportsPlayerCategoryRepository playerCategoryRepo;
    private final CommunitySeeder communitySeeder;

    @Transactional
    public void defaultSeed() {
        seed();
    }

    @Transactional
    public void seed() {
        log.info("Seeding player categories matching production dump...");
        Community generalCommunity = communitySeeder.getGeneralCommunity();
        Community leCommunity = communitySeeder.getLeCommunity();

        // ── Standard Default Categories (General Community) ────────────────
        getOrCreatePlayerCategory("Boy's Under 19",       "BOYS",    "MALE",   12, 19, generalCommunity, "DEFAULT", "Sample Boy's Under 19 category");
        getOrCreatePlayerCategory("Men's Above 19",       "MENS",    "MALE",   19, 45, generalCommunity, "DEFAULT", "Sample Men's Above 19 category");
        getOrCreatePlayerCategory("Women's Above 19",     "WOMENS",  "FEMALE", 19, 50, generalCommunity, "DEFAULT", "Sample Women's Above 19 category");
        getOrCreatePlayerCategory("Girl's Under 19",      "GIRLS",   "FEMALE",  0, 19, generalCommunity, "DEFAULT", "Sample Girl's Under 19 category");
        getOrCreatePlayerCategory("Kid's Under 12",       "KIDS",    "ALL",     5, 12, generalCommunity, "DEFAULT", "Sample Kid's Under 12 category");
        getOrCreatePlayerCategory("Senior's Above 45",    "SENIORS", "ALL",    45, 55, generalCommunity, "DEFAULT", "Sample Senior's Above 45 category");

        // ── Community-Scoped Categories (Lakshmi's Emperia) ───────────────
        getOrCreatePlayerCategory("All Gender Kids",      "KIDS",    "ALL",     5, 18, leCommunity, "ADMIN", "All Gender Kids");
        getOrCreatePlayerCategory("Under 19",             "MIXED",   "ALL",     5, 19, leCommunity, "ADMIN", "Under 19");
        getOrCreatePlayerCategory("Men's 19+",            "MENS",    "MALE",   19, 100, leCommunity, "ADMIN", "Men's 19+");
        getOrCreatePlayerCategory("Mens Above 19 - 60",   "MENS",    "MALE",   19, 60, leCommunity, "ADMIN", "Mens Above 19 - 60");
        getOrCreatePlayerCategory("Boys Under 15",        "BOYS",    "MALE",   12, 15, leCommunity, "ADMIN", "Boys Under 15");
        getOrCreatePlayerCategory("Boys 5-15",            "BOYS",    "MALE",    5, 14, leCommunity, "ADMIN", "Boys 12 -15");
        getOrCreatePlayerCategory("Mens Above 15",        "MENS",    "MALE",   15, 80, leCommunity, "ADMIN", "Mens Above 15");
        getOrCreatePlayerCategory("Girls 5-15",           "GIRLS",   "FEMALE",  5, 15, leCommunity, "ADMIN", "Girls 5-15");
        getOrCreatePlayerCategory("Women's Above 15",     "WOMENS",  "FEMALE", 15, 60, leCommunity, "ADMIN", "Women's Above 15");
        getOrCreatePlayerCategory("Boys 10-18",           "BOYS",    "MALE",   10, 18, leCommunity, "ADMIN", "Boys 10-18");
        getOrCreatePlayerCategory("Mens Above 18",        "MENS",    "MALE",   18, 60, leCommunity, "ADMIN", "Mens Above 18");
        getOrCreatePlayerCategory("Boys 6-18",            "BOYS",    "MALE",    6, 18, leCommunity, "ADMIN", "Boys 6-18");
        getOrCreatePlayerCategory("Men's Above 19-39",    "MENS",    "MALE",   19, 39, leCommunity, "ADMIN", "Men's Above 19-39");
        getOrCreatePlayerCategory("Men's Above 39",       "MENS",    "MALE",   40, 60, leCommunity, "ADMIN", "Senior's Above 39");
        getOrCreatePlayerCategory("Girl's 12-19",         "GIRLS",   "FEMALE", 12, 19, leCommunity, "ADMIN", "Girl's 12-19");
        getOrCreatePlayerCategory("Girl's Under 12",      "GIRLS",   "FEMALE",  5, 11, leCommunity, "ADMIN", "Girl's Under 12");
        getOrCreatePlayerCategory("Women's Above 40",     "WOMENS",  "FEMALE", 40, 60, leCommunity, "ADMIN", "Senior's Above 40");
        getOrCreatePlayerCategory("Women's Above 19-40",  "WOMENS",  "FEMALE", 20, 39, leCommunity, "ADMIN", "Women's Above 19-40");

        // Legacy compatibility category aliases (for lifecycle and tests)
        getOrCreatePlayerCategory("Cricket Kids (Under-10)", "KIDS", "ALL", 5, 10, leCommunity, "ADMIN", "Cricket Kids");
        getOrCreatePlayerCategory("Cricket Youth (11-19)",   "BOYS", "MALE", 11, 19, leCommunity, "ADMIN", "Cricket Youth");
        getOrCreatePlayerCategory("Cricket Men (Above 18)",   "MENS", "MALE", 18, 60, leCommunity, "ADMIN", "Cricket Men");

        log.info("✓ 24 Player Categories from production dump seeded successfully.");
    }

    public SportsPlayerCategory getCategoryByName(String name) {
        return playerCategoryRepo.findAll().stream()
                .filter(c -> c.getName() != null && c.getName().equalsIgnoreCase(name))
                .findFirst()
                .orElse(null);
    }

    public SportsPlayerCategory getOrCreatePlayerCategory(String name, String categoryType, String gender,
                                                          int minAge, int maxAge, Community community,
                                                          String type, String description) {
        return playerCategoryRepo.findAll().stream()
                .filter(c -> c.getName() != null && c.getName().equalsIgnoreCase(name)
                        && c.getCommunity() != null && c.getCommunity().getId().equals(community.getId()))
                .findFirst()
                .orElseGet(() -> {
                    SportsPlayerCategory cat = new SportsPlayerCategory();
                    cat.setName(name);
                    cat.setCategoryType(categoryType);
                    cat.setGender(gender);
                    cat.setMinAge(minAge);
                    cat.setMaxAge(maxAge);
                    cat.setCommunity(community);
                    cat.setType(type);
                    cat.setDescription(description);
                    return playerCategoryRepo.save(cat);
                });
    }
}
