package com.springdatajpa1.employeedemo;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

@SpringBootApplication
public class EmployeedemoApplication {

	public static void main(String[] args) {
		SpringApplication.run(EmployeedemoApplication.class, args);
		System.out.println("Spring Boot Data JPA Running...");
	}

}
