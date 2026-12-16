<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="ja">
<head>
<meta charset="UTF-8">
<title>購入履歴一覧画面</title>
</head>
<body>
	<h1>購入履歴</h1>
	
	<%-- 条件分岐 --%>
	<c:choose>
		<%-- 代替フロー: 購入履歴が空の場合 --%>
		<c:when test="${empty buyList}">
			<p>購入した商品はありません</p>
		</c:when>
		
		<%-- 購入データがある場合 --%>
		<c:otherwise>
			<table>
				<thead>
					<tr>
						<th>購入ID</th>
						<th>商品ID</th>
						<th>購入日</th>
						<th>受取場所<th>
					</tr>
				</thead>
				<tbody>
				<%-- 繰り返し処理 --%>
				<c:forEach var="buy" items="${buyList}">
					<tr>
						<%-- Buyクラスのゲッター値を表示 --%>
						<td><c:out value="${buy.buyId}" /></td>
						<td><c:out value="${buy.goodsId}" /></td>
						<td><c:out value="${buy.buyDate}" /></td>
						<td><c:out value="${buy.pickup_point}" /></td>
					</tr>
				</c:forEach>
			</tbody>
		</table>
	</c:otherwise>
</c:choose>
</body>
</html>