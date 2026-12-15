
<%@ page import="java.util.List" %>
<%@ page import="merupori.app.model.dto.Goods" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html lang="ja" data-theme="dark">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>商品検索結果 | 森のひそかなマーケット</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

<jsp:include page="/menu.jsp" />

<%
    String categoryid = request.getParameter("categoryid");
    List<Goods> list =
        (List<Goods>) request.getAttribute("list");
%>

<main class="page-container search-result-container">

    <div class="page-heading">
        <p class="heading-sub">FOREST MARKET</p>
        <h1>商品検索結果</h1>
        <p>森の市場で見つかった商品をご紹介します。</p>
    </div>

    <div class="search-condition">
        <span class="condition-label">検索カテゴリー</span>
        <span class="condition-value">
            <%= categoryid != null ? categoryid : "指定なし" %>
        </span>
    </div>

    <section class="search-result-section">

        <div class="search-result-heading">
            <h2>商品一覧</h2>
            <span class="result-count">
                <%= list == null ? 0 : list.size() %> 件
            </span>
        </div>

        <% if (list == null || list.isEmpty()) { %>

            <div class="empty-state search-empty-state">
                <div class="empty-icon">🌿</div>
                <h3>商品が見つかりませんでした</h3>
                <p>別のカテゴリーを選択して、もう一度探してみてください。</p>
                <a href="<%= request.getContextPath() %>/menu.jsp"
                   class="back-button">
                    メニューに戻る
                </a>
            </div>

        <% } else { %>

            <div class="search-product-grid">

                <% for (Goods goods : list) { %>

                    <article class="search-product-card">

                        <div class="search-product-image">
                            <img
                                src="<%= request.getContextPath() %>/GoodsImageServlet?goodsid=<%= goods.getGoodsid() %>"
                                alt="<%= goods.getGoodsname() %>"
                                onerror="this.style.display='none'; this.nextElementSibling.style.display='flex';">

                            <div class="product-image-placeholder"
                                 style="display:none;">
                                🌲
                            </div>

                            <% if (!goods.isStatus()) { %>
                                <span class="product-status sold-out">
                                    SOLD OUT
                                </span>
                            <% } else { %>
                                <span class="product-status available">
                                    販売中
                                </span>
                            <% } %>
                        </div>

                        <div class="search-product-info">

                            <p class="search-product-id">
                                No. <%= goods.getGoodsid() %>
                            </p>

                            <h3 class="search-product-name">
                                <%= goods.getGoodsname() %>
                            </h3>

                            <p class="search-product-price">
                                ¥<%= goods.getPrice() %>
                            </p>

                            <p class="search-product-description">
                                <%= goods.getMemo() != null
                                    ? goods.getMemo() : "" %>
                            </p>

                            <div class="search-product-meta">
                                <span>カテゴリー：<%= goods.getCategoryid() %></span>
                                <span>状態：<%= goods.getConditionid() %></span>
                            </div>

                            <div class="search-product-meta">
                                <span>配送方法：<%= goods.getDeliveryid() %></span>
                                <span>出品者：<%= goods.getUserid() %></span>
                            </div>

                            <p class="search-product-date">
                                登録日時：<%= goods.getRegisterdate() %>
                            </p>

                        </div>
                    </article>

                <% } %>

            </div>

        <% } %>

    </section>

</main>

<footer class="site-footer">
    <p>© 森のひそかなマーケット</p>
</footer>

</body>
</html>
