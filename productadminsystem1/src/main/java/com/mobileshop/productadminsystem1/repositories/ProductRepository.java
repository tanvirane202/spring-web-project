package com.mobileshop.productadminsystem1.repositories;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.mobileshop.productadminsystem1.entities.Product;

@Repository
public interface ProductRepository extends JpaRepository<Product,Integer>{
Product findByProdid(int prodid);
List<Product> findByBrand(String brand);
List<Product> findByStockquantityLessThan(int stockquantity);
}
