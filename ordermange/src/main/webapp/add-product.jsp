<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>

<title>Add New Product</title>

<style>
:root {
	--primary: #2563eb;
	--bg: #f8fafc;
}

body {
	font-family: 'Inter', sans-serif;
	background: var(--bg);
	margin: 0;
	padding: 40px;
}

.form-card {
	background: white;
	padding: 35px;
	border-radius: 20px;
	box-shadow: 0 20px 50px rgba(0, 0, 0, .08);
	width: 100%;
	max-width: 500px;
	margin: auto;
}

h2 {
	text-align: center;
	color: #1e293b;
}

.steps {
	display: flex;
	justify-content: center;
	gap: 10px;
	margin-bottom: 25px;
}

.step {
	width: 12px;
	height: 12px;
	background: #cbd5e1;
	border-radius: 50%;
}

.step.active {
	background: #2563eb;
}

.section {
	display: none;
}

.section.active {
	display: block;
}

.input-group {
	margin-bottom: 15px;
}

.back-link {
	display: inline-block;
	margin-top: 25px;
	text-decoration: none;
	color: var(--accent);
	font-weight: 500;
}

.back-link:hover {
	text-decoration: underline;
}

label {
	display: block;
	margin-bottom: 6px;
	font-weight: 600;
	color: #64748b;
}

input, textarea {
	width: 100%;
	padding: 12px;
	border: 2px solid #e2e8f0;
	border-radius: 10px;
	box-sizing: border-box;
}

textarea {
	height: 80px;
	resize: none;
}

button {
	width: 100%;
	padding: 13px;
	border: none;
	border-radius: 10px;
	background: #2563eb;
	color: white;
	font-size: 16px;
	cursor: pointer;
	margin-top: 15px;
}

button:hover {
	background: #1d4ed8;
}

.btn-group {
	display: flex;
	gap: 10px;
}

.btn-secondary {
	background: #64748b;
}

.row {
	display: flex;
	gap: 15px;
}

.row .input-group {
	flex: 1;
}
</style>


</head>


<body>


	<div class="form-card">


		<h2>✨ Add New Product</h2>



		<div class="steps">

			<div class="step active" id="dot1"></div>

			<div class="step" id="dot2"></div>

		</div>



		<form action="addProduct" method="post">



			<!-- SECTION 1 -->

			<div class="section active" id="section1">


				<div class="input-group">

					<label>SKU</label> <input type="text" name="sku"
						placeholder="SKU1001" required>

				</div>



				<div class="input-group">

					<label>Product Name</label> <input type="text" name="name"
						placeholder="Product name" required>

				</div>



				<div class="input-group">

					<label>Category</label> <input type="text" name="CATEGORY" required>

				</div>



				<div class="input-group">

					<label>Brand</label> <input type="text" name="BRAND" required>

				</div>



				<div class="input-group">

					<label>Supplier Brand</label> <input type="text"
						name="SUPPLIER_BRAND" required>

				</div>



				<div class="input-group">

					<label>Description</label>

					<textarea name="DESCRIPTION"></textarea>

				</div>



				<button type="button" onclick="nextStep()">Next →</button>


			</div>





			<!-- SECTION 2 -->

			<div class="section" id="section2">



				<div class="row">


					<div class="input-group">

						<label>Discount %</label> <input type="number"
							name="DISCOUNT_PERCENT" required>

					</div>



					<div class="input-group">

						<label>Quantity</label> <input type="number" name="QUANTITY"
							required>

					</div>


				</div>




				<div class="row">


					<div class="input-group">

						<label>Min Stock Level</label> <input type="number"
							name="MIN_STOCK_LEVEL" required>

					</div>



					<div class="input-group">

						<label>Price</label> <input type="number" step="0.01" name="price"
							required>

					</div>


				</div>



				<div class="btn-group">


					<button type="button" class="btn-secondary"
						onclick="previousStep()">← Back</button>


					<button type="submit">Save Product</button>


				</div>


			</div>
<a href="products" class="back-link"> ← Return to Inventory </a>



		</form>



	</div>





	<script>
		function nextStep() {

			document.getElementById("section1").classList.remove("active");

			document.getElementById("section2").classList.add("active");

			document.getElementById("dot1").classList.remove("active");

			document.getElementById("dot2").classList.add("active");

		}

		function previousStep() {

			document.getElementById("section2").classList.remove("active");

			document.getElementById("section1").classList.add("active");

			document.getElementById("dot2").classList.remove("active");

			document.getElementById("dot1").classList.add("active");

		}
	</script>


</body>

</html>