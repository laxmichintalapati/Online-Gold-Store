<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.goldstore.model.Product" %>
<%@ page import="com.goldstore.dao.ProductDAO" %>
<%@ page import="com.goldstore.util.DBConnection" %>

<%
    ProductDAO productDAO = new ProductDAO();
    List<Product> productList = productDAO.getAllProducts();
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Online Gold Store</title>
    <link rel="stylesheet" href="assets/css/styles.css">
</head>
<body>
    <header>
        <h1>Welcome to the Online Gold Store</h1>
    </header>
    <main>
        <section>
            <h2>Available Products</h2>
            <div class="product-list">
                <%
                    for (Product product : productList) {
                %>
                    <div class="product-item">
                        <img src="<%= product.getImageUrl() %>" alt="<%= product.getName() %>">
                        <h3><%= product.getName() %></h3>
                        <p><%= product.getDescription() %></p>
                        <p>Price: $<%= product.getPrice() %></p>
                        <a href="product?id=<%= product.getId() %>">View Details</a>
                    </div>
                <%
                    }
                %>
            </div>
        </section>
    </main>
    <footer>
        <p>&copy; 2023 Online Gold Store. All rights reserved.</p>
    </footer>
    <script src="assets/js/main.js"></script>
</body>
</html>