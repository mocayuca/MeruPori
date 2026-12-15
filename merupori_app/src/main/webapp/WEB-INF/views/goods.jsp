<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>商品検索結果</title>
</head>
<body>
<jsp:include page="menu.jsp" />
<main>
	<h1>商品検索結果</h1>
	
	<p>検索カテゴリーID: <%= categoryid != null ? categoryid : "" %></p>
	
	<% if(list == null || list.isEmpty()) { %>
	<p>該当する商品は見つかりません</p>
	<% }else{ %>
		<table border="1">
		<thead>
		<tr>
			<th>商品ID</th>
			<th>商品名</th>
			<th>価格</th>
			<th>カテゴリーID</th>
			<th>商品の状態ID</th>
			<th>配送方法ID</th>
			<th>ステータス</th>
			<th>出品者ID</th>
			<th>登録日時</th>
			<th>メモ</th>
		</tr>
		</table>
		<tbody>
			<% for (Goods goods : List) { %>
		<tr>
			<td><%= goods.getGoodsId() %></td>
			<td><%= goods.getGoodsName() %></td>
			<td><%= goods.getPrice() %></td>
			<td><%= goods.getCategoryId() %></td>
			<td><%= goods.getConditionId() %></td>
			<td><%= goods.getDeliveryId() %></td>
			<td><%= goods.isStatus() %></td>
			<td><%= goods.getUserId() %></td>
			<td><%= goods.getRegisterDate() %></td>
			<td><%= goods.getMemo() %></td>
		</tr>
		<% } %>
		</tbody>
		</table>
	<% } %>
</main>
</body>
</html>