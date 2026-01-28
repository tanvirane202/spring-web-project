package com.mobileshop.productadminsystem1.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.mobileshop.productadminsystem1.entities.Admin;
import com.mobileshop.productadminsystem1.entities.Product;
import com.mobileshop.productadminsystem1.services.AdminService;
import com.mobileshop.productadminsystem1.services.ProductService;


@Controller
public class ProductController {

	@Autowired
	private AdminService adminServ;
	@Autowired
	private ProductService productServ;
	@GetMapping("/")
	public String register()
	{
		return "index.jsp";
	}
	@PostMapping("/addadmin")
	public String add(Model m,Admin obj)
	{
		String status=adminServ.addNewAdmin(obj);
		m.addAttribute(status,"status");
		m.addAttribute("msg","new Admin added");
		return "activitystatus1.jsp";
	}
	@GetMapping("/login")
	public String login()
	{
		return "login.jsp";
	}
	@GetMapping("/productmodule")
	public String productData()
	{
		return "productmodule.jsp";
	}
	@PostMapping("/productmodule")
	public String show(@RequestParam("ownernm") String ownernm,@RequestParam("password")String password,Model m)
	{
		String status=adminServ.checkLogin(ownernm,password);
		if(status.equals("success"))
		{
			
			m.addAttribute("status", status);
			m.addAttribute("msg","Welcome to the product module");
			return "productmodule.jsp";
		}
		else
		{
			m.addAttribute("status", status);
			m.addAttribute("msg","Login Failed");
			return "activitystatus1.jsp";
		}
		
	}
	@GetMapping("/addproduct")
	public String addProduct()
	{
		return "addproduct.jsp";
	}
	@PostMapping("/itemadded")
	public String newItem(Product obj,Model m)
	{
		String status=productServ.addItem(obj);
		if(obj!=null)
		{
			m.addAttribute("msg","Item added successfully....");
			m.addAttribute("status", status);
			return "activitystatus.jsp";
		}
		else
		{
			m.addAttribute("msg","Item not added....");
			m.addAttribute("status", status);
			return "activitystatus.jsp";
		}
	}
	
	@GetMapping("/viewproducts")
	public String showBrand(Model m)
	{
		List<Product>list=productServ.showItems();
		m.addAttribute("productList",list);
		return "viewproducts.jsp";
	}
	@PostMapping("/viewproducts")
	public String seachByBrand(@RequestParam("brand") String brand,Model m)
	{
		List<Product>list1=productServ.showByBrand(brand);
		m.addAttribute("brand",brand);
		m.addAttribute("productList", list1);
		return "viewproducts.jsp";
	}
	
	@PostMapping("/lowstock")
	public String seachByStockQuantity(@RequestParam(name="stockquantity",required=false,defaultValue="0") int stockquantity,Model m)
	{
		
		List<Product>list2=productServ. showByStock(stockquantity);
		m.addAttribute("stockquantity",stockquantity);
		m.addAttribute("productList", list2);
		return "viewproducts.jsp";
	}
	
	@GetMapping("/deleteproduct")
	public String deleteData()
	{
		return "deleteproduct.jsp";
	}
	@PostMapping("/deletionconfirm")
	public String showMesg()
	{
		return "deletionconfirm.jsp";
	}
	@PostMapping("/activitystatus")
	public String deleted(Model m,Product obj,String ch,int prodid)
	{
		
		if(obj!=null && "yes".equalsIgnoreCase(ch))
		{
			obj=productServ.deleteItem(obj,prodid,ch);
			m.addAttribute("msg","Item Deleted successfully...");
			return "activitystatus.jsp";
		}
		else
		{
			m.addAttribute("msg","Item not deleted");
			return "activitystatus.jsp";
		}
		
	
}
	@GetMapping("/updateproduct")
	public String updateData()
	{
		
		return "updateproduct.jsp";
	}
	@GetMapping("/updateprice")
	public String updatePriceOfProduct()
	{
		return "updateprice.jsp";
	}
	@PostMapping("/updatedprice")
	public String updatedPrice(@RequestParam(name="prodid",defaultValue="0")int prodid,@RequestParam("price")int price,Product obj,Model m)
	{
		String status=productServ.updateProductByPrice(prodid,price,obj);
		if("success".equals(status))
		{
			m.addAttribute("status", status);
			m.addAttribute("msg","Updated Price successfully...");
			return "activitystatus.jsp";
		}
		else
		{
			m.addAttribute("status", status);
			m.addAttribute("msg","Price not updated...");
			return "activitystatus.jsp";
		}
	}
	@GetMapping("/updatestockquantity")
	public String updateQuantity()
	{
		return "updatestockquantity.jsp";
	}
	@PostMapping("/updatedstockquantity")
	public String updatedQuantity(@RequestParam(name="prodid",defaultValue="0")int prodid,@RequestParam("stockquantity")int stockquantity,Product obj,Model m)
	{
		String status=productServ.updateProductByStockquantity(prodid,stockquantity,obj);
		if("success".equals(status))
		{
			m.addAttribute("status", status);
			m.addAttribute("msg","Updated Stock quantity successfully...");
			return "activitystatus.jsp";
		}
		else
		{
			m.addAttribute("status", status);
			m.addAttribute("msg","Stock  not updated...");
			return "activitystatus.jsp";
		}
	}
	@GetMapping("/updatefeatures")
	public String updateFeatuOfProduct()
	{
		return "updatefeatures.jsp";
	}
	@PostMapping("/updatedfeature")
	public String updatedFeature(@RequestParam(name="prodid",defaultValue="0")int prodid,@RequestParam("features")String features,Product obj,Model m)
	{
		String status=productServ.updateProductByFeatures(prodid,features,obj);
		if("success".equals(status))
		{
			m.addAttribute("status", status);
			m.addAttribute("msg","Features Updated successfully...");
			return "activitystatus.jsp";
		}
		else
		{
			m.addAttribute("status", status);
			m.addAttribute("msg","Feature not  updated...");
			return "activitystatus.jsp";
		}
	}
	@GetMapping("/updatewarrantyperiod")
	public String updateWarrantyPeriod()
	{
		return "updatewarrantyperiod.jsp";
	}
	@PostMapping("/updatedwarrantyperiod")
	public String updatedwarranty(@RequestParam(name="prodid",defaultValue="0")int prodid,@RequestParam("warranty_period")String warranty_period,Product obj,Model m)
	{
		String status=productServ.updateProductByWarrantyPeriod(prodid,warranty_period,obj);
		if("success".equals(status))
		{
			m.addAttribute("status", status);
			m.addAttribute("msg","Warranty of product Updated successfully...");
			return "activitystatus.jsp";
		}
		else
		{
			m.addAttribute("status", status);
			m.addAttribute("msg","Warranty of product  not  updated...");
			return "activitystatus.jsp";
		}
	}
}

	

	

