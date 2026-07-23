package com.oa.admin;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

@SpringBootApplication(scanBasePackages = "com.oa")
public class OaAdminApplication {

    public static void main(String[] args) {
        SpringApplication.run(OaAdminApplication.class, args);
    }
}
