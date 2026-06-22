package com.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class MainController {

	@GetMapping({"/", "/index", "/index.jsp"})
	public String index() {
		return "index";
	}

	@GetMapping({"/aboutus", "/aboutus.jsp"})
	public String aboutus() {
		return "aboutus";
	}

	@GetMapping({"/contactus", "/contactus.jsp"})
	public String contactus() {
		return "contactus";
	}

	@GetMapping({"/signup", "/signup.jsp"})
	public String signup() {
		return "signup";
	}

	@GetMapping({"/user_login", "/user_login.jsp"})
	public String userLogin() {
		return "user_login";
	}

	@GetMapping({"/admin_login", "/admin_login.jsp"})
	public String adminLogin() {
		return "admin_login";
	}

	@GetMapping({"/doctor_login", "/doctor_login.jsp"})
	public String doctorLogin() {
		return "doctor_login";
	}
}
