<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Product Details</title>
    <link rel="stylesheet" type="text/css" href="/css/productDetails.css?v=2">
</head>
<body>

    <h2>Product Details</h2>

    <!-- Display product details -->
    <div class="product-details">
        <p><strong>Product Name:</strong> ${product.productName}</p>
        <p><strong>Price:</strong> ₹${product.price}</p>
        <p><strong>Quantity:</strong> ${product.quantity}</p>
    </div>

    <!-- Buy Now and Back to Home buttons -->
    <form action="/buy" method="POST">
        <input type="submit" value="Buy Now">
    </form>

    <form action="/home">
        <input type="submit" value="Back to Home">
    </form>

</body>
</html>
