<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<html>
<head>
    <title>Update Product </title>
	<link rel="stylesheet" type="text/css" href="/css/update.css?v=2">
     
</head>
<body>
    <h2>Update Product</h2>

    <form action="/update" method="get">
        <label for="id">Product ID:</label>
        <input type="number" id="id" name="id" required>
        <br><br>
				
        <label for="price">New Price:</label>
        <input type="number" step="0.01" id="price" name="price" required>
        <br><br>

        <button type="submit">Update</button>
    </form>

    <br>
    <c:if test="${not empty message}">
        <p style="color:black;">${message}</p>
    </c:if>
	
	<form action="/home">
	    <input type="submit" value="Back to Home">
	</form>
	
</body>
</html>
