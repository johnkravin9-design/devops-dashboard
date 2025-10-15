package com.devops;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;
import java.util.HashMap;
import java.util.Map;

@SpringBootApplication
public class DashboardService {
    public static void main(String[] args) {
        SpringApplication.run(DashboardService.class, args);
    }
}

@RestController
class AnalyticsController {
    @GetMapping("/trends")
    public Map<String, Object> getTrends() {
        Map<String, Object> trends = new HashMap<>();
        trends.put("avg_stars", 150.5);
        trends.put("growth_rate", "12% weekly");
        trends.put("top_repo", "trend-idea-gen");
        return trends;
    }
}
