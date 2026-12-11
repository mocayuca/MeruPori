<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
	
<%@ page import="java.util.List" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="merupori.app.model.dto.Goods" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>管理者画面</title>
</head>
<body>

<form action="AdmindeleteServlet" method="post" onsubmit="return confirmDelete();">
<button type="submit">削除</button>


	<table border="1">
		<tr>
			<th>商品削除</th>
			<th>商品ID</th>
			<th>商品名</th>
			<th>価格</th>
			<th>登録日</th>
			<th>商品説明</th>
			<th>ステータス</th>
			<th>カテゴリー</th>
			<th>ユーザー削除</th>
			<th>ユーザー</th>
			<th>状態</th>
			<th>配達</th>
		</tr>
		<%
		List<Goods> goodslist = (List<Goods>) request.getAttribute("list");
		Goods goods;
		if (goodslist != null) {
			for (int i = 0; i < goodslist.size(); i++) {
				goods = goodslist.get(i);
		%>
		<tr>
			<td><input type="checkbox" name="delete"
				value="<%=goods.getGoodsid()%>" class="row-checkbox"></td>
			<td><%=goods.getGoodsid()%></td>
			<td><%=goods.getGoodsname()%></td>
			<td><%=goods.getPrice()%></td>
			<td><%=goods.getRegisterdate()%></td>
			<td><%=goods.getMemo()%></td>
			<td><%=goods.getStatus()%></td>
			<td><%=goods.getCategoryid()%></td>
			<td><input type="checkbox" name="deleteUser"
				value="<%=goods.getUserid()%>" class="row-checkbox"></td>
			<td><%=goods.getUserid()%></td>
			<td><%=goods.getConditionid()%></td>
			<td><%=goods.getDeriveryid()%></td>
		</tr>
		<%
		}
		}
		%>
	</table>
	</form>
	<!-- 削除確認ダイアログ -->
	<script>
	function confirmDelete() {
		const checkedCount = document.querySelectorAll('.row-checkbox:checked').length;
		if (checkedCount === 0) {
			alert('削除する項目を選択してください。');
			return false;
		}
		return confirm(checkedCount + ' 件のデータを削除しますか？');
	}
	</script>
</body>
</html>