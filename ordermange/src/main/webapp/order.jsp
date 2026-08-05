<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>

<title>Place Order</title>

<style>
:root {
	--primary: #2563eb;
	--success: #16a34a;
	--bg: #f1f5f9;
	--text: #1e293b;
}

* {
	box-sizing: border-box;
}

body {
	margin: 0;
	padding: 30px;
	font-family: 'Segoe UI', sans-serif;
	background: var(--bg);
	color: var(--text);
}

.container {
	max-width: 800px;
	margin: auto;
	background: white;
	padding: 30px;
	border-radius: 15px;
	box-shadow: 0 5px 20px rgba(0, 0, 0, .1);
}

h2 {
	color: var(--primary);
	border-bottom: 2px solid #ddd;
	padding-bottom: 10px;
}

.product-box {
	background: #f8fafc;
	padding: 20px;
	border-radius: 10px;
	margin-bottom: 25px;
}

.product-box p {
	margin: 8px 0;
	font-size: 16px;
}

label {
	display: block;
	margin-top: 15px;
	font-weight: 600;
}

input, textarea {
	width: 100%;
	padding: 10px;
	margin-top: 5px;
	border: 1px solid #cbd5e1;
	border-radius: 6px;
	font-size: 15px;
}

textarea {
	resize: none;
	height: 90px;
}

button {
	margin-top: 25px;
	width: 100%;
	padding: 12px;
	background: var(--success);
	color: white;
	border: none;
	border-radius: 8px;
	font-size: 16px;
	font-weight: bold;
	cursor: pointer;
}

button:hover {
	background: #15803d;
}

.total {
	margin-top: 20px;
	font-size: 20px;
	color: var(--primary);
	font-weight: bold;
}

.back {
	display: block;
	margin-top: 20px;
	text-decoration: none;
	color: var(--primary);
}
</style>


</head>


<body>


	<%
	String productId = request.getParameter("productId");

	String name = request.getParameter("name");

	String brand = request.getParameter("brand");

	String category = request.getParameter("category");

	double price = Double.parseDouble(request.getParameter("price"));

	int stock = Integer.parseInt(request.getParameter("stock"));
	%>



	<div class="container">


		<h2>🛒 Place Your Order</h2>



		<div class="product-box">

			<h3>Product Details</h3>


			<p>
				<b>Product ID:</b>
				<%=productId%>
			</p>


			<p>
				<b>Name:</b>
				<%=name%>
			</p>


			<p>
				<b>Brand:</b>
				<%=brand%>
			</p>


			<p>
				<b>Category:</b>
				<%=category%>
			</p>


			<p>
				<b>Price:</b> ₹<%=price%>
			</p>


			<p>
				<b>Available Stock:</b>
				<%=stock%>
			</p>


		</div>




		<form action="orders" method="post">


			<!-- Product Details -->

			<input type="hidden" name="productId" value="<%=productId%>">


			<input type="hidden" name="unitPrice" id="unitPrice"
				value="<%=price%>"> <input type="hidden" name="totalPrice"
				id="totalPrice" value="<%=price%>">


			<!-- Customer Details -->


			<label> Customer Name </label> <input type="text" name="customerName"
				placeholder="Enter your name" required> <label>
				Email </label> <input type="email" name="email"
				placeholder="example@gmail.com" required> <label>
				Shipping Address </label>


			<textarea name="address" placeholder="Enter delivery address"
				required></textarea>




			<label> Quantity </label> <input type="number" id="qty" name="qty"
				value="1" min="1" max="<%=stock%>" oninput="calculate()" required>



			<div class="total">

				Total Price: ₹<span id="showTotal"><%=price%></span>

			</div>



			<button type="submit">Confirm Order</button>


		</form>



		<a class="back" href="products"> ← Back to Products </a>



	</div>





	<script>
		function calculate() {

			let price = parseFloat(document.getElementById("unitPrice").value);

			let qty = parseInt(document.getElementById("qty").value);

			let total = price * qty;

			document.getElementById("showTotal").innerHTML = total.toFixed(2);

			document.getElementById("totalPrice").value = total;

		}
	</script>



</body>

</html>
