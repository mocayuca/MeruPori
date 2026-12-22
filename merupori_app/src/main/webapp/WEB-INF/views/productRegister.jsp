
<%@ page contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>

<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>

<%
    List<Map<String, String>> categoryList =
        (List<Map<String, String>>) request.getAttribute("categoryList");

    List<Map<String, String>> conditionList =
        (List<Map<String, String>>) request.getAttribute("conditionList");

    List<Map<String, String>> deliveryList =
        (List<Map<String, String>>) request.getAttribute("deliveryList");
%>

<!DOCTYPE html>
<html lang="ja">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Merpori | 商品登録</title>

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
</header>
    <main class="page-container">

        <!-- ページタイトル -->
        <section class="page-heading">

            <p class="eyebrow">PRODUCT REGISTRATION</p>

            <h1>商品登録</h1>

            <p class="page-description">
                商品情報を入力して、新しい商品を出品しましょう。
            </p>

            <div class="ornament">✦</div>

        </section>

        <!-- 登録フォーム -->
        <div class="content-panel purchase-panel">

            <div class="panel-heading">

                <div class="panel-icon">✧</div>

                <h2>商品情報の入力</h2>

                <p>各項目を入力してください。</p>

            </div>

            <!-- エラーメッセージ -->
            <% if (request.getAttribute("error") != null) { %>
                <div class="error-message">
                    ${error}
                </div>
            <% } %>

            <form
                action="${pageContext.request.contextPath}/ProductRegisterServlet"
                method="post"
                enctype="multipart/form-data"
                onsubmit="return confirm('商品を登録しますか?');">

                <!-- 商品画像 -->
                <div class="form-section">

                    <label for="image">
                        <span class="section-number">01.</span>
                        商品画像
                    </label>

                    <p class="form-description">
                        商品の画像を選択してください。
                    </p>

                    <input
                        type="file"
                        id="image"
                        name="image"
                        accept="image/jpeg,image/png,image/gif">

                </div>

                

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
                        placeholder="商品名を入力してください"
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
                        step="1"
                        placeholder="例：1000"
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

                        <% if (categoryList != null) {
                            for (Map<String, String> item : categoryList) { %>

                                <option value="<%= item.get("id") %>">
                                    <%= item.get("name") %>
                                </option>

                        <%  }
                        } %>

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
                        placeholder="商品の説明を入力してください"
                        required></textarea>

                </div>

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

                        <% if (conditionList != null) {
                            for (Map<String, String> item : conditionList) { %>

                                <option value="<%= item.get("id") %>">
                                    <%= item.get("name") %>
                                </option>

                        <%  }
                        } %>

                    </select>

                </div>

                <!-- 配達方法 -->
                <div class="form-section">

                    <label for="deriveryid">
                        <span class="section-number">07.</span>
                        配達方法
                    </label>

                    <select
                        id="deriveryid"
                        name="deriveryid"
                        class="select-input"
                        required>

                        <option value="">選択してください</option>

                        <% if (deliveryList != null) {
                            for (Map<String, String> item : deliveryList) { %>

                                <option value="<%= item.get("id") %>">
                                    <%= item.get("name") %>
                                </option>

                        <%  }
                        } %>

                    </select>

                </div>

                <!-- ボタン -->
                <div class="form-actions">

                    <a
                        href="<%= request.getContextPath() %>/GoodsListServlet"
                        class="back-button">
                        出品一覧に戻る
                    </a>

                    <button
                        type="submit"
                        class="purchase-button">
                        商品を出品する
                    </button>

                </div>

            </form>

        </div>

        <!-- メニューページへ戻る -->
        <div class="back-link">

            <a href="${pageContext.request.contextPath}/MenuServlet">
                ← メニューへ戻る
            </a>

        </div>
 <!-- JavaScript -->
<script src="${pageContext.request.contextPath}/js/theme.js" defer></script>
    </main>

</body>
</html>
