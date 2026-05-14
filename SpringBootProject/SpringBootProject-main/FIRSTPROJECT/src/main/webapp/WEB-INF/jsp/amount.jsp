<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Buy Product</title>
    <link rel="stylesheet" type="text/css" href="/css/payment.css">
</head>
<body>

    <h2>Buy Product</h2>

    <!-- Buy Product Button -->
    <button onclick="openPaymentForm()">Buy</button>

    <!-- Payment Form Modal -->
    <div id="paymentModal" class="modal">
        <div class="modal-content">
            <span class="close" onclick="closePaymentForm()">&times;</span>
            
            <h3>Complete Your Purchase</h3>

            <form id="paymentForm" method="POST" action="/processPayment">
                <label for="quantity">Quantity:</label>
                <input type="number" id="quantity" name="quantity" placeholder="Enter Quantity" required><br><br>

                <label for="price">Price per Item:</label>
                <input type="number" id="price" name="price" value="100" readonly><br><br> <!-- Example price -->

                <label for="totalPrice">Total Price:</label>
                <input type="text" id="totalPrice" name="totalPrice" readonly><br><br>

                <button type="submit">Proceed to Payment</button>
            </form>
        </div>
    </div>

    <script>
        // Open payment modal
        function openPaymentForm() {
            document.getElementById("paymentModal").style.display = "block";
        }

        // Close payment modal
        function closePaymentForm() {
            document.getElementById("paymentModal").style.display = "none";
        }

        // Calculate the total price based on quantity
        document.getElementById("quantity").addEventListener("input", function() {
            var pricePerItem = parseFloat(document.getElementById("price").value);
            var quantity = parseInt(document.getElementById("quantity").value);
            
            if (!isNaN(pricePerItem) && !isNaN(quantity)) {
                var totalPrice = pricePerItem * quantity;
                document.getElementById("totalPrice").value = totalPrice.toFixed(2); // Show the total price with 2 decimal places
            } else {
                document.getElementById("totalPrice").value = ""; // Clear the total price if inputs are invalid
            }
        });
    </script>

</body>
</html>
