<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<html>
<head>
    <title>Update Product </title>
	<link rel="stylesheet" type="text/css" href="/css/Remove.css?v=2">
     
</head>
<body>
    <h2>Remove Product </h2>

    <form action="/removeproduct" method="get">
        <label for="id">Product ID:</label>
        <input type="number" id="id" name="id" required>
        <br><br>

        <button type="submit">Remove Product</button>
    </form>

    <br>
    <c:if test="${not empty message}">
        <p style="color:green;">${message}</p>
    </c:if>
	
	<form action="/home">
	    <input type="submit" value="Back to Home">
	</form>
	
</body>
</html>
