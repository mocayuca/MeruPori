<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="merupori.app.model.dto.Category" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>カテゴリー編集画面</title>
</head>
<body>
<form action="EditCategoryServlet" method="POST" >
<table border="1">
	<tr>
	<th>カテゴリーID</th>
	<th>カテゴリー名</th>
	</tr>
		<%
		List<Category> categoryList = (List<Category>) request.getAttribute("list");
		if (categoryList != null) {
			for (int i = 0; i < categoryList.size(); i++) {
				Category c = categoryList.get(i);
	%>
		<tr>
			<%-- 1行ごとにフォームを作る（送信先は実際のサーブレット名に合わせてください） --%>
			
				<td>
					<%= c.getCategoryId() %>
					<%-- 更新対象を特定するためにIDを隠し項目で送る --%>
					<input type="hidden" name="categoryId" value="<%= c.getCategoryId() %>">
				</td>
				<td>
					<%-- 現在のカテゴリー名を初期値に入れたテキストボックス --%>
					<input type="text" name="categoryName" value="<%= c.getCategoryName() %>" required>
				</td>
				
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