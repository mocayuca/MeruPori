
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
	
<%@ page import="java.util.List" %>
<%@ page import="merupori.app.model.dto.Category" %>
<%@ page import="merupori.app.model.dto.Goods" %>

<!DOCTYPE html>
<html lang="ja" data-theme="dark">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Merpori</title>

<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link
	href="https://fonts.googleapis.com/css2?family=Kaisei+Opti&display=swap"
	rel="stylesheet">

<link rel="stylesheet" href="css/style.css">
</head>

<body>

	<!-- 背景 -->
	<div class="background-layer bg-dark"></div>
	<div class="background-layer bg-light"></div>

	<div class="site-wrapper">

		<!-- ヘッダー -->
		<header class="site-header">

			<a href="<%=request.getContextPath()%>/MenuServlet"
				class="site-logo"> <span class="logo-mark">✧</span> <span
				class="logo-text"> <strong>Merpori</strong> <small>SECRET
						MARKET</small>
			</span>
			</a>

			<nav class="header-nav">
				<a href="#">♡ お気に入り</a> <a href="#">♧ 買い物かご</a> <a href="#">♙
					マイページ</a>
			</nav>


			<button class="theme-toggle" id="themeToggle" type="button"
				aria-label="ライトモードとダークモードを切り替える" title="テーマ切り替え">
				<span aria-hidden="true">☀</span> <span class="toggle-divider"
					aria-hidden="true">|</span> <span aria-hidden="true">☾</span>
			</button>


		</header>


		<main>

			<!-- 検索エリア -->

			<%@ page import="java.util.List"%>
			<%@ page import="merupori.app.model.dto.Category"%>
			<section class="search-section">

				<form action="<%=request.getContextPath()%>/SearchServlet"
					class="search-form" method="get">

					<select name="categoryid" required>

						<option value="">カテゴリを選択     </option>

						<%
						List<Category> categories = 
						(List<Category>) request.getAttribute("categories");

						if (categories != null) {
							for (Category category : categories) {
						%>

						<option value="<%= category.getCategoryId() %>">
							<%= category.getCategoryName()%>
						</option>

						<%
						}
						}
						%>

					</select>

					<button type="submit">⌕</button>

				</form>

			</section>



			<!-- メインビジュアル -->
			<section class="hero-section">

				<p class="eyebrow">WELCOME TO THE SECRET MARKET</p>

				<h1>森の奥の、ひそかな市場。</h1>

				<p class="hero-description">
					ここには、誰かの大切なものが集まっています。<br> あなただけのお気に入りを見つけてみませんか？
				</p>
				<div class="hero-decoration">✧ ❧ ✧</div>

			</section>


			<!-- メニューカード -->
			<section class="menu-section">

				<div class="section-heading">
					<p class="eyebrow">MARKET GUIDE</p>
					<h2>市場のご案内</h2>
					<p>行きたい場所を選んでください。</p>
				</div>


				<div class="menu-grid">
					<a href="<%=request.getContextPath()%>/SearchServlet"
						class="menu-card"> <span class="card-icon">⌕</span>

						<h3>商品を探す</h3>

						<p>森に集まった品物を探してみましょう。</p> <span class="card-arrow">→</span>

					</a> <a href="<%=request.getContextPath()%>/ProductRegisterServlet"
						class="menu-card"> <span class="card-icon">⚘</span>
						<h3>あなたの露店</h3>
						<p>自分の商品を出品・管理しましょう。</p> <span class="card-arrow">→</span>
					</a> <a href="testpurchase-history.jsp" class="menu-card"> <span
						class="card-icon">◇</span>
						<h3>購入履歴</h3>
						<p>これまでのお買い物を確認できます。</p> <span class="card-arrow">→</span>
					</a>
				</div>

			</section>


			
<!-- おすすめ商品 -->
<section class="recommend-section">

    <div class="section-heading">
        <p class="eyebrow">TODAY'S FINDS</p>
        <h2>森で見つけたもの</h2>
        <p>今日のおすすめ商品</p>
    </div>

    <div class="product-grid">

        <%
        List<Goods> recommendList =
            (List<Goods>) request.getAttribute("recommendList");

        if (recommendList != null && !recommendList.isEmpty()) {
            for (Goods goods : recommendList) {
        %>

        <a href="#" class="product-card">

            <div class="product-visual">
                <span>✧</span>
            </div>

            <div class="product-info">

                <span class="product-category">
                    <%= goods.getCategoryName() %>
                </span>

                <h3>
                    <%= goods.getGoodsname() %>
                </h3>

                <p class="product-price">
                    ¥ <%= goods.getPrice() %>
                </p>

            </div>

        </a>

        <%
            }
        } else {
        %>

        <p>現在、おすすめできる商品はありません。</p>

        <%
        }
        %>

    </div>
</section>


		<!--  		<div class="more-link">
					<a href="#">もっと商品を見る →</a>
				</div> 
				
		-->

			</section>

		</main>


		<!-- フッター -->
		<footer class="site-footer">
			<p class="footer-decoration">✧ ───────── ❧ ───────── ✧</p>


			<small>© M E R P O R I</small>
		</footer>

	</div>


	<!-- テーマ切り替え -->
	<script>
        const themeToggle = document.getElementById("themeToggle");

        themeToggle.addEventListener("click", () => {

            const html = document.documentElement;

            const currentTheme = html.getAttribute("data-theme");

            const nextTheme =
                currentTheme === "dark" ? "light" : "dark";

            html.setAttribute("data-theme", nextTheme);

        });
    </script>

</body>
</html>
