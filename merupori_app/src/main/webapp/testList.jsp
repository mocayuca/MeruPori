
<%@ page contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="merupori.app.model.dto.Goods" %>
<!DOCTYPE html>
<html lang="ja" data-theme="dark">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Merpori | 森のひそかなマーケット</title>

    <link rel="stylesheet" href="css/style.css">
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Kaisei+Opti&display=swap" rel="stylesheet">
</head>

<body>
 <!-- 背景 -->
    <div class="background-layer bg-dark"></div>
    <div class="background-layer bg-light"></div>

    <!-- 共通ヘッダー -->
    <header class="site-header">

        <div class="header-inner">
        <a href="<%=request.getContextPath()%>/menu.jsp"
				class="site-logo"> <img
				src="<%=request.getContextPath()%>/images/logo2.png" alt="Merpori">
			</a>
			<nav class="header-nav">
			<a href="<%= request.getContextPath() %>/menu.jsp">メニュー</a>
				 
			</nav>

            <button
                class="theme-toggle"
                id="themeToggle"
                type="button"
                aria-label="ライトモードとダークモードを切り替える"
                title="テーマ切り替え">

                <span aria-hidden="true">☀</span>

                <span class="toggle-divider" aria-hidden="true">|</span>

                <span aria-hidden="true">☾</span>

            </button>
</header>

<main class="page-container">

    <!-- ページタイトル -->
    <section class="page-heading">
        <p class="eyebrow">YOUR LITTLE SHOP</p>
        <h1>あなたの露店</h1>
        <p class="page-description">
            森の市場に並べた、あなたの商品たち。
        </p>
        <div class="ornament">✧</div>
    </section>

  
    <div class="list-toolbar">
        <p class="toolbar-message">
            あなたの露店に並ぶ商品をご紹介します。
        </p>

        <a class="primary-button"
           href="<%= request.getContextPath() %>/ProductRegisterServlet">
            <span>＋</span> 商品を出品する
        </a>
    </div>

    <!-- 商品一覧 -->
    <section class="product-list">

        <%
            List<Goods> goodsList =
                (List<Goods>) request.getAttribute("goodsList");

            String userid = (String) session.getAttribute("userid");

            if (goodsList == null || goodsList.isEmpty()) {
        %>

            <div class="empty-state">
                <div class="empty-icon">✧</div>
                <h2>まだ商品がありません</h2>
                <p>あなたの最初の商品を、森の市場に並べてみませんか？</p>
            </div>

        <%
            } else {
                for (Goods goods : goodsList) {
        %>

            <article class="product-card">

                <div class="product-image">
                    <% if (goods.getImageData() != null) { %>
                        <img
                            src="<%= request.getContextPath() %>/GoodsImageServlet?goodsid=<%= goods.getGoodsid() %>"
                            alt="商品画像">
                    <% } else { %>
                        <div class="no-image">
                            <span>✧</span>
                            <small>NO IMAGE</small>
                        </div>
                    <% } %>

                    <% if (goods.isStatus()) { %>
                        <span class="status-badge available">在庫あり</span>
                    <% } else { %>
                        <span class="status-badge sold">完売</span>
                    <% } %>
                </div>

                <div class="product-info">

                    <p class="product-id">
                        ITEM No. <%= goods.getGoodsid() %>
                    </p>

                    <h2 class="product-name">
                        <%= goods.getGoodsname() %>
                    </h2>

                    <p class="product-price">
                        <%= goods.getPrice() %><span>円</span>
                    </p>

                    <div class="product-description">
                        <p><%= goods.getMemo() %></p>
                    </div>

                    <% if (userid != null
                            && userid.equals(goods.getUserid())
                            && goods.isStatus()) { %>

                        <div class="product-actions">

                            <a class="edit-button"
                               href="<%= request.getContextPath() %>/GoodsUpdaterServlet?goodsid=<%= java.net.URLEncoder.encode(goods.getGoodsid(), "UTF-8") %>">
                                編集する
                            </a>

                            <form
                                action="<%= request.getContextPath() %>/GoodsDeleterServlet"
                                method="post"
                                onsubmit="return confirm('この商品を削除しますか？');">

                                <input type="hidden"
                                       name="goodsid"
                                       value="<%= goods.getGoodsid() %>">

                                <button type="submit" class="delete-button">
                                    削除する
                                </button>
                            </form>

                        </div>

                    <% } %>

                </div>
            </article>

        <%
                }
            }
        %>

    </section>

    <div class="back-link">
        <a href="menu.jsp">← 市場の入口へ戻る</a>
    </div>

</main>

<footer class="site-footer">
    <p>© M E R P O R I</p>
   
</footer>

<script>
    const themeToggle = document.getElementById("themeToggle");

    themeToggle.addEventListener("click", function () {
        const html = document.documentElement;
        const currentTheme = html.getAttribute("data-theme");

        html.setAttribute(
            "data-theme",
            currentTheme === "dark" ? "light" : "dark"
        );
    });
</script>

</body>
</html>
