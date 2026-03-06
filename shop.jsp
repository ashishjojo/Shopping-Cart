<%@ page language="java" import="java.util.*" %>
<html>
<head>
<title>Shopping Cart</title>
</head>
<body>
<h2>Simple Shopping Cart</h2>

<%
    // Product catalog with prices
    Map<String, Double> products = new LinkedHashMap<String, Double>();
    products.put("Laptop", 800.0);
    products.put("Phone", 500.0);
    products.put("Headphones", 100.0);
    products.put("Keyboard", 50.0);

    // Ensure cart is always a Map
    Object cartObj = session.getAttribute("cart");
    Map<String, Integer> cart;
    if(cartObj == null || !(cartObj instanceof Map)) {
        cart = new HashMap<String, Integer>();
        session.setAttribute("cart", cart);
    } else {
        cart = (Map<String, Integer>) cartObj;
    }

    // Handle adding items
    String[] items = request.getParameterValues("item");
    if(items != null) {
        for(String i : items) {
            String qtyStr = request.getParameter(i + "_qty");
            if(qtyStr != null && !qtyStr.isEmpty()) {
                int qty = Integer.parseInt(qtyStr);
                if(qty > 0) {
                    cart.put(i, cart.getOrDefault(i, 0) + qty);
                }
            }
        }
    }

    // Handle clearing cart
    if(request.getParameter("clear") != null) {
        cart.clear();
    }
%>

<!-- Product selection form -->
<form method="post">
    <h3>Available Products</h3>
    <table border="1" cellpadding="5">
        <tr><th>Product</th><th>Price</th><th>Select</th><th>Quantity</th></tr>
        <%
            for(String p : products.keySet()) {
                double price = products.get(p);
        %>
        <tr>
            <td><%= p %></td>
            <td>$<%= price %></td>
            <td><input type="checkbox" name="item" value="<%= p %>"></td>
            <td><input type="number" name="<%= p %>_qty" value="1" min="1"></td>
        </tr>
        <% } %>
    </table>
    <br>
    <input type="submit" value="Add to Cart">
</form>

<hr>

<!-- Cart display -->
<h3>Your Cart</h3>
<%
    if(cart.isEmpty()) {
        out.println("<p>Your cart is empty.</p>");
    } else {
        double total = 0;
        out.println("<table border='1' cellpadding='5'>");
        out.println("<tr><th>Product</th><th>Quantity</th><th>Price</th><th>Subtotal</th></tr>");
        for(String p : cart.keySet()) {
            int qty = cart.get(p);
            double price = products.get(p);
            double subtotal = qty * price;
            total += subtotal;
            out.println("<tr><td>" + p + "</td><td>" + qty + "</td><td>$" + price + "</td><td>$" + subtotal + "</td></tr>");
        }
        out.println("</table>");
        out.println("<h4>Total: $" + total + "</h4>");
    }
%>

<form method="post">
    <input type="submit" name="clear" value="Clear Cart">
</form>

</body>
</html>