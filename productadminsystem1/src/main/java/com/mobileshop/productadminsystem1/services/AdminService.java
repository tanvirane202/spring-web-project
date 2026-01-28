              package com.mobileshop.productadminsystem1.services;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.mobileshop.productadminsystem1.entities.Admin;
import com.mobileshop.productadminsystem1.repositories.AdminRepository;

@Service
public class AdminService {
	@Autowired
private AdminRepository adminRepo;
	
	public String addNewAdmin(Admin  obj)
	{
		String status;
		if(obj !=null)
		{
			adminRepo.save(obj);
			status="success";
		}
		else
		{
			status="failed";
		}
		return status;
	}
	
	public String checkLogin(String ownernm,String password)
	{
		String status;
		Admin obj=adminRepo.findByOwnernm(ownernm);
		if(obj!=null && obj.getPassword().equals(password))
		{
			status="success";
		}
		else
		{
			status="failed";
		}
		return status;
	}    
}
