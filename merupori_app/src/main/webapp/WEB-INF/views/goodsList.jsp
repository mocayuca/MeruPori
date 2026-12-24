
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
    boolean showOthers = "others".equals(mode);
%>

<!DOCTYPE html>
<html lang="ja" >


<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Merpori | 出品一覧</title>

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
        <a href="<%=request.getContextPath()%>/MenuServlet"
				class="site-logo"> <img
				src="<%=request.getContextPath()%>/images/logo2.png" alt="Merpori">
			</a>
			<nav class="header-nav">
			<a href="<%= request.getContextPath() %>/MenuServlet">メニュー</a>
				 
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
                
                 <a
        href="${pageContext.request.contextPath}/GoodsListServlet?mode=others"
        class="<%= showOthers ? "active" : "" %>">
        自分以外の商品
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

        
        
<!-- 並び替え -->
<div class="sort-toolbar">
    <form action="${pageContext.request.contextPath}/GoodsListServlet"
          method="get"
          class="sort-form">

        <input type="hidden" name="mode" value="${mode}">

        <label for="sort">並び替え</label>

        <select name="sort" id="sort"
                onchange="this.form.submit()">

            <option value="new"
                ${sort == 'new' ? 'selected' : ''}>
                新しい順
            </option>

            <option value="old"
                ${sort == 'old' ? 'selected' : ''}>
                古い順
            </option>

            <option value="cheap"
                ${sort == 'cheap' ? 'selected' : ''}>
                値段の安い順
            </option>

            <option value="expensive"
                ${sort == 'expensive' ? 'selected' : ''}>
                値段の高い順
            </option>

        </select>
    </form>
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
            <p>現在、登録されている商品はありません。</p>

            <a href="<%=request.getContextPath()%>/ProductRegisterServlet"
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
        
        <%
boolean isMyGoods = userid != null
        && userid.equals(goods.getUserid());
%>

<% if (!isMyGoods) { %>
  <!-- 他人の商品：クリック可能 -->
    <a href="<%=request.getContextPath()%>/GoodsDetailServlet?goodsid=<%=goods.getGoodsid()%>"
       class="product-card-link">

<% } else { %>

    <!-- 自分の商品：クリック無効 -->
    <div class="product-card-link">

<% } %>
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

                    <!-- 販売状態 -->
                    <% if (goods.isStatus()) { %>
                        <span class="status-badge available">ON SALE</span>
                    <% } else { %>
                        <span class="status-badge sold">SOLD OUT</span>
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

                    <!-- 商品詳細 -->
                    <div class="product-meta">

                        <p>
                            <span class="label">カテゴリー：</span>
                            <%=goods.getCategoryName()%>
                        </p>

                        <p>
                            <span class="label">ユーザー：</span>
                            <%=goods.getUserName()%>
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
    <%= goods.getRegisterdate() != null
        ? goods.getRegisterdate().format(
            java.time.format.DateTimeFormatter.ofPattern(
                "yyyy年MM月dd日 HH:mm"
            )
        )
        : "未登録" %>
                        </p>

                        <p>
                            <span class="label">購入日時：</span>
    <%= goods.getBuyDate() != null
        ? goods.getBuyDate().format(
            java.time.format.DateTimeFormatter.ofPattern(
                "yyyy年MM月dd日 HH:mm"
            )
        )
        : "未購入" %>
                        </p>

                        <% if (showMine) {  %>
                        <p>
                            <span class="label">受取場所：</span>
                            <%=goods.getPickupPoint() != null
                                ? goods.getPickupPoint() : "未設定"%>
                        </p>
                        <% }%>

                    </div>

                </div>

            <% if (!isMyGoods) { %>

    </a>

<% } else { %>

    </div>

<% } %>

            <!-- 編集・削除ボタン -->
            <% if (userid != null
                    && userid.equals(goods.getUserid())
                    && goods.isStatus()) { %>
                    
                    <% if (isMyGoods) { %>
    <div class="product-actions">

  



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

                        <button type="submit" class="delete-button">
                            削除
                        </button>

                    </form>

                </div>
    </div>
<% } %>
            <% } %>

        </article>

    <%
            }
        }
    %>

</section>

<!-- メニューページへ戻る -->
        <div class="back-link">

            <a href="${pageContext.request.contextPath}/MenuServlet">
                ← メニューへ戻る
            </a>

        </div>

    </main>

    <!-- フッター -->
    <footer class="site-footer">

        <p>© M E R P O R I</p>

    </footer>

     <!-- JavaScript -->
<script src="${pageContext.request.contextPath}/js/theme.js" defer></script>

</body>
</html>
