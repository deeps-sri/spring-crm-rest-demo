package com.luv2code.springdemo.rest;

import java.util.ArrayList;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.luv2code.springdemo.entity.Customer;
import com.luv2code.springdemo.service.CustomerService;

@RestController
@RequestMapping("/test")
public class DemoRestController {
 
	    @Autowired
	    private CustomerService cs;
	    
     	@GetMapping("/hello")
     	public String sayHello() {
     		return "Hello World";
     	}
     	
     	@GetMapping("/customers")
     	public List<Customer> getCustomer(){
     		return cs.getCustomers();
     	}
}
