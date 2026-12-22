
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@ page import="java.util.List"%>
<%@ page import="java.util.Map"%>
<%@ page import="merupori.app.model.dto.Goods"%>

<%
    Goods goods = (Goods) request.getAttribute("goods");

    List<Map<String, String>> categoryList =
        (List<Map<String, String>>) request.getAttribute("categoryList");

    List<Map<String, String>> conditionList =
        (List<Map<String, String>>) request.getAttribute("conditionList");

    List<Map<String, String>> deliveryList =
        (List<Map<String, String>>) request.getAttribute("deliveryList");
%>

<!DOCTYPE html>

<html lang="ja" data-theme="dark">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Merpori | 商品編集画面</title>

    <!-- Google Fonts：Kaisei Opti -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Kaisei+Opti&display=swap" rel="stylesheet">

    <!-- 共通CSS -->
    <link rel="stylesheet"
        href="${pageContext.request.contextPath}/css/style.css">
</head>
<head>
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

			<button class="theme-toggle" id="themeToggle" type="button"
				aria-label="ライトモードとダークモードを切り替える" title="テーマ切り替え">
				<span aria-hidden="true">☀</span> <span class="toggle-divider"
					aria-hidden="true">|</span> <span aria-hidden="true">☾</span>
			</button>

		</div>
	</header>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Merpori | 商品編集</title>

    <link rel="stylesheet"
        href="${pageContext.request.contextPath}/css/style.css">

    
</head>

