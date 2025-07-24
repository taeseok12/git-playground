package controller;

import model.User;
import service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;
import org.springframework.ui.Model;

@Controller
public class UserController {

    @Autowired
    private UserService userService;

    // 메인 페이지
    @GetMapping("/")
    public String main() {
        return "main"; // main.jsp
    }

    // 회원가입 폼
    @GetMapping("/register")
    public String showRegisterForm(Model model) {
        model.addAttribute("user", new User());
        return "register"; // register.jsp
    }

    // 회원가입 처리 
    @PostMapping("/register.do")
    public String register(@ModelAttribute("user") User user) {
        userService.register(user); 
        return "redirect:/login"; 
    }

    // 로그인 폼
    @GetMapping("/login")
    public String showLoginForm() {
        return "login"; // login.jsp
    }
}
