<%@ page import="java.util.List"%>
<%@ page import="merupori.app.model.dto.Goods" %>
<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>商品検索結果</title>
</head>
<body>
<jsp:include page="/menu.jsp" />
   <%
        String categoryid = request.getParameter("categoryid");
        List<Goods> list =
            (List<Goods>) request.getAttribute("list");
    %>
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
			<% for (Goods goods : list) { %>
		<tr>
			<td><%= goods.getGoodsid() %></td>
			<td><%= goods.getGoodsname() %></td>
			<td><%= goods.getPrice() %></td>
			<td><%= goods.getCategoryid() %></td>
			<td><%= goods.getConditionid() %></td>
			<td><%= goods.getDeliveryid() %></td>
			<td><%= goods.isStatus() %></td>
			<td><%= goods.getUserid() %></td>
			<td><%= goods.getRegisterdate() %></td>
			<td><%= goods.getMemo() %></td>
			<td>
				<a href="<%= request.getContextPath() %>/PurchaseServlet?goodsid=<%= goods.getGoodsid() %>">
				購入する
				</a>
			</td>
		</tr>
		<% } %>
		</tbody>
		</table>
	<% } %>
</main>
</body>
</html>