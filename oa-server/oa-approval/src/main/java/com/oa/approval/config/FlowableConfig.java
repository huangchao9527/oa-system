package com.oa.approval.config;

import org.flowable.spring.SpringProcessEngineConfiguration;
import org.flowable.spring.boot.EngineConfigurationConfigurer;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

@Configuration
public class FlowableConfig {

    @Bean
    public EngineConfigurationConfigurer<SpringProcessEngineConfiguration> flowableEngineConfigurer() {
        return config -> {
            config.setDisableIdmEngine(true);
            config.setActivityFontName("宋体");
            config.setLabelFontName("宋体");
            config.setAnnotationFontName("宋体");
        };
    }
}
