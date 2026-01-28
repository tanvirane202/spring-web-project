package com.mobileshop.productadminsystem1.services;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.mobileshop.productadminsystem1.entities.Product;
import com.mobileshop.productadminsystem1.repositories.ProductRepository;

@Service
public class ProductService {
	@Autowired
private ProductRepository productRepo;

	public String addItem(Product obj)
	{
		String status;
		if(obj!=null)
		{
			productRepo.save(obj);
			status="success";
		}
		else
		{
			status="failed";
		}
		return status;
	}
	
	public List<Product> showItems()
	{
		List<Product>list=productRepo.findAll();
		return list;
	}
	
	public List<Product> showByBrand(String brand)
	{
		List<Product>list1=productRepo.findByBrand(brand);
		return list1;
	}
	public List<Product> showByStock(int stockquantity)
	{
		List<Product>list2=productRepo.findByStockquantityLessThan(stockquantity);
		return list2;
	}
	
	public Product deleteItem(Product obj,int prodid,String ch)
	{
		obj=productRepo.findByProdid(prodid);
		if(obj!=null && "yes".equalsIgnoreCase(ch))
		{
			productRepo.delete(obj);
			return obj;
		}
		else
		{
			return null;
		}
	}
	public String  updateProductByPrice(int prodid,int price,Product obj)
	{
		String status;
		obj=productRepo.findByProdid(prodid);
		if(obj!=null && obj.getProdid()==prodid)
		{
			System.out.println(price);
			obj.setPrice(price);
			productRepo.save(obj);
			status="success";
			}
		else
		{
			status="failed";
		}
		return status;
	}
	public String updateProductByStockquantity(int prodid,int stockquantity,Product obj)
	{
		String status="";
		obj=productRepo.findByProdid(prodid);
		if(obj!=null && obj.getProdid()==prodid)
		{
			System.out.println(stockquantity);
			obj.setStockquantity(stockquantity);
			productRepo.save(obj);
			status="success";
		}
		else
		{
			status="failed";
		}
		return status;
	}
	public String updateProductByFeatures(int prodid,String features,Product obj)
	{
		String status="";
		obj=productRepo.findByProdid(prodid);
		if(obj!=null && obj.getProdid()==prodid)
		{
			System.out.println(features);
			obj.setFeatures(features);
			productRepo.save(obj);
			status="success";
		}
		else
		{
			status="failed";
		}
		return status;
	}
	public String updateProductByWarrantyPeriod(int prodid,String warranty_period,Product obj)
	{
		String status="";
		obj=productRepo.findByProdid(prodid);
		if(obj!=null && obj.getProdid()==prodid)
		{
			System.out.println(warranty_period);
			obj.setWarranty_period(warranty_period);
			productRepo.save(obj);
			status="success";
		}
		else
		{
			status="failed";
		}
		return status;
	}
}
