<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.goldstore.model.Product" %>
<%@ page import="java.util.List" %>
<%@ page import="com.goldstore.dao.ProductDAO" %>
<%@ page import="com.goldstore.util.DBConnection" %>

<%
    String productId = request.getParameter("id");
    ProductDAO productDAO = new ProductDAO(DBConnection.getConnection());
    Product product = productDAO.findProductById(Integer.parseInt(productId));
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/styles.css">
    <title><%= product.getName() %> - Online Gold Store</title>
</head>
<body>
    <div class="product-details">
        <h1><%= product.getName() %></h1>
        <img src="<%= product.getImageUrl() %>" alt="<%= product.getName() %>">
        <p>Description: <%= product.getDescription() %></p>
        <p>Price: $<%= product.getPrice() %></p>
        <a href="index.jsp" class="btn">Back to Products</a>
    </div>
</body>
</html>