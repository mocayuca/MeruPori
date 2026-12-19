<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="ja" data-theme="dark">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Merpori｜新規登録完了</title>

    <!-- Google Fonts：Kaisei Opti -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Kaisei+Opti&display=swap" rel="stylesheet">

    <!-- 共通CSS（認証画面用） -->
    <link rel="stylesheet"
        href="${pageContext.request.contextPath}/css/index.css">

    <!-- テーマ切り替え -->
    <script src="${pageContext.request.contextPath}/js/theme.js" defer></script>
</head>

<body>

	<div class="background-layer bg-dark"></div>
	<div class="background-layer bg-light"></div>

	<main class="auth-layout complete-layout">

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

  <!-- 登録完了コンテンツ -->
  
<div class="form-content">
				<h1 class="logo">
					<img src="<%=request.getContextPath()%>/images/logo2.png"
						alt="Merpori">
				</h1>
				<p class="english-title">森の密かなマーケット</p>

				<div class="ornament" aria-hidden="true">
					<span>✧</span>
				</div>
                <!-- メッセージ -->
                <h1>住人登録が完了しました</h1>

                <p class="english-title">
                    Welcome to Merpori
                </p>

                <div class="ornament" aria-hidden="true">
                    <span>✧</span>
                </div>

                <p class="complete-message">
                    ようこそ、秘密のマーケットへ。<br>
                    新しい住人としての登録が完了しました。<br>
                    Merporiでのお買い物をお楽しみください🛒
                </p>

                <p class="register-link">

					<a href="${pageContext.request.contextPath}/index.jsp">
						マーケットの入口へ戻る <span aria-hidden="true">›</span>
					</a>

				</p>
            </div>

            <!-- フッター -->
            <p class="panel-footer">
                WELCOME TO THE SECRET MARKET
            </p>

        </section>

    </main>

</body>
</html>