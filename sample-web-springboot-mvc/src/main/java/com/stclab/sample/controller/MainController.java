package com.stclab.sample.controller;

import com.stclab.sample.config.AppProperties;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class MainController {

    private final AppProperties appProperties;

    public MainController(AppProperties appProperties) {
        this.appProperties = appProperties;
    }

    @GetMapping("/")
    public String index(Model model) {
        model.addAttribute("navigationDelay", appProperties.getNavigation().getDelay());
        return "index";
    }
}

