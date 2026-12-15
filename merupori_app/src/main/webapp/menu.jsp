<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>

<%
  String errorMessage = (String) request.getAttribute("errorMessage");
  if (errorMessage != null && !errorMessage.isEmpty()) {
%>
  <p style="color: red;"><%= errorMessage %></p>
<%
  }
%>

<nav>
	<a href="${pageContext.request.contextPath}/index.jsp">ログイン</a>
	<a href="${pageContext.request.contextPath}/GoodsListServlet">出品一覧</a>
	<a href="${pageContext.request.contextPath}/purchase-history.jsp">購入履歴</a>
	
	<form action="${pageContext.request.contextPath}/SearchServlet" method="get">
	<input
		type="text"
		name="categoryid"
		placeholder="カテゴリーIDを入力"
		value="${param.categoryid != null ? param.categoryid : ''}"
	>
	<button type="submit">検索</button>
</form>
</nav>
</body>
</html>