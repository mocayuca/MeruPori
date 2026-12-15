
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="ja" data-theme="dark">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>商品購入 | 森のひそかなマーケット</title>
    <link rel="stylesheet" href="css/style.css">
</head>

<body>

<%
    String errorMessage = (String) request.getAttribute("errorMessage");
%>

<!-- 共通ヘッダー -->
<header class="site-header">
    <div class="header-inner">
        <a href="<%= request.getContextPath() %>/menu.jsp" class="site-logo">
            森のひそかなマーケット
        </a>

        <nav class="header-nav">
            <a href="<%= request.getContextPath() %>/menu.jsp">メニュー</a>
            <a href="<%= request.getContextPath() %>/goodsList.jsp">マイページ</a>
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
        <h1>商品購入</h1>
        <p class="heading-sub">森の市場で見つけた品物を購入しましょう。</p>
    </div>

    <section class="purchase-panel">

        <div class="panel-heading">
            <h2>ご購入内容</h2>
            <p>配達方法とお支払い方法を選択してください。</p>
        </div>

        <% if (errorMessage != null) { %>
            <div class="error-message">
                <%= errorMessage %>
            </div>
        <% } %>

        <form action="<%= request.getContextPath() %>/PurchaseServlet"
              method="post"
              class="purchase-form">

            <input type="hidden" name="goodsId"
                value="<%= request.getAttribute("goodsId") != null
                    ? request.getAttribute("goodsId") : "" %>">

            <div class="form-section">
                <label for="deliveryName">配達方法</label>
                <p class="form-description">
                    商品のお受け取り方法を選択してください。
                </p>

                <select id="deliveryName" name="deliveryName" required>
                    <option value="">選択してください</option>
                    <option value="対面">対面</option>
                    <option value="置き配">置き配</option>
                    <option value="コンビニ">コンビニ</option>
                </select>
            </div>

            <div class="form-divider"></div>

            <div class="form-section">
                <label for="payName">支払方法</label>
                <p class="form-description">
                    ご希望のお支払い方法を選択してください。
                </p>

                <select id="payName" name="payName" required>
                    <option value="">選択してください</option>
                    <option value="現金">現金</option>
                    <option value="クレジットカード">クレジットカード</option>
                    <option value="コンビニ払い">コンビニ払い</option>
                </select>
            </div>

            <div class="purchase-note">
                ※ 注文内容を確認してから購入を確定してください。
            </div>

            <div class="form-actions">
                <a href="<%= request.getContextPath() %>/menu.jsp"
                   class="back-button">
                    戻る
                </a>

                <button type="submit" class="purchase-button">
                    購入する
                </button>
            </div>

        </form>
    </section>

</main>

<footer class="site-footer">
    <p>© 森のひそかなマーケット</p>
</footer>

<script>
    const themeToggle = document.getElementById("themeToggle");

    const savedTheme = localStorage.getItem("theme") || "dark";
    document.documentElement.setAttribute("data-theme", savedTheme);

    themeToggle.addEventListener("click", () => {
        const currentTheme =
            document.documentElement.getAttribute("data-theme");

        const newTheme = currentTheme === "dark" ? "light" : "dark";

        document.documentElement.setAttribute("data-theme", newTheme);
        localStorage.setItem("theme", newTheme);
    });
</script>

</body>
</html>
