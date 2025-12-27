package com.springdatajpa1.employeedemo;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;

import com.springdatajpa1.employeedemo.entities.Employee;
import com.springdatajpa1.employeedemo.services.EmployeeServices;

@Controller
public class EmployeeController {
	@Autowired
	private EmployeeServices empserv;
	@GetMapping("/")
public String addEmployee()
{
	return "index.jsp";
}
	@GetMapping("/newEmployee")
	public String newEmp()
	{
		return "newEmployee.jsp";
	}
	@PostMapping("/addemp")
	public String add(Employee obj,Model m)
	{
		String status=empserv.addNewEmployee(obj);
		m.addAttribute("msg","New Employee Added Successfully...");
		m.addAttribute("status",status);
		return "ActivityStatus.jsp";
	}
	@GetMapping("/EmployeeReport")
	public String view(Model m)
	{
		List<Employee>list=empserv.getAllEmployees();
		m.addAttribute("emplist",list);
		return "EmployeeReport.jsp";
	}
	@GetMapping("/search")
	public String search()
	{
		return "search.jsp";
	}
	@PostMapping("/searchemp")
	public String searchEmpid(int empid,Model m)
	{
		Employee obj=empserv.searchOnId(empid);
		m.addAttribute("data",obj);
		return "SearchResult.jsp";
		
	}
	@GetMapping("/delete")
	public String deleteEmp()
	{
		return "delete.jsp";
	}
	@PostMapping("/delemp")
	public String del(int empid,Model m)
	{
		String status;
		status=empserv.deleteEmployee(empid);
		m.addAttribute("status",status);
		m.addAttribute("msg","Employee deleted successfully....");
		return "ActivityStatus.jsp";
	}
	@GetMapping("/updateEmployee")
	public String updateEmp()
	{
		return "updateEmployee.jsp";
	}
	@PostMapping("/updateemp")
	public String updateEmpDetails(int empid,int amt,String post,Model m)
	{
		String status=empserv.update(empid,amt,post);
		m.addAttribute("status",status);
		m.addAttribute("msg","Employee salary and position updated...");
		return "ActivityStatus.jsp";
	}
}
