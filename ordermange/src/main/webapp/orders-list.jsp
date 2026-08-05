<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="java.util.List, com.app.model.Order"%>

<!DOCTYPE html>
<html>
<head>

<title>Order History</title>

<style>
:root {
	--primary: #0f172a;
	--accent: #3b82f6;
	--success: #10b981;
	--bg: #f1f5f9;
}

body {
	font-family: 'Inter', system-ui, sans-serif;
	background: var(--bg);
	margin: 0;
	padding: 30px;
	color: #334155;
}

.card {
	max-width: 1200px;
	margin: auto;
	background: white;
	padding: 30px;
	border-radius: 16px;
	box-shadow: 0 10px 25px rgba(0, 0, 0, 0.05);
}

h2 {
	font-size: 1.8rem;
	color: var(--primary);
	margin-bottom: 25px;
}

.table-container {
	overflow-x: auto;
}

table {
	width: 100%;
	border-collapse: collapse;
	margin-top: 10px;
	min-width: 900px;
}

th {
	text-align: left;
	padding: 15px;
	background: #f8fafc;
	color: #64748b;
	font-size: .75rem;
	text-transform: uppercase;
	letter-spacing: .05em;
}

td {
	padding: 15px;
	border-bottom: 1px solid #f1f5f9;
	font-size: .95rem;
}

tr:hover {
	background: #f8fafc;
}

.status-pill {
	padding: 5px 12px;
	border-radius: 20px;
	font-size: .8rem;
	font-weight: 600;
	background: #dcfce7;
	color: #166534;
}

.price {
	font-weight: 700;
	color: var(--primary);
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
</style>

</head>


<body>


	<div class="card">


		<h2>📦 Order History</h2>



		<div class="table-container">


			<table>


				<thead>

					<tr>

						<th>Order ID</th>

						<th>Customer</th>

						<th>Quantity</th>

						<th>Total Price</th>

						<th>Status</th>

						<th>Product ID</th>

						<th>Unit Price</th>

						<th>Email</th>

						<th>Shipping Address</th>


					</tr>

				</thead>



				<tbody>


					<%
					List<Order> orders = (List<Order>) request.getAttribute("orders");

					if (orders != null && !orders.isEmpty()) {

						for (Order o : orders) {
					%>


					<tr>


						<td>#<%=o.getOrderId()%>
						</td>


						<td><%=o.getCustomerName()%></td>


						<td><%=o.getQuantity()%> Units</td>



						<td class="price">₹<%=String.format("%.2f", o.getTotalPrice())%>

						</td>



						<td><span class="status-pill"> <%=o.getOrderStatus()%>

						</span></td>



						<td><%=o.getProductId()%></td>



						<td>
₹<%= String.format("%.2f", o.getUnit_price()) %>
</td>



						<td><%=o.getCustomerEmail()%></td>



						<td><%=o.getShippingAddress()%></td>



					</tr>


					<%
					}

					}

					else {
					%>


					<tr>

						<td colspan="9"
							style="text-align: center; padding: 40px; color: #94a3b8;">

							No orders found yet.</td>

					</tr>


					<%
					}
					%>



				</tbody>


			</table>


		</div>



		<a href="products" class="back-link"> ← Return to Inventory </a>



	</div>


</body>

</html>