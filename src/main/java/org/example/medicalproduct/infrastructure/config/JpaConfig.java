package org.example.medicalproduct.infrastructure.config;

import org.springframework.context.annotation.Configuration;
import org.springframework.data.jpa.repository.config.EnableJpaRepositories;

@Configuration
@EnableJpaRepositories(basePackages = "org.example.medicalproduct.infrastructure.repository")
public class JpaConfig {
}

