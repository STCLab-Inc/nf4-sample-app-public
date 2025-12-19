package com.stclab.sample.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class BasicControlDynamicController {

    @GetMapping("/basic-control-dynamic")
    public String index() {
        return "basic-control-dynamic/index";
    }
}

