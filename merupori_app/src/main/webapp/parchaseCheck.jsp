<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="ja">
<head>
<meta charset="UTF-8">
<title>購入内容の確認</title>
</head>
<body>
	<h2>購入内容の確認</h2>
	<p>以下の内容で購入を確定しますか？</p>
	
	<%
		String errorMessage = (String) request.getAttribute("errorMessage");
		if (errorMessage != null) {
	%>
		<p style="color : red;"><%= errorMessage %></p>
	<%
		}
		
		String goodsId = (String) request.getAttribute("goodsId");
		String deliveryName = (String) request.getAttribute("deliveryName");
		String payName = (String) request.getAttribute("payName");
		String pickup_point = (String) request.getAttribute("pickup_point");
	%>
	
	<table border="1" cellpadding="6" cellspacing="0">
		<tr>
			<th>商品ID</th>
			<td><%= goodsId != null ? goodsId : "" %></td>
		</tr>
		<tr>
			<th>配達方法</th>
			<td><%= deliveryName != null ? deliveryName : "" %></td>
		</tr>
		<tr>
			<th>支払方法</th>
			<td><%= payName != null ? payName : "" %></td>
		</tr>
		<tr>
   			<th>受取方法</th>
    		<td><%= pickup_point != null ? pickup_point : "" %></td>
		</tr>
	</table>
	
	<br>
	
	<%-- 購入を確定するフォーム --%>
	<form action="<%= request.getContextPath() %>/PurchaseServlet" method="post">
		<input type="hidden" name="action" value="complete">
		<input type="hidden" name="goodsId" value="<%= goodsId != null ? goodsId : "" %>">
		<input type="hidden" name="deliveryName" value="<%= deliveryName != null ? deliveryName : "" %>">
		<input type="hidden" name="payName" value="<%= payName != null ? payName : "" %>">
		<input type="hidden" name="pickup_point" value="<%= pickup_point != null ? pickup_point : "" %>">
		<input type="submit" value="購入を確定する">
		</form>
		
	<br>
	
	<%-- 入力画面へ戻るフォーム --%>
	<form action="<%= request.getContextPath() %>/PurchaseServlet" method="get">
		<input type="hidden" name="goodsid" value="<%= goodsId != null ? goodsId : "" %>">
		<input type="submit" value="戻る">
	</form>
</body>
</html>