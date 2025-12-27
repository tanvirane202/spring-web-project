package com.springdatajpa1.employeedemo.repositories;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.springdatajpa1.employeedemo.entities.Employee;

@Repository
public interface EmployeeRepository extends JpaRepository<Employee, Integer>{
Employee findByEmpid(int empid);
}
