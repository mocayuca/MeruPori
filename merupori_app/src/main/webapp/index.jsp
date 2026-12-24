<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="ja" data-theme="dark">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">

<title>Merpori｜ログイン</title>

<!-- Google Fonts：全画面共通フォント -->
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link
	href="https://fonts.googleapis.com/css2?family=Kaisei+Opti&display=swap"
	rel="stylesheet">

<!-- CSS -->
<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/index.css">

<!-- JavaScript -->
<script src="${pageContext.request.contextPath}/js/theme.js" defer></script>
</head>

<body>
	<audio id="loginBgm" loop>
		<source
			src="${pageContext.request.contextPath}/audio/HorrorMusicBox.mp3"
			type="audio/mpeg">
	</audio>
	<div class="background-layer bg-dark"></div>
	<div class="background-layer bg-light"></div>
	<main class="auth-layout">

		<!-- ログインフォーム -->
		<section class="form-panel">
			
<div class="panel-top">

    <span class="eyebrow">
        SECRET MARKET IN THE WOODS
    </span>

    <div class="header-controls">

        <button type="button" id="bgmToggle"
            class="bgm-toggle">
            ♫ OFF
        </button>

        <button class="theme-toggle" id="themeToggle"
            type="button"
            aria-label="ライトモードとダークモードを切り替える"
            title="テーマ切り替え">
            <span aria-hidden="true">☀</span>
            <span class="toggle-divider" aria-hidden="true">|</span>
            <span aria-hidden="true">☾</span>
        </button>

    </div>

</div>


			<div class="form-content">
				<h1 class="logo">
					<img src="<%=request.getContextPath()%>/images/logo2.png"
						alt="Merpori">
				</h1>
				<p class="english-title">森の密かなマーケット</p>

				<div class="ornament" aria-hidden="true">
					<span>✧</span>
				</div>

				<p class="intro">
					あなたは、どうやってこの森を見つけましたか？<br> ここは、招かれた者だけが訪れる秘密の市場。
				</p>

				<form class="login-form"
					action="${pageContext.request.contextPath}/LoginServlet"
					method="post">

					<label for="userId">Username</label> <input type="text" id="userId"
						name="loginname" placeholder="ユーザー名を入力" autocomplete="username">

					<label for="password">Password</label>

					<div class="password-wrapper">
						<input id="password" name="password" type="password"
							placeholder="パスワードを入力" autocomplete="current-password"
							maxlength="50">

						<button type="button" class="password-toggle"
							data-password-target="password" aria-label="パスワードを表示"
							title="パスワード表示切り替え">👁</button>
					</div>


					<!-- エラーメッセージ -->
					<%
					String errorMsg = (String) session.getAttribute("errorMsg");

					if (errorMsg != null && !errorMsg.isEmpty()) {
						session.removeAttribute("errorMsg");
					%>
					<p class="password-error" role="alert">
						<%=errorMsg.replace("&", "&amp;")
		.replace("<", "&lt;")
		.replace(">", "&gt;")
		.replace("\"", "&quot;")
		.replace("'", "&#39;")%>
					</p>
					<%
					}
					%>

					<button class="submit-button" type="submit">
						森へ足を踏み入れる <span aria-hidden="true">›</span>
					</button>

				</form>


				<p class="register-link">
					<a href="${pageContext.request.contextPath}/user-register.jsp">
						新たな住人として登録する <span aria-hidden="true">›</span>
					</a>
				</p>
			</div>

			<p class="panel-footer">WELCOME TO THE SECRET MARKET</p>
		</section>
	</main>
<script src="${pageContext.request.contextPath}/js/bgm.js"></script>

</body>
</html>
