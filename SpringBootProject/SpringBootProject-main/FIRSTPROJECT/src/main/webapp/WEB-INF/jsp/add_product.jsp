<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Add Product</title>
	<link rel="stylesheet" type="text/css" href="/css/add_product.css?v=2">


</head>
<body>
        <h2>Add Product</h2>

    <form action="/addproduct" method="POST">
        <!-- Product Name -->
        <label for="ProductName">Product Name:</label>
        <input type="text" id="ProductName" name="ProductName" placeholder="Enter Product Name" required/><br><br>

        <!-- Price -->
        <label for="Price">Price:</label>
        <input type="number" id="Price" name="Price" placeholder="Enter Price" required/><br><br>

        <!-- Quantity -->
        <label for="quantity">Quantity:</label>
        <input type="number" id="quantity" name="quantity" placeholder="Enter Quantity" required/><br><br>

        <!-- Submit Button -->
        <button type="submit">Add Product</button>
    </form>
     
	<form action="/home">
		    <input type="submit" value="Back to Home">
		</form>
	
</body>
</html>
