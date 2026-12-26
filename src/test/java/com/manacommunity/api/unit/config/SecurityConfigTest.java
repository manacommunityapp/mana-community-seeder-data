package com.manacommunity.api.unit.config;

import com.manacommunity.api.config.SecurityConfig;
import com.manacommunity.api.user.model.AppUser;
import com.manacommunity.api.user.repository.AppUserRepository;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.springframework.security.core.GrantedAuthority;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.core.userdetails.UsernameNotFoundException;

import java.util.Optional;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;
import static org.mockito.Mockito.mock;
import static org.mockito.Mockito.when;

@DisplayName("SecurityConfig Multi-Role Authority Unit Tests")
class SecurityConfigTest {

    private final SecurityConfig securityConfig = new SecurityConfig();

    @Test
    @DisplayName("Splits comma-separated roles into individual ROLE_ authorities")
    void splitsCommaSeparatedRoles() {
        AppUserRepository repo = mock(AppUserRepository.class);
        AppUser admin = new AppUser();
        admin.setId(2L);
        admin.setEmail("admin@manacommunity.com");
        admin.setPasswordHash("hash");
        admin.setRole("SUPER_ADMIN, USER");
        when(repo.findByEmail("admin@manacommunity.com")).thenReturn(Optional.of(admin));

        UserDetailsService uds = securityConfig.userDetailsService(repo);
        UserDetails details = uds.loadUserByUsername("admin@manacommunity.com");

        assertThat(details.getAuthorities())
                .extracting(GrantedAuthority::getAuthority)
                .containsExactly("ROLE_SUPER_ADMIN", "ROLE_USER");
    }

    @Test
    @DisplayName("Avoids duplicate ROLE_ prefix and ignores empty entries")
    void handlesRolePrefixAndBlanks() {
        AppUserRepository repo = mock(AppUserRepository.class);
        AppUser user = new AppUser();
        user.setId(3L);
        user.setEmail("multi@manacommunity.com");
        user.setPasswordHash("hash");
        user.setRole("ROLE_ADMIN, , SPORTS_ADMIN ");
        when(repo.findByEmail("multi@manacommunity.com")).thenReturn(Optional.of(user));

        UserDetailsService uds = securityConfig.userDetailsService(repo);
        UserDetails details = uds.loadUserByUsername("multi@manacommunity.com");

        assertThat(details.getAuthorities())
                .extracting(GrantedAuthority::getAuthority)
                .containsExactly("ROLE_ADMIN", "ROLE_SPORTS_ADMIN");
    }

    @Test
    @DisplayName("Throws UsernameNotFoundException when user does not exist")
    void throwsWhenUserMissing() {
        AppUserRepository repo = mock(AppUserRepository.class);
        when(repo.findByEmail("missing@example.com")).thenReturn(Optional.empty());

        UserDetailsService uds = securityConfig.userDetailsService(repo);
        assertThatThrownBy(() -> uds.loadUserByUsername("missing@example.com"))
                .isInstanceOf(UsernameNotFoundException.class);
    }
}
