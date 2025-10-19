package com.springboot.controller;


import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.ModelAndView;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.springboot.service.DormitoriesService;

import org.springframework.web.multipart.MultipartFile;

@Controller
public class DormController {
    @Autowired
    private DormitoriesService dormitoriesService;

    @GetMapping("/checkAddDorm")
    public ModelAndView checkAddDorm(
        @RequestParam(value = "check") boolean check) {
        ModelAndView mav = new ModelAndView("dormManager");
        if(check) {
            mav.addObject("isWannaAddDorm", false);
        } else {
            mav.addObject("isWannaAddDorm", true);
        }
        mav.addObject("dormList", dormitoriesService.getAllDorms());
        return mav;
    }

    @PostMapping("/addDorm")
    public ModelAndView addDorm(
        @RequestParam("name") String dormName,
        @RequestParam("address") String dormAddress,
        @RequestParam(value="imgFile",required = false) MultipartFile imgFile,
        @RequestParam("managerName") String managerName,
        @RequestParam("contactNumber") String contactNumber
        )
    {
        ModelAndView mav = new ModelAndView("dormManager");
        boolean isAdded = dormitoriesService.addDorm(dormName, dormAddress, imgFile, managerName, contactNumber);

        if (!isAdded)
            mav.addObject("dormAdd", "ไม่สามารถเพิ่มหอพักได้ กรุณาลองใหม่อีกครั้ง");
        else
            mav.addObject("dormAddSuccess", "เพิ่มหอพักสำเร็จ");

        mav.addObject("dormList", dormitoriesService.getAllDorms());
        mav.addObject("isWannaAddDorm", false);
        return mav;
    }
    
    @GetMapping("/dormManager")
    public ModelAndView dormManager(
            @RequestParam(value = "add", required = false) Boolean add,
            @RequestParam(value = "editId", required = false) Integer editId) {

        ModelAndView mav = new ModelAndView("dormManager");
        mav.addObject("dormList", dormitoriesService.getAllDorms());
        mav.addObject("isWannaAddDorm", Boolean.TRUE.equals(add));
        mav.addObject("editId", editId);
        return mav;
    }
    @PostMapping("/deleteDorm")
    public String deleteDormPost(@RequestParam("dormId") Integer dormId,
                                 RedirectAttributes ra) {
        boolean ok = dormitoriesService.deleteDorm(dormId);
        ra.addFlashAttribute(ok ? "dormAddSuccess" : "dormAdd",
                ok ? "ลบสำเร็จ" : "ลบไม่สำเร็จ");
        return "redirect:/dormManager";
    }
    
    @PostMapping("/updateDorm")
    public String editDorm(
            @RequestParam("dormId") Integer dormId,
            @RequestParam("name") String dormName,
            @RequestParam("address") String dormAddress,
            @RequestParam(value = "imgFile", required = false) MultipartFile imgFile,
            @RequestParam("managerName") String managerName,
            @RequestParam("contactNumber") String contactNumber,
            RedirectAttributes ra) {
        boolean ok = dormitoriesService.updateDorm(dormId, dormName, dormAddress, imgFile, managerName, contactNumber);
        ra.addFlashAttribute(ok ? "dormAddSuccess" : "dormAdd", ok ? "แก้ไขสำเร็จ" : "แก้ไขไม่สำเร็จ");
        return "redirect:/dormManager";
    }
    
}
