package com.stclab.sample.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class BasicControlFunctionController {

    @GetMapping("/basic-control-function")
    public String index() {
        return "basic-control-function/index";
    }
}

