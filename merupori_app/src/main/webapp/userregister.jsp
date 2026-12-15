<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="ja" data-theme="dark">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Merpori｜新規登録</title>
<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/style.css">
<script src="${pageContext.request.contextPath}/js/theme.js" defer></script>
</head>
<body>
	<div class="background-layer bg-dark"></div>
	<div class="background-layer bg-light"></div>
	<main class="auth-layout">
		<!-- ログイン画面と共通のビジュアル -->

		<section class="form-panel">
			<div class="panel-top">
				<span class="eyebrow">SECRET MARKET IN THE WOODS</span>
				<button class="theme-toggle" id="themeToggle" type="button"
					aria-label="ライトモードとダークモードを切り替える" title="テーマ切り替え">
					<span aria-hidden="true">☀</span> <span class="toggle-divider"
						aria-hidden="true">|</span> <span aria-hidden="true">☾</span>
				</button>
			</div>

			<div class="form-content register-content">
				<div class="brand-mark" aria-hidden="true">☾ ✧</div>
				<h1>新たな住人として登録する</h1>
				<p class="english-title">Become a Member</p>

				<div class="ornament" aria-hidden="true">
					<span>✧</span>
				</div>

				<form class="login-form"
    action="${pageContext.request.contextPath}/UserRegisterServlet"
    method="post">

    <label for="userId">ユーザーID</label>
    <input id="userId"
        name="userId"
        type="text"
        placeholder="ユーザーIDを入力"
        autocomplete="username"
        required>

    <label for="password">パスワード</label>
    <input id="password"
        name="password"
        type="password"
        placeholder="パスワードを入力"
        autocomplete="new-password"
        required>
        
        <label for="password">パスワード（確認用）</label>
    <input id="password"
        name="password"
        type="password"
        placeholder="パスワードを入力"
        autocomplete="new-password"
        required>

    <input type="submit" value="登録">

</form>
				<p class="register-link">
                <a href="${pageContext.request.contextPath}/testindex.jsp">
                    マーケットの入口へ戻る <span aria-hidden="true">›</span>
                </a>
            </p>
				<!-- エラーダイアログ -->
				<%
				String errorMsg = (String) request.getAttribute("errorMsg");
				if (errorMsg != null) {
				%>
				<script>
        alert("<%=errorMsg%>
					");
				</script>
				<%
				}
				%>

			</div>

			<p class="panel-footer">WELCOME TO THE SECRET MARKET</p>
		</section>
	</main>
</body>
</html>
