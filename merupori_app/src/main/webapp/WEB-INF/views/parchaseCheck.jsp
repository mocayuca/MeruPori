<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="ja" data-theme="dark">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Merpori | 購入内容確認</title>

    <!-- Google Fonts -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Kaisei+Opti&display=swap"
        rel="stylesheet">

    <!-- 共通CSS -->
    <link rel="stylesheet"
        href="${pageContext.request.contextPath}/css/style.css">
</head>

<body>

<%
    String errorMessage = (String) request.getAttribute("errorMessage");
    String goodsId = (String) request.getAttribute("goodsId");
    String goodsName = (String) request.getAttribute("goodsName");
    String deliveryName = (String) request.getAttribute("deliveryName");
    String payName = (String) request.getAttribute("payName");
    String pickup_point = (String) request.getAttribute("pickup_point");

    if (goodsId == null) goodsId = "";
    if (goodsName == null) goodsName = "";
    if (deliveryName == null) deliveryName = "";
    if (payName == null) payName = "";
    if (pickup_point == null) pickup_point = "";
%>

<!-- 共通ヘッダー -->
<header class="site-header">
    <div class="header-inner">

        <a href="<%= request.getContextPath() %>/MenuServlet"
            class="site-logo">
            <img src="<%= request.getContextPath() %>/images/logo2.png"
                alt="Merpori">
        </a>

        <nav class="header-nav">
            <a href="<%= request.getContextPath() %>/MenuServlet">メニュー</a>
        </nav>

        <button class="theme-toggle" id="themeToggle" type="button"
            aria-label="ライトモードとダークモードを切り替える"
            title="テーマ切り替え">
            <span aria-hidden="true">☀</span>
            <span class="toggle-divider" aria-hidden="true">|</span>
            <span aria-hidden="true">☾</span>
        </button>

    </div>
</header>

<main class="purchase-confirm-container">
    <section class="purchase-confirm-panel">

        <h2 class="page-title">購入内容の確認</h2>

        <p class="page-description">
            以下の内容で購入を確定しますか？
        </p>

        <% if (errorMessage != null && !errorMessage.trim().isEmpty()) { %>
            <p class="error-message">
                <%= errorMessage %>
            </p>
        <% } %>

        <div class="purchase-confirm-table-wrapper">
            <table class="purchase-confirm-table">

                <tr>
                    <th>商品名</th>
                    <td><%= goodsName %></td>
                </tr>

                <tr>
                    <th>配達方法</th>
                    <td><%= deliveryName %></td>
                </tr>

                <tr>
                    <th>支払方法</th>
                    <td><%= payName %></td>
                </tr>

                <tr>
                    <th>受取方法</th>
                    <td><%= pickup_point %></td>
                </tr>

            </table>
        </div>

        <div class="purchase-confirm-actions">

            <% if (errorMessage != null && !errorMessage.trim().isEmpty()) { %>
                <form action="<%= request.getContextPath() %>/MenuServlet"
                    method="get">

                    <button type="submit" class="purchase-back-button">
                        メニューへ戻る
                    </button>
                </form>
            <% } else { %>
                <!-- 入力画面へ戻るフォーム -->
                <form action="<%= request.getContextPath() %>/PurchaseServlet"
                    method="get">

                    <input type="hidden" name="goodsId" value="<%= goodsId %>">

                    <button type="submit" class="purchase-back-button">
                        戻る
                    </button>
                </form>
            <% } %>

            <!-- 購入を確定するフォーム -->
            <form action="<%= request.getContextPath() %>/PurchaseServlet"
                method="post">

                <input type="hidden" name="action" value="complete">
                <input type="hidden" name="goodsId" value="<%= goodsId %>">
                <input type="hidden" name="deliveryName" value="<%= deliveryName %>">
                <input type="hidden" name="payName" value="<%= payName %>">
                <input type="hidden" name="pickup_point" value="<%= pickup_point %>">

                <button type="submit" class="purchase-confirm-button">
                    購入を確定する
                </button>
            </form>

        </div>

    </section>
</main>

<footer class="site-footer">
    <p>© M E R P O R I</p>
</footer>

<script src="${pageContext.request.contextPath}/js/theme.js" defer></script>

</body>
</html>
```