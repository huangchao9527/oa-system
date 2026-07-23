package com.oa.admin.config;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.boot.CommandLineRunner;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Component;

@Component
public class DataFixRunner implements CommandLineRunner {

    private static final Logger log = LoggerFactory.getLogger(DataFixRunner.class);
    private final JdbcTemplate jdbcTemplate;

    public DataFixRunner(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    @Override
    public void run(String... args) {
        int count = jdbcTemplate.update("UPDATE sys_user SET deleted = 0 WHERE deleted IS NULL");
        count += jdbcTemplate.update("UPDATE sys_role SET deleted = 0 WHERE deleted IS NULL");
        count += jdbcTemplate.update("UPDATE sys_menu SET deleted = 0 WHERE deleted IS NULL");
        count += jdbcTemplate.update("UPDATE sys_dept SET deleted = 0 WHERE deleted IS NULL");
        if (count > 0) {
            log.info("Fixed {} rows with deleted=NULL", count);
        }
    }
}
