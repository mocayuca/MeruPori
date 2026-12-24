<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.Collection" %>
<%@ page import="java.util.Collections" %>
<%@ page import="merupori.app.model.dto.Goods" %>
<%
	@SuppressWarnings("unchecked")
	Collection<Goods> cartItems = (Collection<Goods>) request.getAttribute("cartItems");
	if (cartItems == null) {
		cartItems = Collections.emptyList();
	}

	long totalPrice = 0L;
	for (Goods item : cartItems) {
		if (item != null) {
			totalPrice += item.getPrice();
		}
	}
%>
<!DOCTYPE html>
<html lang="ja">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Merpori | 商品詳細</title>

    <!-- Google Fonts：Kaisei Opti -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Kaisei+Opti&display=swap" rel="stylesheet">

    <!-- 共通CSS -->
    <link rel="stylesheet"
        href="${pageContext.request.contextPath}/css/style.css">

</head>

<body>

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


<body>
	<main class="cart-container">
		<h1>買い物かご</h1>

		<% if (cartItems.isEmpty()) { %>
		
		<div class="empty-state">
		<div class="empty-icon">🛒</div>
			<p>買い物かごに商品はありません</p>
			<p>
            気になる商品を見つけたら、<br>
            カートに入れてみてね。
        </p>
    </div>
		<% } else { %>
			<% for (Goods item : cartItems) {
					if (item == null) {
						continue;
					}
			%>
				<div class="detail-card">

					<div class="detail-image">
						<img
							src="<%= request.getContextPath() %>/GoodsImageServlet?goodsid=<%= item.getGoodsid() %>"
							alt="<%= item.getGoodsname() %>"
							onerror="this.style.display='none'; this.nextElementSibling.style.display='flex';">
						<div class="no-image" style="display: none;">NO IMAGE</div>
					</div>

					<div class="detail-info">
						<h2><%= item.getGoodsname() %></h2>

						<p class="price">
							¥<%= String.format("%,d", item.getPrice()) %>
						</p>

						<hr>

						<h3>商品説明</h3>
						<p class="memo">
							<%= item.getMemo() == null ? "商品説明はありません" : item.getMemo() %>
						</p>

						<hr>

						<h3>商品情報</h3>
						<dl>
							<dt>カテゴリー</dt>
							<dd><%= item.getCategoryName() %></dd>

							<dt>商品の状態</dt>
							<dd><%= item.getConditionName() %></dd>

							<dt>配送方法</dt>
							<dd><%= item.getDeliveryName() %></dd>

							<dt>出品者</dt>
							<dd><%= item.getUserName() %></dd>

							<dt>出品日時</dt>
							<dd>
								<%= item.getRegisterdate() != null
									? item.getRegisterdate().format(java.time.format.DateTimeFormatter.ofPattern("yyyy年MM月dd日 HH:mm"))
									: "未登録" %>
							</dd>
						</dl>

						<div class="purchase-actions">
							<!-- 個別に購入する -->
							<form action="<%= request.getContextPath() %>/PurchaseServlet" method="get">
								<input type="hidden" name="goodsId" value="<%= item.getGoodsid() %>">
								<button type="submit" class="purchase-button">購入する</button>
							</form>

							<!-- 個別に削除する -->
							<form action="${pageContext.request.contextPath}/CartServlet" method="post">
								<input type="hidden" name="action" value="remove">
								<input type="hidden" name="goodsId" value="<%= item.getGoodsid() %>">
								<button type="submit">削除する</button>
							</form>
						</div>
					</div>
				</div>
			<% } %>

			<p class="cart-total">合計 : ¥<%= String.format("%,d", totalPrice) %></p>

			<div class="cart-actions">
				<form action="${pageContext.request.contextPath}/CartServlet" method="post">
					<input type="hidden" name="action" value="clear">
					<button type="submit">カートを空にする</button>
				</form>
			</div>
		<% } %>

		<!-- メニューページへ戻る -->
		<div class="back-link">
			<a href="${pageContext.request.contextPath}/MenuServlet">
				← メニューへ戻る
			</a>
		</div>
	</main>
	
<%
	String cartError = (String) session.getAttribute("cartError");
	if (cartError != null) {
		session.removeAttribute("cartError");
		String jsMsg = cartError.replace("\\", "\\\\")
				.replace("'", "\\'")
				.replace("\r", "")
				.replace("\n", "\\n");
%>
<script>
	alert('<%= jsMsg %>');
</script>
<%
	}
%>

 <!-- JavaScript -->
<script src="${pageContext.request.contextPath}/js/theme.js" defer></script>
</body>
</html>