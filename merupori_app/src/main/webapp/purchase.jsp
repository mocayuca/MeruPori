<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="ja">
<head>
<meta charset="UTF-8">
<title>商品購入</title>
</head>
<body>
	<h2>商品購入内容</h2>
	<%
		String errorMessage =
			(String) request.getAttribute("errorMessage");
		
		if(errorMessage != null){
	%>
		<p><%= errorMessage %></p>
	<%
		}
	%>
	
	<form action="<%= request.getContextPath() %>/PurchaseServlet"
		  method="post">
		  
		<input type="hidden" name="goodsId"
			   value="<%= request.getAttribute("goodsId") != null
			 		? request.getAttribute("goodsId") : "" %>">
	
	<p>
		配達方法 :
		<select name="deliveryName" required>
			<option value="">選択してください</option>
			<option value="対面">"対面"</option>
			<option value="置き配">"置き配"</option>
			<option value="コンビニ">"コンビニ"</option>
		</select>
	</p>
	
	<p>
		支払方法 :
		<select name="payName" required>
			<option value="">選択してください</option>
			<option value="現金">現金</option>
			<option value="クレジットカード">クレジットカード</option>
			<option value="コンビニ払い">コンビニ払い</option>
		</select>
	</p>
	
	<p>
		受取方法 :
		<input type="text" name="pickup_point"
		 value="<%= request.getAttribute("pickup_point") != null ? request.getAttribute("pickup_point") : "" %>"
		 placeholder="例:路地裏、公園など">
	</p>
	
	<input type="submit" value="決定">
	
	</form>
	
	<br>
	
		<%-- 検索結果画面へ戻るフォーム --%>
	<form action="<%= request.getContextPath() %>/PurchaseServlet" method="post">
		<%
		Object goodsIdObj = request.getAttribute("goodsId");
		String goodsIdStr = (goodsIdObj != null) ? goodsIdObj.toString() : "";
		%>
		<input type="hidden" name="action" value="toGoods">
		<input type="hidden" name="goodsId" value="<%= goodsIdStr %>">
		<input type="submit" value="戻る">
	</form>
			
</body>
</html>