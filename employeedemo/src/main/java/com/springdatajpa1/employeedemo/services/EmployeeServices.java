package com.springdatajpa1.employeedemo.services;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.springdatajpa1.employeedemo.entities.Employee;
import com.springdatajpa1.employeedemo.repositories.EmployeeRepository;

@Service
public class EmployeeServices {
	@Autowired 
private EmployeeRepository empRepo;
	public String addNewEmployee(Employee obj)
	{
		String status;
		try {
		empRepo.save(obj);
		status="success";
	}
		catch(Exception e)                
		{
			status="failed";
		}
		return status;
}
	public List<Employee> getAllEmployees()
	{
		List<Employee>list=empRepo.findAll();
		return list;
	}
	
	public Employee searchOnId(int empid)
	{
		Employee obj=empRepo.findByEmpid(empid);
		if(obj==null)
		{
		obj=new Employee();
		obj.setEname("NA");
		obj.setPosition("-");
		obj.setDepartment("-");
		obj.setCmpnm("-");
		obj.setSalary(0);
	}
		return obj;
	}
	public String deleteEmployee(int empid)
	{
		String status= " ";
		Employee obj=empRepo.findByEmpid(empid);
		if(obj!=null)
		{
        System.out.println(obj.getEname());
        System.out.println(obj.getPosition());
        System.out.println(obj.getSalary());
        empRepo.delete(obj);
        status="success";
		}
		else
		{
			System.out.println("Not Found....");
			status="failed";
		}
		return status;
	}
	public String update(int empid,int amt,String post)
	{
		String status;
		Employee obj=empRepo.findByEmpid(empid);
		if(obj!=null)
		{
			System.out.println(obj.getSalary());
			obj.setSalary(obj.getSalary()+amt);
			System.out.println(obj.getSalary());
			
			System.out.println(obj.getPosition());
			obj.setPosition(post.trim()+" "+obj.getPosition().trim());
			empRepo.save(obj);
			status="success";
		}
		else
		{
			System.out.println("Not Found...");
			status="failed";
		}
		return status;
	}
	
}
