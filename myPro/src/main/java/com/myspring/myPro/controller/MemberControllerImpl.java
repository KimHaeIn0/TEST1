package com.myspring.myPro.controller;

import javax.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.ModelAndView;

import com.myspring.myPro.service.MemberService;
import com.myspring.myPro.vo.MemberVO;

@Controller
@RequestMapping("/member")
public class MemberControllerImpl {

    @Autowired
    private MemberService memberService;

    @GetMapping("/loginForm.do")
    public String loginForm() {
        return "login";

    @PostMapping("/login.do")
    public ModelAndView doLogin(@RequestParam("id") String id,
                                @RequestParam("pwd") String pwd,
                                HttpSession session) throws Exception {
        MemberVO member = memberService.login(id, pwd);
        if (member != null) {
            session.setAttribute("loginMember", member);
            return new ModelAndView("redirect:/main.do");
        } else {
            ModelAndView mav = new ModelAndView("login");
            mav.addObject("error", "아이디 또는 비밀번호가 올바르지 않습니다.");
            return mav;
        }
    }
}