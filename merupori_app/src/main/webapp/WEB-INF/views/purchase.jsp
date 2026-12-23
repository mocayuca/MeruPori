<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="ja" data-theme="dark">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Merpori | 商品購入</title>

    <!-- Google Fonts：Kaisei Opti -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Kaisei+Opti&display=swap" rel="stylesheet">

    <!-- 共通CSS -->
    <link rel="stylesheet"
        href="${pageContext.request.contextPath}/css/style.css">
</head>

<body>

<%
    String errorMessage = (String) request.getAttribute("errorMessage");
%>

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
            <p>お支払方法・受取方法・受け渡し場所を選択してください。</p>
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
                <label for="payName">支払方法</label>
                <p class="form-description">
                    ご希望のお支払い方法を選択してください。
                </p>

                <select id="payName" name="payName" required>
                    <option value="">選択してください</option>
                    <option value="代引き">代引き</option>
                    <option value="クレジットカード">クレジットカード</option>
                    <option value="コンビニ払い">コンビニ払い</option>
                </select>

               </div>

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

                <div class="form-section">
    <label for="pickup_point">受け渡し場所</label>

    <p class="form-description">
        商品を受け取る場所を入力してください。
    </p>

    <textarea
        id="pickup_point"
        name="pickup_point"
        rows="4"
        placeholder="例：埠頭、自宅玄関前、コンビニなど"
        required></textarea>
</div>

            <div class="purchase-note">
                ※ 注文内容を確認してから購入を確定してください。
            </div>

            <div class="form-actions">
                <%
                    String backUrl = (errorMessage != null && !errorMessage.isBlank())
                        ? request.getContextPath() + "/MenuServlet"
                        : request.getContextPath() + "/GoodsDetailServlet?goodsid=" + request.getAttribute("goodsId");
                %>
                <a href="<%= backUrl %>"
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
    <p>© M E R P O R I</p>
</footer>

 <!-- JavaScript -->
<script src="${pageContext.request.contextPath}/js/theme.js" defer></script>

</body>
</html>