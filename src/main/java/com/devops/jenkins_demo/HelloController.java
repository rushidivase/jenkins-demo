package com.devops.jenkins_demo;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
public class HelloController {

	@GetMapping("/")
	public String hello() {
		int unusedVariable=100;
		return "Version 2- Automatically Deployed by Jenkins!";
	}
}
