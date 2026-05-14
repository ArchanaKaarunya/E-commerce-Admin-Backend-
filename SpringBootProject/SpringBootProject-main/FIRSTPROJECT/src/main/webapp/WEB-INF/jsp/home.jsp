<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Home Page</title>
    <!-- Link to the external home.css file -->
	<link rel="stylesheet" type="text/css" href="/css/home.css?v=3">

</head>
<body>

    <!-- Banner Image -->
	<!-- REMOVE THIS -->
	


  
	<div class="menu">
	       <ul>
	           <li><a href="/home">HOME</a></li>
	           <li><a href="/updatepage">Update Page</a></li>
	           <li><a href="/addproduct">Add Product</a></li>
	           <li><a href="/remove">Remove Product</a></li>
	           <li><a href="/About us">About us</a></li>
	       </ul>
	   </div>
		
	   
	   
	   
	   	

    <!-- Check if there are no products -->
	<div class="product-container">
    <c:if test="${empty products}">
        <p>No products available.</p>
    </c:if>

    <!-- Loop through the products and display them -->
    <c:forEach var="product" items="${products}">
        <div class="product-box" onclick="window.location.href='/productDetails?id=${product.id}'">
            <!-- Product name, price, and quantity details -->
            <h3>${product.productName}</h3>
            <p>Price: ₹${product.price}</p>
            <p>Quantity: ${product.quantity}</p>
        </div>
    </c:forEach>
	</div>

</body>
</html>