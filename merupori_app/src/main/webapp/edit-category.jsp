<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>カテゴリー編集画面</title>
</head>
<body>
<form action="edit-categoryServlet" method="POST" >
<table border="1">
	<tr>
	<th>カテゴリーID</th>
	<th>カテゴリー名</th>
	</tr>
	<%
		List<Category> category = (List<Category>) request.getAttribute("list");
		User user;
		if (category != null) {
			for (int i = 0; i < category.size(); i++) {
				category = category.get(i);
		%>
		<tr>
			<td><%=Category.getCategoryId()%></td>
			<td><%=Category.getCategoryName()%></td>
		</tr>
		<%
		}
		}
		%>
</table>
<button type="submit">編集</button>
</form>
</body>
</html>