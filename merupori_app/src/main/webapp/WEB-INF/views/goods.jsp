
<%@ page import="java.util.List"%>
<%@ page import="merupori.app.model.dto.Goods"%>
<%@ page import="java.time.format.DateTimeFormatter"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="ja" data-theme="dark">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Merpori | 商品検索結果</title>

    <!-- Google Fonts：Kaisei Opti -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Kaisei+Opti&display=swap" rel="stylesheet">

    <!-- 共通CSS -->
    <link rel="stylesheet"
        href="${pageContext.request.contextPath}/css/style.css">
</head>
<body class="search-result-page">

	<!-- 背景 -->
	<div class="background-layer bg-dark"></div>
	<div class="background-layer bg-light"></div>

	<!-- 共通ヘッダー -->
	<header class="site-header">

		<div class="header-inner">
			<a href="<%=request.getContextPath()%>/MenuServlet" class="site-logo">
				<img src="<%=request.getContextPath()%>/images/logo2.png"
				alt="Merpori">
			</a>
			<nav class="header-nav">
				<a href="<%=request.getContextPath()%>/MenuServlet">メニュー</a>

			</nav>
			<button class="theme-toggle" id="themeToggle" type="button"
				aria-label="ライトモードとダークモードを切り替える" title="テーマ切り替え">

				<span aria-hidden="true">☀</span> <span class="toggle-divider"
					aria-hidden="true">|</span> <span aria-hidden="true">☾</span>

			</button>
	</header>

	</div>

	<%
	String categoryid = (String) request.getAttribute("categoryid");
	String keyword = (String) request.getAttribute("keyword");

	List<Goods> list = (List<Goods>) request.getAttribute("list");
	%>

	<main class="page-container search-result-container">

		<div class="page-heading">
			
			<h1>検索結果</h1>
			<p>森の市場で見つかった商品をご紹介します。</p>
		</div>

		<div class="search-condition">

			<span class="condition-label">検索条件</span> <span
				class="condition-value"> カテゴリ： <%
 if (list != null && !list.isEmpty()
 		&& categoryid != null && !categoryid.isEmpty()) {
 %> <%=list.get(0).getCategoryName()%> <%
 } else {
 %> 指定なし <%
 }
 %>
			</span> <span class="condition-value"> キーワード： <%=(keyword != null && !keyword.isEmpty())
		? keyword
		: "指定なし"%>
			</span>

		</div>
		<section class="search-result-section">

			<div class="search-result-heading">
				<h2>商品一覧</h2>
				<span class="result-count"> <%=list == null ? 0 : list.size()%>
					件
				</span>
			</div>

			<%
			if (list == null || list.isEmpty()) {
			%>

			<div class="empty-state search-empty-state">
				<div class="empty-icon">🌿</div>
				<h3>商品が見つかりませんでした</h3>
				<p>別のカテゴリーを選択して、もう一度探してみてください。</p>
				<a href="<%=request.getContextPath()%>/MenuServlet" class="back-button">
					メニューに戻る </a>
			</div>

			<%
			} else {
			%>

			<div class="search-product-grid">

				<%
				for (Goods goods : list) {
				%>

				<article class="search-product-card">

    <a href="<%=request.getContextPath()%>/GoodsDetailServlet?goodsid=<%=goods.getGoodsid()%>"
       class="search-product-card-link">

        <div class="search-product-image">
            <img
                src="<%=request.getContextPath()%>/GoodsImageServlet?goodsid=<%=goods.getGoodsid()%>"
                alt="<%=goods.getGoodsname()%>"
                onerror="this.style.display='none'; this.nextElementSibling.style.display='flex';">

            <div class="product-image-placeholder" style="display: none;">
                🌲
            </div>

            <%
            if (!goods.isStatus()) {
            %>
                <span class="product-status sold-out">SOLD OUT</span>
            <%
            } else {
            %>
                <span class="product-status available">ON SALE</span>
            <%
            }
            %>
        </div>

        <div class="search-product-info">

            <p class="search-product-id">
                No. <%=goods.getGoodsid()%>
            </p>

            <h3 class="search-product-name">
                <%=goods.getGoodsname()%>
            </h3>

            <p class="search-product-price">
                ¥<%=goods.getPrice()%>
            </p>

            <p class="search-product-description">
                <%=goods.getMemo() != null ? goods.getMemo() : ""%>
            </p>

            <div class="search-product-meta">
                <span>カテゴリー：<%=goods.getCategoryName()%></span>
                <span>状態：<%=goods.getConditionName()%></span>
            </div>

            <div class="search-product-meta">
                <span>配送方法：<%=goods.getDeliveryName()%></span>
                <span>出品者：<%=goods.getUserName()%></span>
            </div>

            <p class="search-product-date">
                <%
                DateTimeFormatter formatter =
                    DateTimeFormatter.ofPattern("yyyy年MM月dd日 HH:mm");

                String registerDate = goods.getRegisterdate() != null
                    ? goods.getRegisterdate().format(formatter)
                    : "";
                %>

                <span>登録日時：<%=registerDate%></span>
            </p>

        </div>

    </a>

</article>
				<%
				}
				%>

			</div>

			<%
			}
			%>

		</section>
		<div class="search-menu-return">
			<a href="<%=request.getContextPath()%>/MenuServlet"
				class="search-menu-return-link">
				 <small> ← メニューへ戻る</small>
			</a>
		</div>
	</main>

	<footer class="site-footer">
		<p>© M E R P O R I</p>
	</footer>
 <!-- JavaScript -->
<script src="${pageContext.request.contextPath}/js/theme.js" defer></script>
</body>
</html>
