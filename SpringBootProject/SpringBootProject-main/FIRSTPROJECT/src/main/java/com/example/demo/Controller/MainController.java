package com.example.demo.Controller;

import org.springframework.beans.factory.annotation.Autowired;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import com.example.demo.Dao.ProductDao;
import com.example.demo.Model.pojo;

import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;



import org.springframework.ui.Model;  // Correct import for Model
import java.util.*;

@Controller
public class MainController {

	
	 @Autowired
	 ProductDao dao;
	
	 
	 @RequestMapping("/")
	 public String ahome() {
		     return "home";

	 }
	 
	@GetMapping("/home")
	public String home(Model model) {
		List<pojo> products = new ArrayList<>();
		dao.findAll().forEach(products::add);
		  System.out.println("Fetched products: " + products);
		model.addAttribute("products", products);
        return "home";
	}
	
	@RequestMapping("addproduct")
	public String showaddpage() {
		return "add_product";
	}
	
	@RequestMapping(value="/addproduct",method= RequestMethod.POST)
	public String add(@ModelAttribute pojo product) {
		try {
            dao.save(product);  
            return "add_product";  
        } catch (Exception e) {
            e.printStackTrace(); 
            return "add_product";  
        }
    }
	@RequestMapping("/updatepage")
	public String shoeupdatepage() {
		return "update";
	}
	
	@RequestMapping("/update")
	public String update(@RequestParam("id") int id,@RequestParam("price") double price,Model model ) {
	  pojo product=dao.findById(id).orElse(null);
	  
	  if(product!=null) {
		  product.setPrice(price);
		  dao.save(product);
		  model.addAttribute("message","update was done successfully");
	  }
	  else {
		  model.addAttribute("message","something! went wrong");
	  }
		return "update";
	}
	@RequestMapping("/productDetails")
	public String view(@RequestParam("id") int id,Model model) {
		pojo product=dao.findById(id).orElse(null);
		model.addAttribute("product",product);
		return "productDetails";
	}
	
	@RequestMapping("/About us")
	public String Aboutus(Model model) {
		model.addAttribute("message","COME BACK AGAIN! ");
		return "About";
	}
	@RequestMapping("/buy")
	public String amountdetail() {
		return "amount";
	}
	
	@RequestMapping("/processPayment")
	public String payment(Model model) {
		model.addAttribute("message","Payment is done");
		return "payment";
	}
	
	@RequestMapping("/remove")
	public String Removepage() {
		return "Remove";
	}
	
	@GetMapping("/removeproduct")
	public String RemoveProduct(@RequestParam("id") int id,Model model) {
		dao.deleteById(id);
		model.addAttribute("message","Product Removed!");
		return "Remove";
	}
	
}
