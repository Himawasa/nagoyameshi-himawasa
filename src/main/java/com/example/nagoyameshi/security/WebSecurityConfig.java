package com.example.nagoyameshi.security;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.security.config.annotation.method.configuration.EnableMethodSecurity;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.config.annotation.web.configuration.EnableWebSecurity;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.security.web.SecurityFilterChain;

/**
 * NAGOYAMESHI アプリのSpring Security設定クラス
 */
@Configuration
@EnableWebSecurity
@EnableMethodSecurity
public class WebSecurityConfig {

	@Bean
	public SecurityFilterChain securityFilterChain(HttpSecurity http) throws Exception {
		http
				.authorizeHttpRequests((requests) -> requests
						// すべてのユーザーに許可するページ
						.requestMatchers(
								"/css/**",
								"/images/**",
								"/js/**",
								"/storage/**",
								"/",
								"/signup/**",
								"/shops",
								"/shops/{id}",
								"/shops/{id}/reviews",
								"/login",
								"/resetPassword",
								"/reset",
								"/user",
								"/user/**"
						).permitAll()
						// 有料会員のみがアクセスできる機能
						.requestMatchers(
								"/shops/{id}/reviews",
								"/shops/{id}/reserve"
						).hasRole("MEMBER")
						// 管理者のみがアクセスできる機能
						.requestMatchers(
								"/admin",
								"/admin/**")
						.hasRole("ADMIN")
						// その他は全て認証が必要
						.anyRequest().authenticated())
				// ログイン設定
				.formLogin((form) -> form
						.loginPage("/login")
						.loginProcessingUrl("/login")
						.defaultSuccessUrl("/?loggedIn")
						.failureUrl("/login?error")
						.permitAll())
				// ログアウト設定
				.logout((logout) -> logout
						.logoutSuccessUrl("/?loggedOut")
						.permitAll());

		return http.build();
	}

	@Bean
	public PasswordEncoder passwordEncoder() {
		return new BCryptPasswordEncoder();
	}
}