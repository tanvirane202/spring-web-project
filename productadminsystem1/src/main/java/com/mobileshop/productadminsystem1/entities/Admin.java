package com.mobileshop.productadminsystem1.entities;

import jakarta.persistence.Entity;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

@Entity
@Table(name="admins")
public class Admin {
	@Id
	private int ownerid;
	private String ownernm;
	private String password;
	
	
	public int getOwnerid() {
		return ownerid;
	}
	public void setOwnerid(int ownerid) {
		this.ownerid = ownerid;
	}
	public String getOwnernm() {
		return ownernm;
	}
	public void setOwnernm(String ownernm) {
		this.ownernm = ownernm;
	}
	public String getPassword() {
		return password;
	}
	public void setPassword(String password) {
		this.password = password;
	}
	

}
