
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="java.time.format.DateTimeFormatter" %>
<%@ page import="merupori.app.model.dto.Goods" %>

<%
    List<Goods> buyList =
        (List<Goods>) request.getAttribute("buyList");

    DateTimeFormatter dateFormatter =
        DateTimeFormatter.ofPattern("yyyy/MM/dd HH:mm");
%>

<!DOCTYPE html>
<html lang="ja" data-theme="dark">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Merpori | 購入履歴</title>

    <!-- Google Fonts：Kaisei Opti -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Kaisei+Opti&display=swap" rel="stylesheet">

    <!-- 共通CSS -->
    <link rel="stylesheet"
        href="${pageContext.request.contextPath}/css/style.css">
</head>

<body>

<header class="site-header">
    <div class="header-inner">

        <a href="<%=request.getContextPath()%>/MenuServlet"
           class="site-logo">
            <img src="<%=request.getContextPath()%>/images/logo2.png"
                 alt="Merpori">
        </a>

        <nav class="header-nav">
            <a href="<%=request.getContextPath()%>/MenuServlet">メニュー</a>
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

<main class="page-container">

    <div class="page-heading">
        <h1>購入履歴</h1>
        <p class="heading-sub">
            これまでに森の市場で購入した商品を確認できます。
        </p>
    </div>

    <section class="history-panel">

        <div class="panel-heading">
            <h2>購入履歴一覧</h2>
            <p>過去のお買い物の記録です。</p>
        </div>
<div class="history-summary">
    <span>これまでのお買い物</span>
    <span class="history-count">
        <%= buyList.size() %> 件の記録
    </span>
</div>
        <% if (buyList == null || buyList.isEmpty()) { %>

            <div class="empty-state">
                <div class="empty-icon">🌿</div>
                <h3>購入履歴はありません</h3>
                <p>購入した商品はまだありません。</p>

                <a href="<%=request.getContextPath()%>/menu.jsp"
                   class="purchase-button">
                    商品を探す
                </a>
            </div>

        <% } else { %>

            <div class="history-table-wrapper">

                <table class="history-table">

                    <thead>
                        <tr>
                            <th>商品名</th>
                            <th>購入日</th>
                        </tr>
                    </thead>

                    <tbody>

                        <% for (Goods goods : buyList) { %>

                            <tr>
                                <td class="goods-name">
    <i data-lucide="package"></i>
    <%= goods.getGoodsname() %>
</td>

                                <td>
                                    <%= goods.getBuyDate() != null
                                        ? goods.getBuyDate().format(dateFormatter)
                                        : "－" %>
                                </td>
                            </tr>

                        <% } %>

                    </tbody>

                </table>

            </div>

        <% } %>

    </section>
 <!-- メニューページへ戻る -->
        <div class="back-link">

            <a href="${pageContext.request.contextPath}/MenuServlet">
                ← メニューへ戻る
            </a>

        </div>
</main>

<footer class="site-footer">
    <p>© M E R P O R I</p>
</footer>

<script>
    const themeToggle = document.getElementById("themeToggle");
    const savedTheme = localStorage.getItem("theme") || "dark";

    document.documentElement.setAttribute("data-theme", savedTheme);

    themeToggle.addEventListener("click", () => {
        const currentTheme =
            document.documentElement.getAttribute("data-theme");

        const newTheme =
            currentTheme === "dark" ? "light" : "dark";

        document.documentElement.setAttribute("data-theme", newTheme);
        localStorage.setItem("theme", newTheme);
    });
</script>
<script src="https://unpkg.com/lucide@latest"></script>
<script>
    lucide.createIcons();
</script>
</body>
</html>
