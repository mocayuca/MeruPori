
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="ja" data-theme="dark">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <title>Merpori｜新規登録</title>

    <!-- Google Fonts：全画面共通フォント -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Kaisei+Opti&display=swap" rel="stylesheet">

    <!-- CSS -->
    <link rel="stylesheet"
        href="${pageContext.request.contextPath}/css/index.css">

    <!-- JavaScript -->
    <script src="${pageContext.request.contextPath}/js/theme.js" defer></script>
</head>


<body>

	<div class="background-layer bg-dark"></div>
	<div class="background-layer bg-light"></div>

	<main class="auth-layout">

		<section class="form-panel">

			<!-- 上部 -->
			<div class="panel-top">

				<span class="eyebrow"> SECRET MARKET IN THE WOODS </span>

				<button class="theme-toggle" id="themeToggle" type="button"
					aria-label="ライトモードとダークモードを切り替える" title="テーマ切り替え">

					<span aria-hidden="true">☀</span> <span class="toggle-divider"
						aria-hidden="true">|</span> <span aria-hidden="true">☾</span>

				</button>

			</div>

			<div class="form-content register-content">

				<!-- ロゴ -->
				<div class="brand-mark" aria-hidden="true">
					<span id="themeIcon">☾</span> ✧
				</div>

				<h1>新たな住人として登録する</h1>

				<p class="english-title">Become a Member</p>

				<div class="ornament" aria-hidden="true">
					<span>✧</span>
				</div>

				<!-- 新規登録フォーム -->
				<form class="login-form"
					action="${pageContext.request.contextPath}/UserRegisterServlet"
					method="post">

					<!-- ユーザーID -->
					<label for="userId">ユーザーID</label> <input id="userId" name="userId"
						type="text" placeholder="ユーザーIDを入力" autocomplete="username"
						required>

					<!-- パスワード -->
					<label for="password">パスワード</label>

					<div class="password-wrapper">

						<input id="password" name="password" type="password"
							placeholder="パスワードを入力" autocomplete="new-password"
							maxlength="50" required>

						<button type="button" class="password-toggle"
							data-password-target="password" aria-label="パスワードを表示"
							title="パスワード表示切り替え">👁</button>

					</div>

					<p class="input-note">※ 8～50字で入力してください</p>

					<!-- パスワード確認 -->
					<label for="passwordConfirm"> パスワード（確認用） </label>

					<div class="password-wrapper">

						<input id="passwordConfirm" name="passwordConfirm" type="password"
							placeholder="もう一度パスワードを入力" autocomplete="new-password"
							 maxlength="50" required>

						<button type="button" class="password-toggle"
							data-password-target="passwordConfirm" aria-label="パスワードを表示"
							title="パスワード表示切り替え">👁</button>

					</div>

					<p class="input-note">※ 確認のため、同じパスワードを入力してください。</p>

					<!-- パスワード不一致エラー -->
					<p id="passwordError" class="password-error"></p>

					<!-- 登録ボタン -->
					<button class="submit-button" type="submit">登録</button>

				</form>

				<!-- ログイン画面へ戻る -->
				<p class="register-link">

					<a href="${pageContext.request.contextPath}/index.jsp">
						マーケットの入口へ戻る <span aria-hidden="true">›</span>
					</a>

				</p>
				<!-- サーバー側のエラーメッセージ -->
				<%
				String errorMsg = (String) request.getAttribute("errorMsg");

				if (errorMsg != null) {
				%>
				<p class="password-error show">
					<%=errorMsg.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'",
		"&#39;")%>
				</p>
				<%
}
%>

			</div>

			<!-- フッター -->
			<p class="panel-footer">WELCOME TO THE SECRET MARKET</p>

		</section>

	</main>

	<!-- パスワード表示・非表示切り替え -->
	<script>
	document.addEventListener("DOMContentLoaded", () => {

	    // パスワード表示・非表示
	    const toggleButtons =
	        document.querySelectorAll(".password-toggle");

	    toggleButtons.forEach((toggle) => {

	        toggle.addEventListener("click", () => {

	            const targetId =
	                toggle.getAttribute("data-password-target");

	            const password =
	                document.getElementById(targetId);

	            if (password.type === "password") {
	                password.type = "text";
	                toggle.textContent = "🙈";
	                toggle.setAttribute("aria-label", "パスワードを隠す");
	            } else {
	                password.type = "password";
	                toggle.textContent = "👁";
	                toggle.setAttribute("aria-label", "パスワードを表示");
	            }

	        });

	    });

	    // パスワード一致確認
	    const form = document.querySelector(".login-form");
	    const password = document.getElementById("password");
	    const passwordConfirm =
	        document.getElementById("passwordConfirm");
	    const passwordError =
	        document.getElementById("passwordError");

	    // 登録ボタンを押したとき
	    form.addEventListener("submit", (event) => {
				// 文字数チェック
				if(password.value.length < 8 || password.value.length > 50){
					event.preventDefault();

					passwordError.textContent =
						"※パスワードは8～50字で入力してください。";

					passwordError.classList.add("show");

			        password.focus();

			        return;
			    }


		    
				// 一致のチェック
	        if (password.value !== passwordConfirm.value) {

	            // フォーム送信を中止
	            event.preventDefault();

	            // エラーメッセージを表示
	            passwordError.textContent =
	                "※ パスワードが一致しません。もう一度入力してください。";

	            passwordError.classList.add("show");

	            passwordConfirm.focus();

	            return;
	        }

	            // 問題なければエラーを非表示
	            passwordError.textContent = "";
	            passwordError.classList.remove("show");


	    });

	    // 確認用パスワードを入力し直したらエラーを消す
	    passwordConfirm.addEventListener("input", () => {

	        passwordError.textContent = "";
	        passwordError.classList.remove("show");

	    });

	});
    </script>

</body>
</html>
