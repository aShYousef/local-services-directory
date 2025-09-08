package com.localservices.userservice.controller;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
public class HealthController {
    @GetMapping("/user-service/actuator/health")
    public String health() {
        return "UP";
    }
}
