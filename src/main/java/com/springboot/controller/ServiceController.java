package com.springboot.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.servlet.ModelAndView;

@Controller
public class ServiceController {

    @GetMapping("/service/delivery-detail")
    public ModelAndView showDeliveryDetail() {
        ModelAndView mav = new ModelAndView("deliveryDetail");
        return mav;
    }

    @GetMapping("/service/clean-detail")
    public ModelAndView showCleanDetail() {
        ModelAndView mav = new ModelAndView("cleanDetail");
        return mav;
}
    @GetMapping("/service/return-detail")
public ModelAndView showReturnDetail() {
    ModelAndView mav = new ModelAndView("returnDetail");
    return mav;
}


}
