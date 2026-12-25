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
<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/mypage-tarot.css">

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

			<a href="${pageContext.request.contextPath}/MenuServlet"
				class="site-logo"> <img
				src="${pageContext.request.contextPath}/images/logo2.png"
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
				<a href="${pageContext.request.contextPath}/AdminServlet"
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
					<button type="button" id="tarotTrigger" class="mascot-trigger"
						aria-label="めるにゃと今日のタロット占いをする">
						<img src="${pageContext.request.contextPath}/images/マスコット02.png"
							alt="MeruPoriの森の案内人" class="mascot-image">
					</button>


					<div class="mascot-bubble">
						<p id="merunyanMessage" data-username="${userName}">
							<!-- めるにゃふきだし -->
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

					<div class="password-display">
						<span class="mypage-value">••••••••</span>

						<button type="button" id="passwordToggle" class="password-toggle">
							パスワードを変更</button>
					</div>

					<!-- 変更結果メッセージ -->
					<p class="password-message">${passwordChangeMessage}</p>

					<!-- パスワード変更フォーム -->
					<div id="passwordFormArea" class="password-form-area" hidden>


						<form
							action="${pageContext.request.contextPath}/PasswordChangeServlet"
							method="post" class="password-form">


							<label for="currentPassword">現在のパスワード</label>
							<div class="password-input-wrap">
								<input type="password" id="currentPassword"
									name="currentPassword" autocomplete="current-password" required>
								<button type="button" class="password-toggle"
									data-password-target="currentPassword" 
									aria-label="パスワードを表示">👁</button>
							</div>

							<label for="newPassword">新しいパスワード</label>
							<div class="password-input-wrap">
								<input type="password" id="newPassword" name="newPassword"
									autocomplete="new-password" required>
								<button type="button" class="password-toggle"
									data-password-target="newPassword" aria-label="パスワードを表示">👁</button>
							</div>

							<label for="confirmPassword">新しいパスワード（確認）</label>
							<div class="password-input-wrap">
								<input type="password" id="confirmPassword"
									name="confirmPassword" autocomplete="new-password" required>
								<button type="button" class="password-toggle"
									data-password-target="confirmPassword" aria-label="パスワードを表示">👁</button>
							</div>

							<div class="password-form-buttons">
								<button type="submit" class="password-submit">変更する</button>

								<button type="button" id="passwordCancel"
									class="password-cancel">キャンセル</button>
							</div>

						</form>
					</div>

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
				class="mypage-menu-card"> <span class="mypage-menu-icon">
					<i class="fa-solid fa-clock-rotate-left"></i>
			</span> <span class="mypage-menu-title">購入履歴</span> <span
				class="mypage-menu-description"> これまでに購入した商品を確認できます </span> <span
				class="mypage-menu-arrow">→</span>
			</a> <a
				href="${pageContext.request.contextPath}/GoodsListServlet?mode=mine"
				class="mypage-menu-card"> <span class="mypage-menu-icon">
					<i class="fa-solid fa-store"></i>
			</span> <span class="mypage-menu-title">出品一覧</span> <span
				class="mypage-menu-description"> 自分が出品した商品を確認できます </span> <span
				class="mypage-menu-arrow">→</span>
			</a>

		</div>

		<!-- フッター -->
		<footer class="site-footer">
			<p class="footer-decoration">✧ ───────── ❧ ───────── ✧</p>
			<small>© M E R P O R I</small>
		</footer>

	</div>

	<!-- ログアウト確認モーダル -->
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
				<a href="${pageContext.request.contextPath}/LogoutServlet">ログアウト</a>
			</div>
		</div>
	</div>

	<!-- めるにゃのタロット占いモーダル -->
	<div class="tarot-modal" id="tarotModal" aria-hidden="true">
		<div class="tarot-modal-content" role="dialog" aria-modal="true"
			aria-labelledby="tarotTitle">
			<button type="button" class="tarot-close" id="closeTarotModal"
				aria-label="閉じる">×</button>

			<p class="tarot-subtitle">✧ めるにゃの秘密のタロット ✧</p>
			<h2 id="tarotTitle">今日の運勢を1枚選んでね</h2>

			<div class="tarot-cards" id="tarotCards">
				<button type="button" class="tarot-card" data-index="0">
					<span class="tarot-card-back">☽</span>
				</button>
				<button type="button" class="tarot-card" data-index="1">
					<span class="tarot-card-back">✧</span>
				</button>
				<button type="button" class="tarot-card" data-index="2">
					<span class="tarot-card-back">♡</span>
				</button>
			</div>

			<div class="tarot-result" id="tarotResult" hidden>
				<p class="tarot-result-name" id="tarotCardName"></p>
				<p class="tarot-result-rank" id="tarotRank"></p>
				<p class="tarot-result-message" id="tarotMessage"></p>
				<p class="tarot-result-item" id="tarotLuckyItem"></p>
			</div>

			<div class="tarot-actions">
				<button type="button" class="tarot-retry" id="retryTarotBtn" hidden>
					もう一度引く</button>
			</div>
		</div>
	</div>

	<!-- 共通JS -->
	<script src="${pageContext.request.contextPath}/js/theme.js"></script>
	<script src="${pageContext.request.contextPath}/js/bgm.js"></script>
	<script src="${pageContext.request.contextPath}/js/mypage-tarot.js"></script>
</body>
</html>