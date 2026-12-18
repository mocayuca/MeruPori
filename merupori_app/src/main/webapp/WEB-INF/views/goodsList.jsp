
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@ page import="java.util.List"%>
<%@ page import="merupori.app.model.dto.Goods"%>

<%
    List<Goods> goodsList =
        (List<Goods>) request.getAttribute("goodsList");

    String userid = (String) session.getAttribute("userid");

    String mode = request.getParameter("mode");

    boolean showAll = mode == null || "all".equals(mode);
    boolean showMine = "mine".equals(mode);
%>

<!DOCTYPE html>
<html lang="ja" data-theme="dark">


<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Merpori | 商品一覧</title>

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

        </div>

    </header>

    <!-- メインコンテンツ -->
    <main class="page-container">

        <!-- ページタイトル -->
        <section class="page-heading">

            <p class="eyebrow">MY MARKET</p>

            <h1>商品一覧</h1>

            <p class="page-description">
                森の市場に出品されている商品を確認できます。
            </p>

            <div class="ornament">✦</div>

        </section>

        <!-- 商品一覧ツールバー -->
        <div class="list-toolbar">

            <!-- 表示切り替え -->
            <div class="display-switch">

                <a
                    href="${pageContext.request.contextPath}/GoodsListServlet?mode=all"
                    class="<%= showAll ? "active" : "" %>">

                    すべての商品

                </a>

                <a
                    href="${pageContext.request.contextPath}/GoodsListServlet?mode=mine"
                    class="<%= showMine ? "active" : "" %>">

                    自分の商品

                </a>

            </div>

            <!-- 操作ボタン -->
            <div class="toolbar-actions">

                <a
                    href="${pageContext.request.contextPath}/ProductRegisterServlet"
                    class="primary-button">

                    <span>＋</span>
                    商品を出品する

                </a>

            </div>

        </div>

        <!-- 商品一覧 -->
        <section class="product-list">

            <%
                if (goodsList == null || goodsList.isEmpty()) {
            %>

                <!-- 商品がない場合 -->
                <div class="empty-state">

                    <div class="empty-icon">🌿</div>

                    <h2>商品がありません</h2>

                    <p>
                        現在、登録されている商品はありません。
                    </p>

                    <a
                        href="${pageContext.request.contextPath}/ProductRegisterServlet"
                        class="primary-button">

                        <span>＋</span>
                        商品を出品する

                    </a>

                </div>

            <%
                } else {

                    for (Goods goods : goodsList) {
            %>

              <!-- 商品カード -->
<article class="product-card">

    <a href="<%=request.getContextPath()%>/GoodsDetailServlet?goodsid=<%=goods.getGoodsid()%>"
       class="product-card-link">

        <!-- 商品画像 -->
        <div class="product-image">
            <% if (goods.getImageData() != null) { %>
                <img
                    src="<%=request.getContextPath()%>/GoodsImageServlet?goodsid=<%=goods.getGoodsid()%>"
                    alt="<%=goods.getGoodsname()%>">
            <% } else { %>
                <div class="no-image">
                    <span>🌲</span>
                    <small>NO IMAGE</small>
                </div>
            <% } %>

            <% if (goods.isStatus()) { %>
                <span class="status-badge available">販売中</span>
            <% } else { %>
                <span class="status-badge sold">完売</span>
            <% } %>
        </div>

        <!-- 商品情報 -->
        <div class="product-info">

            <p class="product-id">
                No. <%=goods.getGoodsid()%>
            </p>

            <h2 class="product-name">
                <%=goods.getGoodsname()%>
            </h2>

            <p class="product-price">
                <%=goods.getPrice()%><span>円</span>
            </p>

            <div class="product-description">
                <p>
                    <%=goods.getMemo() != null
                        ? goods.getMemo()
                        : "商品説明はありません。"%>
                </p>
            </div>

            <div class="product-meta">
                <p><span class="label">カテゴリー：</span><%=goods.getCategoryName()%></p>
                <p><span class="label">ユーザーID：</span><%=goods.getUserid()%></p>
                <p><span class="label">商品状態：</span><%=goods.getConditionName()%></p>
                <p><span class="label">配送方法：</span><%=goods.getDeliveryName()%></p>
                <p><span class="label">登録日時：</span><%=goods.getRegisterdate() != null ? goods.getRegisterdate() : ""%></p>
                <p><span class="label">購入日時：</span><%=goods.getBuyDate() != null ? goods.getBuyDate() : "未購入"%></p>
                <p><span class="label">受取場所：</span><%=goods.getPickupPoint() != null ? goods.getPickupPoint() : "未設定"%></p>
            </div>

        </div>
    </a>

    <!-- 編集・削除ボタン -->
    <% if (userid != null
            && userid.equals(goods.getUserid())
            && goods.isStatus()) { %>

        <div class="product-actions">

            <a
                href="<%=request.getContextPath()%>/GoodsUpdaterServlet?goodsid=<%=java.net.URLEncoder.encode(goods.getGoodsid(), "UTF-8")%>"
                class="edit-button">
                編集
            </a>

            <form
                action="<%=request.getContextPath()%>/GoodsDeleterServlet"
                method="post"
                onsubmit="return confirm('この商品を削除しますか？');">

                <input type="hidden" name="goodsid"
                       value="<%=goods.getGoodsid()%>">

                <button type="submit" class="delete-button">
                    削除
                </button>
            </form>

        </div>

    <% } %>

</article>

                    <!-- 商品画像 -->
                    <div class="product-image">

                        <% if (goods.getImageData() != null) { %>

                            <img
                                src="<%=request.getContextPath()%>/GoodsImageServlet?goodsid=<%=goods.getGoodsid()%>"
                                alt="<%=goods.getGoodsname()%>">

                        <% } else { %>

                            <div class="no-image">
                                <span>🌲</span>
                                <small>NO IMAGE</small>
                            </div>

                        <% } %>

                        <!-- 公開状態 -->
                        <% if (goods.isStatus()) { %>

                            <span class="status-badge available">
                                販売中
                            </span>

                        <% } else { %>

                            <span class="status-badge sold">
                                完売
                            </span>

                        <% } %>

                    </div>

                    <!-- 商品情報 -->
                    <div class="product-info">

                        <p class="product-id">
                            No. <%=goods.getGoodsid()%>
                        </p>

                        <h2 class="product-name">
                            <%=goods.getGoodsname()%>
                        </h2>

                        <p class="product-price">
                            <%=goods.getPrice()%><span>円</span>
                        </p>

                        <!-- 商品説明 -->
                        <div class="product-description">

                            <p>
                                <%=goods.getMemo() != null
                                    ? goods.getMemo()
                                    : "商品説明はありません。"%>
                            </p>

                        </div>

                        <!-- 商品詳細 -->
                        <div class="product-meta">

                            <p>
                                <span class="label">カテゴリー：</span>
                                <%=goods.getCategoryName()%>
                            </p>

                            <p>
                                <span class="label">ユーザーID：</span>
                                <%=goods.getUserid()%>
                            </p>

                            <p>
                                <span class="label">商品状態：</span>
                                <%=goods.getConditionName()%>
                            </p>

                            <p>
                                <span class="label">配送方法：</span>
                                <%=goods.getDeliveryName()%>
                            </p>

                            <p>
                                <span class="label">登録日時：</span>
                                <%=goods.getRegisterdate() != null
                                    ? goods.getRegisterdate()
                                    : ""%>
                            </p>

                            <p>
                                <span class="label">購入日時：</span>
                                <%=goods.getBuyDate() != null
                                    ? goods.getBuyDate()
                                    : "未購入"%>
                            </p>

                            <p>
                                <span class="label">受取場所：</span>
                                <%=goods.getPickupPoint() != null
                                    ? goods.getPickupPoint()
                                    : "未設定"%>
                            </p>

                        </div>

                        <!-- 編集・削除ボタン -->
                        <% if (userid != null
                                && userid.equals(goods.getUserid())
                                && goods.isStatus()) { %>

                            <div class="product-actions">

                                <a
                                    href="<%=request.getContextPath()%>/GoodsUpdaterServlet?goodsid=<%=java.net.URLEncoder.encode(goods.getGoodsid(), "UTF-8")%>"
                                    class="edit-button">

                                    編集

                                </a>

                                <form
                                    action="<%=request.getContextPath()%>/GoodsDeleterServlet"
                                    method="post"
                                    onsubmit="return confirm('この商品を削除しますか？');">

                                    <input
                                        type="hidden"
                                        name="goodsid"
                                        value="<%=goods.getGoodsid()%>">

                                    <button
                                        type="submit"
                                        class="delete-button">

                                        削除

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

    </main>

    <!-- フッター -->
    <footer class="site-footer">

        <p>© M E R P O R I</p>

    </footer>

    <!-- テーマ切り替え -->
    <script
        src="${pageContext.request.contextPath}/js/theme.js"
        defer>
    </script>

</body>
</html>
