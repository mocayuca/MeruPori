<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Merpori | Mypage</title>

<!-- Google Fonts -->
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link
	href="https://fonts.googleapis.com/css2?family=Kaisei+Opti&display=swap"
	rel="stylesheet">

<!-- 共通CSS -->
<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/style.css">

<!-- Font Awesome -->
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">


</head>


<body>

	<!-- 音楽 -->
	<audio id="loginBgm" loop>
		<source
			src="${pageContext.request.contextPath}/audio/HorrorMusicBox.mp3"
			type="audio/mpeg">
	</audio>
	<!-- 背景 -->
	<div class="background-layer bg-dark"></div>
	<div class="background-layer bg-light"></div>

	<div class="site-wrapper">

		<!-- ヘッダー -->
		<header class="site-header">

			<a href="<%=request.getContextPath()%>/MenuServlet" class="site-logo">
				<img src="<%=request.getContextPath()%>/images/logo2.png"
				alt="Merpori">
			</a>
			<!-- ログイン中のユーザー名 -->
			<span class="login-user"> ♡ ${sessionScope.loginUserName} さん </span>
			<nav class="header-nav">

				<a href="${pageContext.request.contextPath}/CartServlet">♧ 買い物かご</a>  
				<a href="${pageContext.request.contextPath}/LogoutServlet"
					class="logout-link" id="logoutButton"> ☽ログアウト </a>
					
					
				<%-- 管理者のみ表示 --%>
				<%
				Boolean isAdmin = (Boolean) session.getAttribute("isAdmin");

				if (Boolean.TRUE.equals(isAdmin)) {
				%>
				<a href="<%=request.getContextPath()%>/AdminServlet"
					class="admin-link"> <i class="fa-solid fa-gear"></i> 管理者画面
				</a>
				<%
				}
				%>

			</nav>

			<button type="button" id="bgmToggle" class="bgm-toggle">♫
				OFF</button>

			<button class="theme-toggle" id="themeToggle" type="button"
				aria-label="ライトモードとダークモードを切り替える" title="テーマ切り替え">
				<span aria-hidden="true">☀</span> <span class="toggle-divider"
					aria-hidden="true">|</span> <span aria-hidden="true">☾</span>
			</button>


		</header>


    <!-- めるにゃ ＋ ユーザー情報 -->
    <div class="mypage-profile">

        <!-- めるにゃ -->
        <div class="mascot-card">
            <div class="mascot-container">
                <img src="<%=request.getContextPath()%>/images/マスコット02.png"
                    alt="MeruPoriの森の案内人" class="mascot-image">

                <div class="mascot-bubble">
                    <p>
                        ここでは<br>
                        ${sessionScope.loginUserName} さんの情報が<br>
                        確認できるよ<br>
                    </p>
                </div>
            </div>

            <p class="mascot-name">森の案内人 ✧ めるにゃ</p>
        </div>

        <!-- ユーザー情報 -->
        <div class="mypage-user-card">

            <div class="mypage-user-info">
                <p class="mypage-label">ユーザー名</p>
                <p class="mypage-value">${userName}</p>

                <p class="mypage-label">パスワード</p>
                <p class="mypage-value">${userPass}</p>
            </div>

        </div>

    </div>
<div class="menu-divider">
					<span class="divider-line"></span> <span class="divider-decoration">❧</span>
					<span class="divider-line"></span>
				</div>
    <!-- マイメニュー -->
    <div class="mypage-menu">

        <a href="${pageContext.request.contextPath}/BuyServlet"
            class="mypage-menu-card">

            <span class="mypage-menu-icon">
                <i class="fa-solid fa-clock-rotate-left"></i>
            </span>

            <span class="mypage-menu-title">購入履歴</span>

            <span class="mypage-menu-description">
                これまでに購入した商品を確認できます
            </span>

            <span class="mypage-menu-arrow">→</span>
        </a>

        <a href="${pageContext.request.contextPath}/GoodsListServlet?mode=mine"
            class="mypage-menu-card">

            <span class="mypage-menu-icon">
                <i class="fa-solid fa-store"></i>
            </span>

            <span class="mypage-menu-title">出品一覧</span>

            <span class="mypage-menu-description">
                自分が出品した商品を確認できます
            </span>

            <span class="mypage-menu-arrow">→</span>
        </a>

    </div>

				<!-- フッター -->
		<footer class="site-footer">
			<p class="footer-decoration">✧ ───────── ❧ ───────── ✧</p>


			<small>© M E R P O R I</small>
		</footer>

	</div>



	<div class="logout-modal" id="logoutModal">
		<div class="logout-modal-content">

			<div class="logout-modal-icon">
				<i class="fa-solid fa-door-open"></i>
			</div>

			<h2>森を離れますか？</h2>

			<p>
				秘密の市場からログアウトします。<br> またのお越しをお待ちしております。
			</p>

			<div class="logout-modal-buttons">

				<button type="button" id="cancelLogout">キャンセル</button>

				<a href="${pageContext.request.contextPath}/LogoutServlet">
					ログアウト </a>

			</div>
		</div>
	</div>

	<!-- 共通JS -->
	<script src="${pageContext.request.contextPath}/js/theme.js"></script>
	<script src="${pageContext.request.contextPath}/js/bgm.js"></script>
</body>
</html>