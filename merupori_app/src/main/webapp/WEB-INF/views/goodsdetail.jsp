
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@ page import="merupori.app.model.dto.Goods"%>

<%
Goods goods = (Goods) request.getAttribute("goods");

if (goods == null) {
	response.sendError(404);
	return;
}

String loginUserId = (String) session.getAttribute("userid");

//自分が出品した商品か判定
boolean isMyGoods = loginUserId != null
     && loginUserId.equals(goods.getUserid());

//エラー判定
String purchaseError = request.getParameter("purchaseError");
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


	<main class="detail-container">

		<a href="javascript:history.back()" class="back-link"> ← 戻る </a>

		<div class="detail-card">

			<div class="detail-image">

				<img
					src="<%=request.getContextPath()%>/GoodsImageServlet?goodsid=<%=goods.getGoodsid()%>"
					alt="<%=goods.getGoodsname()%>"
					onerror="this.style.display='none'; this.nextElementSibling.style.display='flex';">

				<div class="no-image" style="display: none;">NO IMAGE</div>

			</div>

			<div class="detail-info">

				<h2><%=goods.getGoodsname()%></h2>

				<p class="price">
					¥<%=String.format("%,d", goods.getPrice())%>
				</p>

				<hr>

				<h3>商品説明</h3>
				<p class="memo">
					<%=goods.getMemo() == null
		? "商品説明はありません。"
		: goods.getMemo()%>
				</p>

				<hr>

				<h3>商品情報</h3>

				<dl>
					<dt>カテゴリー</dt>
					<dd><%=goods.getCategoryName()%></dd>

					<dt>商品の状態</dt>
					<dd><%=goods.getConditionName()%></dd>

					<dt>配送方法</dt>
					<dd><%=goods.getDeliveryName()%></dd>

					<dt>出品者</dt>
					<dd><%=goods.getUserName()%></dd>

					<dt>出品日時</dt>
					<dd>
						<%=goods.getRegisterdate() != null
		? goods.getRegisterdate().format(
				java.time.format.DateTimeFormatter.ofPattern(
						"yyyy年MM月dd日 HH:mm"))
		: "未登録"%>
					</dd>


				</dl>

				<div class="purchase-actions">

    <%-- 購入エラーメッセージ --%>
    <% if ("own".equals(purchaseError) || isMyGoods) { %>

        <p class="purchase-error">
            出品した商品は購入できません。
        </p>

    <% } else if ("sold".equals(purchaseError) || !goods.isStatus()) { %>

        <p class="purchase-error">
            この商品はすでに売り切れています。
        </p>

    <% } else { %>

        <!-- カートに入れる -->
        <form action="<%=request.getContextPath()%>/CartServlet"
              method="post">

            <input type="hidden" name="action" value="add">

            <input type="hidden" name="goodsId"
                   value="<%=goods.getGoodsid()%>">

            <button type="submit" class="cart-button">
                カートに入れる
            </button>

        </form>

        <!-- 購入する -->
        <form action="<%=request.getContextPath()%>/PurchaseServlet"
              method="get">

            <input type="hidden" name="goodsId"
                   value="<%=goods.getGoodsid()%>">

            <button type="submit" class="purchase-button">
                購入する
            </button>

        </form>

    <% } %>

</div>

			</div>

		</div>
 <!-- メニューページへ戻る -->
        <div class="back-link">

            <a href="${pageContext.request.contextPath}/MenuServlet">
                ← メニューへ戻る
            </a>

        </div>
	</main>
 <!-- JavaScript -->
<script src="${pageContext.request.contextPath}/js/theme.js" defer></script>
</body>
</html>
