<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>ログイン画面</title>
</head>
<body>
<h1>ログイン</h1>

<form action="LoginServlet" method="post">
	NAME : <input type="text" name="loginname"><br>
	PASS：<input type="pass" name="password"><br>
	<input type="submit" value="ログイン">
</form>
<a href="user-register.jsp">新規登録はこちら</a><br>
<!-- エラーダイアログ -->
<%
    String errorMsg = (String) request.getAttribute("errorMsg");
    if (errorMsg != null) {
%>
    <script>
        alert("<%= errorMsg %>");
    </script>
<%
    }
%>
</body>
</html>