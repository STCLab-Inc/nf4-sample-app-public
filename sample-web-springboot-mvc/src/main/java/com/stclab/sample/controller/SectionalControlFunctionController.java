package com.stclab.sample.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class SectionalControlFunctionController {

    @GetMapping("/sectional-control-function/section1")
    public String section1() {
        return "sectional-control-function/section1";
    }

    @GetMapping("/sectional-control-function/section2")
    public String section2() {
        return "sectional-control-function/section2";
    }

    @GetMapping("/sectional-control-function/end")
    public String end() {
        return "sectional-control-function/end";
    }
}

