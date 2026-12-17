<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="merupori.app.model.dto.Buy" %>
<!DOCTYPE html>
<html lang="ja">
<head>
<meta charset="UTF-8">
<title>購入履歴一覧画面</title>
</head>
<body>
	<h1>購入履歴</h1>

	<%
		List<Buy> buyList = (List<Buy>) request.getAttribute("buyList");
		if (buyList == null || buyList.isEmpty()) {
	%>
		<p>購入した商品はありません</p>
	<%
		} else {
	%>
		<table>
			<thead>
				<tr>
					<th>購入ID</th>
					<th>商品ID</th>
					<th>購入日</th>
					<th>受取場所</th>
				</tr>
			</thead>
			<tbody>
				<%
					for (Buy buy : buyList) {
						String buyId = (buy.getBuyId() != null) ? buy.getBuyId() : "";
						String goodsId = (buy.getGoodsId() != null) ? buy.getGoodsId() : "";
						String buyDate = (buy.getBuyDate() != null) ? buy.getBuyDate().toString() : "";
						String pickupPoint = (buy.getPickup_point() != null) ? buy.getPickup_point() : "";
				%>
					<tr>
						<td><%= buyId %></td>
						<td><%= goodsId %></td>
						<td><%= buyDate %></td>
						<td><%= pickupPoint %></td>
					</tr>
				<%
					}
				%>
			</tbody>
		</table>
	<%
		}
	%>
	<form action="<%= request.getContextPath() %>/menu.jsp" method="get">
		<button type="submit">メニューに戻る</button>
	</form>
</body>
</html>