<body>

    <!-- 背景 -->
    <div class="background-layer bg-dark"></div>
    <div class="background-layer bg-light"></div>

    <main class="page-container">

        <!-- ページタイトル -->
        <section class="page-heading">

            <p class="eyebrow">PRODUCT EDIT</p>

            <h1>商品編集</h1>

            <p class="page-description">
                出品した商品の情報を編集できます。
            </p>

            <div class="ornament">✦</div>

        </section>

        <!-- 編集フォーム -->
        <div class="content-panel purchase-panel">

            <div class="panel-heading">

                <div class="panel-icon">✧</div>

                <h2>商品情報の編集</h2>

                <p>変更したい項目を入力してください。</p>

            </div>

            <!-- エラーメッセージ -->
            <% if (request.getAttribute("error") != null) { %>

                <div class="error-message">
                    ${error}
                </div>

            <% } %>

            <% if (goods != null) { %>

                <form
                    action="${pageContext.request.contextPath}/GoodsUpdaterServlet"
                    method="post"
                    enctype="multipart/form-data"
                    onsubmit="return confirm('商品を更新しますか?');" >

                    <!-- 商品ID -->
                    <input
                        type="hidden"
                        name="goodsid"
                        value="<%= goods.getGoodsid() %>">

                    <!-- 商品画像 -->
                    <div class="form-section">

                        <label for="image">
                            <span class="section-number">01.</span>
                            商品画像
                        </label>

                        <p class="form-description">
                            現在の画像を確認できます。変更する場合は新しい画像を選択してください。
                        </p>

                        <% if (goods.getImageData() != null) { %>

                            <img
                                class="edit-product-image"
                                src="${pageContext.request.contextPath}/GoodsImageServlet?goodsid=<%= goods.getGoodsid() %>"
                                alt="現在の商品画像">

                        <% } else { %>

                            <p class="image-description">
                                現在、商品画像は登録されていません。
                            </p>

                        <% } %>

                        <input
                            type="file"
                            id="image"
                            name="image"
                            accept="image/jpeg,image/png,image/gif">

                    </div>

                    <div class="form-divider"></div>

                    <!-- 商品名 -->
                    <div class="form-section">

                        <label for="goodsname">
                            <span class="section-number">02.</span>
                            商品名
                        </label>

                        <input
                            type="text"
                            id="goodsname"
                            name="goodsname"
                            class="text-input"
                            maxlength="100"
                            value="<%= goods.getGoodsname() %>"
                            required>

                    </div>

                    <!-- 商品価格 -->
                    <div class="form-section">

                        <label for="price">
                            <span class="section-number">03.</span>
                            商品価格（円）
                        </label>

                        <input
                            type="number"
                            id="price"
                            name="price"
                            class="text-input"
                            min="1"
                            max="2147483647"
                            step="1"
                            value="<%= goods.getPrice() %>"
                            required>

                    </div>

                    <!-- カテゴリー -->
                    <div class="form-section">

                        <label for="categoryid">
                            <span class="section-number">04.</span>
                            カテゴリー
                        </label>

                        <select
                            id="categoryid"
                            name="categoryid"
                            class="select-input"
                            required>

                            <option value="">選択してください</option>

                            <%
                                if (categoryList != null) {

                                    for (Map<String, String> item : categoryList) {

                                        String categoryId = item.get("id");

                                        boolean selected =
                                            categoryId != null
                                            && categoryId.equals(
                                                String.valueOf(goods.getCategoryid())
                                            );
                            %>

                                <option
                                    value="<%= categoryId %>"
                                    <%= selected ? "selected" : "" %>>

                                    <%= item.get("name") %>

                                </option>

                            <%
                                    }
                                }
                            %>

                        </select>

                    </div>

                    <!-- 商品説明 -->
                    <div class="form-section">

                        <label for="memo">
                            <span class="section-number">05.</span>
                            商品説明
                        </label>

                        <textarea
                            id="memo"
                            name="memo"
                            class="textarea-input"
                            maxlength="1000"
                            required><%= goods.getMemo() == null ? "" : goods.getMemo() %></textarea>

                    </div>

                    <div class="form-divider"></div>

                    <!-- 商品状態 -->
                    <div class="form-section">

                        <label for="conditionid">
                            <span class="section-number">06.</span>
                            商品状態
                        </label>

                        <select
                            id="conditionid"
                            name="conditionid"
                            class="select-input"
                            required>

                            <option value="">選択してください</option>

                            <%
                                if (conditionList != null) {

                                    for (Map<String, String> item : conditionList) {

                                        String conditionId = item.get("id");

                                        boolean selected =
                                            conditionId != null
                                            && conditionId.equals(goods.getConditionid());
                            %>

                                <option
                                    value="<%= conditionId %>"
                                    <%= selected ? "selected" : "" %>>

                                    <%= item.get("name") %>

                                </option>

                            <%
                                    }
                                }
                            %>

                        </select>

                    </div>

                    <!-- 配送方法 -->
                    <div class="form-section">

                        <label for="deriveryid">
                            <span class="section-number">07.</span>
                            配送方法
                        </label>

                        <select
                            id="deriveryid"
                            name="deriveryid"
                            class="select-input"
                            required>

                            <option value="">選択してください</option>

                            <%
                                if (deliveryList != null) {

                                    for (Map<String, String> item : deliveryList) {

                                        String deliveryId = item.get("id");

                                        boolean selected =
                                            deliveryId != null
                                            && deliveryId.equals(goods.getDeliveryid());
                            %>

                                <option
                                    value="<%= deliveryId %>"
                                    <%= selected ? "selected" : "" %>>

                                    <%= item.get("name") %>

                                </option>

                            <%
                                    }
                                }
                            %>

                        </select>

                    </div>

                    <!-- ボタン -->
                    <div class="form-actions">

                        <a
                            href="${pageContext.request.contextPath}/GoodsListServlet"
                            class="back-button">

                            商品一覧に戻る

                        </a>

                        <button
                            type="submit"
                            class="purchase-button">

                            商品を更新する

                        </button>

                    </div>

                </form>

            <% } else { %>

                <!-- 商品情報が取得できない場合 -->
                <div class="edit-message">

                    <p>商品情報が取得できませんでした。</p>

                    <a
                        href="${pageContext.request.contextPath}/GoodsListServlet"
                        class="back-button">

                        商品一覧に戻る

                    </a>

                </div>

            <% } %>

        </div>

    </main>
 <!-- JavaScript -->
<script src="${pageContext.request.contextPath}/js/theme.js" defer></script>
</body>
</html>
