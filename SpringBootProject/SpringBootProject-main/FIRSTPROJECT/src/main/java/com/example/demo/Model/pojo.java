package com.example.demo.Model;

import jakarta.persistence.Entity;

import jakarta.persistence.Id;
import jakarta.persistence.*;

@Entity
public class pojo {
	
	
	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	private int Id;
	
	private String ProductName;
	private int  quantity;
	private double Price;
	public int getId() {
		return Id;
	}
	public void setId(int id) {
		Id = id;
	}
	public String getProductName() {
		return ProductName;
	}
	public void setProductName(String productName) {
		ProductName = productName;
	}
	public int getQuantity() {
		return quantity;
	}
	public void setQuantity(int quantity) {
		this.quantity = quantity;
	}
	public double getPrice() {
		return Price;
	}
	public void setPrice(double price) {
		Price = price;
	}
	@Override
	public String toString() {
		return "pojo [Id=" + Id + ", ProductName=" + ProductName + ", quantity=" + quantity + ", Price=" + Price + "]";
	}
	
   
}
