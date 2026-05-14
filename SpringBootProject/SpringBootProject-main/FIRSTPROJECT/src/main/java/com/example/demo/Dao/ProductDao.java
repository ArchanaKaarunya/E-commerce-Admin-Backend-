package com.example.demo.Dao;
import com.example.demo.Dao.ProductDao;
import java.util.*;
import com.example.demo.Model.pojo;


import org.springframework.data.repository.CrudRepository;

public interface  ProductDao extends CrudRepository<pojo,Integer> {
   
	

}
