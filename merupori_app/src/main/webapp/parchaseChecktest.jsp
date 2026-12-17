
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

    <link rel="stylesheet"
        href="${pageContext.request.contextPath}/css/style.css">
        <script src="${pageContext.request.contextPath}/js/theme.js" defer></script>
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

        </div>

    </header>

    <%
        String categoryid = request.getParameter("categoryid");

        List<Goods> list =
            (List<Goods>) request.getAttribute("list");
    %>

    <!-- 検索結果 -->
    <main class="page-container search-result-container">

        <!-- ページタイトル -->
        <div class="page-heading">

            <p class="heading-sub">-- M E R U P O R I --</p>

            <h1>検索結果</h1>

            <p>森の市場で見つかった商品をご紹介します。</p>

        </div>

        <!-- 検索条件 -->
        <div class="search-condition">

            <span class="condition-label">検索カテゴリー</span>

            <span class="condition-value">
                <%= categoryid != null ? categoryid : "指定なし" %>
            </span>

        </div>

        <!-- 商品一覧 -->
        <section class="search-result-section">

            <div class="search-result-heading">

                <h2>商品一覧</h2>

                <span class="result-count">
                    <%= list == null ? 0 : list.size() %> 件
                </span>

            </div>

            <%
                if (list == null || list.isEmpty()) {
            %>

                <!-- 商品がない場合 -->
                <div class="empty-state search-empty-state">

                    <div class="empty-icon">🌿</div>

                    <h3>商品が見つかりませんでした</h3>

                    <p>
                        別のカテゴリーを選択して、もう一度探してみてください。
                    </p>

                    <a
                        href="<%=request.getContextPath()%>/menu.jsp"
                        class="back-button">

                        メニューに戻る

                    </a>

                </div>

            <%
                } else {
            %>

                <!-- 商品カード一覧 -->
                <div class="search-product-grid">

                    <%
                        for (Goods goods : list) {
                    %>

                        <article class="search-product-card">

                            <!-- 商品画像 -->
                            <div class="search-product-image">

                                <img
                                    src="<%=request.getContextPath()%>/GoodsImageServlet?goodsid=<%=goods.getGoodsid()%>"
                                    alt="<%=goods.getGoodsname()%>"
                                    onerror="this.hidden=true; this.nextElementSibling.hidden=false;">

                                <div class="product-image-placeholder" hidden>
                                    🌲
                                </div>

                                <!-- 販売状況 -->
                                <%
                                    if (!goods.isStatus()) {
                                %>

                                    <span class="product-status sold-out">
                                        SOLD OUT
                                    </span>

                                <%
                                    } else {
                                %>

                                    <span class="product-status available">
                                        販売中
                                    </span>

                                <%
                                    }
                                %>

                            </div>

                            <!-- 商品情報 -->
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
                                    <%=goods.getMemo() != null
                                        ? goods.getMemo()
                                        : ""%>
                                </p>

                                <!-- カテゴリー・商品状態 -->
                                <div class="search-product-meta">

                                    <span>
                                        カテゴリー：<%=goods.getCategoryName()%>
                                    </span>

                                    <span>
                                        状態：<%=goods.getConditionName()%>
                                    </span>

                                </div>

                                <!-- 配送方法・出品者 -->
                                <div class="search-product-meta">

                                    <span>
                                        配送方法：<%=goods.getDeliveryName()%>
                                    </span>

                                    <span>
                                        出品者：<%=goods.getUserName()%>
                                    </span>

                                </div>

                                <!-- 登録日時 -->
                                <p class="search-product-date">

                                    <%
                                        DateTimeFormatter formatter =
                                            DateTimeFormatter.ofPattern(
                                                "yyyy年MM月dd日 HH:mm"
                                            );

                                        String registerDate =
                                            goods.getRegisterdate() != null
                                                ? goods.getRegisterdate()
                                                    .format(formatter)
                                                : "";
                                    %>

                                    <span>
                                        登録日時：<%=registerDate%>
                                    </span>

                                </p>

                            </div>

                        </article>

                    <%
                        }
                    %>

                </div>

            <%
                }
            %>

        </section>

    </main>

    <!-- フッター -->
    <footer class="site-footer">

        <p>© M E R P O R I</p>

    </footer>

</body>
</html>
