<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>アカウント作成画面</title>
</head>
<body>
<h1>新規アカウント登録</h1>
	<form action="UserRegisterServlet" method="post">
		<p>NAME</p>
		<input type="text" name="loginname">
		<p>PASS</p>
		<input type="text" name="password">
		<p>PASS(確認用)</p>
		<input type="text" name="passwordcheck">
		<br>
	<input type="submit" value="登録">
	</form>
<a href="index.jsp">ログインへ</a><br>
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