<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="merupori.app.model.dto.Goods" %>
<%
Goods goods = (Goods) session.getAttribute("cartGoods");
Integer quantity = (Integer) session.getAttribute("cartQuantity");
if (quantity == null) {
   	   quantity = 1;
}

long totalPrice = 0L;
if (goods != null) {
	totalPrice = (long) goods.getPrice() * quantity;
}
%>

<!DOCTYPE html>
<html lang="ja">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>買い物かご</title>

<!-- Google Fonts -->
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Kaisei+Opti&display=swap" rel="stylesheet">

<!-- 共通CSS -->
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>

<body>
	<main class="cart-container">
		<h1>買い物かご</h1>
		
		<% if(goods == null) { %>
			<p>買い物かごに商品はありません</p>
		<% }else { %>
			<div class="cart-item">
				<h2><%= goods.getGoodsname() %></h2>
				<p>単価:\<%= String.format("%,d", goods.getPrice()) %></p>
				
				<form action="${pageContext.request.contextPath}/CartServlet" method="post">
					<input type="hidden" name="action" value="update">
					<label for="quantity">数量 :</label>
					<input id="quantity" type="number" name="quantity" value="<%= quantity %>"min="1" max="99">
					<button type="submit">削除する</button>
				</form>
			</div>
			
			<p class="cart-total">合計 :\<%= String.format("%,d", totalPrice) %></p>
		<% } %>
		</main>
</body>
</html>