<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"
    import="java.util.List, com.app.model.Product" %>
<!DOCTYPE html>
<html>
<head>
<meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Product Management</title>
    <style>
:root {
    --primary: #2563eb;
    --secondary: #64748b;
    --success: #22c55e;
    --danger: #ef4444;
    --bg: #f8fafc;
    --text: #1e293b;
}

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
}

body{
    font-family:'Segoe UI',Tahoma,Geneva,Verdana,sans-serif;
    background:var(--bg);
    color:var(--text);
    padding:20px;
}

.container{
    width:100%;
    max-width:1400px;
    margin:auto;
    background:#fff;
    border-radius:12px;
    padding:20px;
    box-shadow:0 4px 12px rgba(0,0,0,.1);
}

h2{
    margin-bottom:20px;
    color:var(--primary);
}

.btn{
    display:inline-block;
    padding:10px 18px;
    border:none;
    border-radius:6px;
    text-decoration:none;
    cursor:pointer;
    font-weight:bold;
}

.btn-add{
    background:var(--primary);
    color:#fff;
    margin-bottom:20px;
}

.btn-order{
    background:var(--success);
    color:#fff;
}

.btn:hover{
    opacity:.9;
}

.table-container{
    width:100%;
    overflow-x:auto;
    border:1px solid #ddd;
    border-radius:8px;
}

table{
    width:100%;
    min-width:1600px;
    border-collapse:collapse;
}

th{
    background:#2563eb;
    color:white;
    padding:14px;
    white-space:nowrap;
    text-align:left;
}

td{
    padding:12px;
    border-bottom:1px solid #eee;
    white-space:nowrap;
}

tr:nth-child(even){
    background:#fafafa;
}

tr:hover{
    background:#eef6ff;
}

.description{
    max-width:250px;
    white-space:normal;
    word-wrap:break-word;
}

.form-inline{
    display:flex;
    gap:6px;
    align-items:center;
}

.form-inline input{
    padding:7px;
    border:1px solid #ccc;
    border-radius:4px;
}

.footer-links{
    margin-top:20px;
}

.footer-links a{
    color:var(--primary);
    text-decoration:none;
    font-weight:bold;
}

@media(max-width:768px){

    body{
        padding:10px;
    }

    .container{
        padding:15px;
    }

    h2{
        font-size:24px;
    }

    .btn-add{
        width:100%;
        text-align:center;
    }

    .form-inline{
        flex-direction:column;
        align-items:stretch;
    }

    .form-inline input,
    .form-inline button{
        width:100%;
    }

    table{
        min-width:1600px;
    }
}
    </style>
</head>
<body>

<div class="container">
    <h2>Product Management Inventory</h2>
    
    <a href="add-product.jsp" class="btn btn-add">+ Add New Product</a>

<div class="table-container">
<table>
        <thead>
            <tr>
                <th>ID</th>
                <th>Name</th>
                <th>Price</th>
                <th>Stock</th>
                 <th>DISCOUNT_PERCENT</th>
                <th>MIN_STOCK_LEVEL</th>
                <th>CATEGORY</th>
                 <th>BRAND</th>
                <th>SUPPLIER_BRAND</th>
                <th>DESCRIPTION</th>
                <th>Quick Order</th>
            </tr>
        </thead>
        <tbody>
        <%
            List<Product> list = (List<Product>) request.getAttribute("products");
            if(list != null && !list.isEmpty()) {
                for(Product p : list) {
        %>
        <tr>
            <td><strong>#<%= p.getId() %></strong></td>
            <td><%= p.getName() %></td>
            <td style="color: var(--primary); font-weight: 600;">$<%= p.getPrice() %></td>
            <td>
                <span style="color: <%= p.getQuantity() < 5 ? "red" : "inherit" %>">
                    <%= p.getQuantity() %> 
                </span>
            </td>
            <td><%= p.getDiscountPercent() %></td>
            <td><%= p.getMinstocklevel() %></td>
            <td><%= p.getCategory() %></td>
            <td><%= p.getBrand() %></td>
            <td><%= p.getSupplierEmail() %></td>
            <td class="description"><%= p.getDescription() %></td>
            <td>
                <form action="order.jsp" method="post">

    <input type="hidden" name="productId" value="<%=p.getId()%>">

    <input type="hidden" name="name" value="<%=p.getName()%>">

    <input type="hidden" name="price" value="<%=p.getPrice()%>">

    <input type="hidden" name="brand" value="<%=p.getBrand()%>">

    <input type="hidden" name="category" value="<%=p.getCategory()%>">

    <input type="hidden" name="stock" value="<%=p.getQuantity()%>">

    <button class="btn btn-order">
        Buy Now
    </button>

</form>
            </td>
        </tr>
        <%      } 
            } else { %>
        <tr>
            <td colspan="5" style="text-align:center; padding: 40px; color: var(--secondary);">
                No products found. <a href="add-product.jsp">Add your first product now</a>.
            </td>
        </tr>
        <% } %>
        </tbody>
    </table>
    </div>

    <div class="footer-links">
        <a href="orders">View Order History &rarr;</a>
    </div>
</div>

</body>
</html>