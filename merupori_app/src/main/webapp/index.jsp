<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ja" data-theme="dark">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Merpori｜ログイン</title>
 
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/index.css">
    <script src="${pageContext.request.contextPath}/js/theme.js" defer></script>
</head>
<body>
<div class="background-layer bg-dark"></div>
<div class="background-layer bg-light"></div>
<main class="auth-layout">
   
    <!-- ログインフォーム -->
    <section class="form-panel">
        <div class="panel-top">
            <span class="eyebrow">SECRET MARKET IN THE WOODS</span>
            <button class="theme-toggle" id="themeToggle" type="button"
                    aria-label="ライトモードとダークモードを切り替える"
                    title="テーマ切り替え">
                <span aria-hidden="true">☀</span>
                <span class="toggle-divider" aria-hidden="true">|</span>
                <span aria-hidden="true">☾</span>
            </button>
        </div>

        <div class="form-content">
            <div class="brand-mark" aria-hidden="true"><span id = "themeIcon">☾</span> ✧</div>
            <h1 class="logo">
    <img src="<%= request.getContextPath() %>/images/logo2.png"
         alt="Merpori">
</h1>
            <p class="english-title">森の密かなマーケット</p>

            <div class="ornament" aria-hidden="true"><span>✧</span></div>

            <p class="intro">
                あなたは、どうやってこの森を見つけましたか？<br>
                ここは、招かれた者だけが訪れる秘密の市場。
            </p>

            <form class="login-form"
                  action="${pageContext.request.contextPath}/LoginServlet"
                  method="post">
                <label for="userId">username</label>
                <input type="text" name="loginname"
                       placeholder="ユーザー名を入力"
                       autocomplete="username" required>

                <label for="password">password</label>
                <input iinput type="pass" name="password"
                       placeholder="パスワードを入力"
                       autocomplete="current-password" required>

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
</body>
</html>
