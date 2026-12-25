<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List"%>
<%@ page import="merupori.app.model.dto.Category"%>
<%@ page import="merupori.app.model.dto.Goods"%>

<%
List<Category> categories =
    (List<Category>) request.getAttribute("categories");

List<Goods> recommendList =
    (List<Goods>) request.getAttribute("recommendList");

int displayCount = 0;
%>

<!DOCTYPE html>
<html lang="ja">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Merpori | Menu</title>

<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Kaisei+Opti&display=swap"
    rel="stylesheet">

<link rel="stylesheet"
    href="${pageContext.request.contextPath}/css/style.css">
<link rel="stylesheet"
    href="${pageContext.request.contextPath}/css/mypage-tarot.css">

<link rel="stylesheet"
    href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

</head>

<body>

    <!-- 音楽 -->
    <audio id="loginBgm" loop>
        <source
            src="${pageContext.request.contextPath}/audio/HorrorMusicBox.mp3"
            type="audio/mpeg">
    </audio>

    <!-- 背景 -->
    <div class="background-layer bg-dark"></div>
    <div class="background-layer bg-light"></div>

    <div class="site-wrapper">

        <!-- ヘッダー -->
        <header class="site-header">

            <a href="<%=request.getContextPath()%>/MenuServlet"
                class="site-logo">
                <img src="<%=request.getContextPath()%>/images/logo2.png"
                    alt="Merpori">
            </a>

            <!-- ログイン中のユーザー名 -->
            <span class="login-user">
                ♡ ${sessionScope.loginUserName} さん
            </span>

            <nav class="header-nav">

                <a href="${pageContext.request.contextPath}/CartServlet">
                    ♧ 買い物かご
                </a>

                <a href="${pageContext.request.contextPath}/MyPageServlet">
                    ♙マイページ
                </a>

                <a href="${pageContext.request.contextPath}/LogoutServlet"
                    class="logout-link" id="logoutButton">
                    ☽ログアウト
                </a>

                <%-- 管理者のみ表示 --%>
                <%
                Boolean isAdmin =
                    (Boolean) session.getAttribute("isAdmin");

                if (Boolean.TRUE.equals(isAdmin)) {
                %>

                <a href="<%=request.getContextPath()%>/AdminServlet"
                    class="admin-link">
                    <i class="fa-solid fa-gear"></i> 管理者画面
                </a>

                <%
                }
                %>

            </nav>

            <button type="button" id="bgmToggle" class="bgm-toggle">
                ♫ OFF
            </button>

            <button class="theme-toggle" id="themeToggle" type="button"
                aria-label="ライトモードとダークモードを切り替える"
                title="テーマ切り替え">

                <span aria-hidden="true">☀</span>
                <span class="toggle-divider" aria-hidden="true">|</span>
                <span aria-hidden="true">☾</span>

            </button>

        </header>

        <main>

            <!-- 検索エリア -->
            <section class="search-section">

                <form action="<%=request.getContextPath()%>/SearchServlet"
                    class="search-form" method="get">

                    <div class="search-item">

                        <label for="categoryId">カテゴリ</label>

                        <select name="categoryid" id="categoryId">

                            <option value="">すべてのカテゴリ</option>

                            <%
                            if (categories != null) {
                                for (Category category : categories) {
                            %>

                            <option value="<%=category.getCategoryId()%>">
                                <%=category.getCategoryName()%>
                            </option>

                            <%
                                }
                            }
                            %>

                        </select>

                    </div>

                    <div class="search-item">

                        <label for="keyword">キーワード</label>

                        <input type="text" name="keyword" id="keyword"
                            placeholder="商品名・キーワードで検索">

                    </div>

                    <button type="submit" class="search-button"
                        aria-label="検索">

                        <span aria-hidden="true">
                            <i class="fa-solid fa-magnifying-glass"></i>
                        </span>

                    </button>

                </form>

            </section>

            <!-- メインビジュアル -->
            <section class="hero-section">

                <p class="eyebrow">WELCOME TO THE SECRET MARKET</p>

                <h1>森の奥の、ひそかな市場。</h1>

                <p class="hero-description">
                    ここには、誰かの大切なものが集まっています。<br>
                    あなただけのお気に入りを見つけてみませんか？
                </p>

                <div class="hero-decoration">✧ ❧ ✧</div>

            </section>

            <!-- メニューカード -->
            <section class="menu-section">

                <div class="section-heading">

                    <p class="eyebrow">MARKET GUIDE</p>

                    <h2>市場のご案内</h2>

                    <p>行きたい場所を選んでください。</p>

                </div>

                <!-- めるにゃ -->
                <div class="mascot-card">

                    <div class="mascot-container">

                        <button type="button" id="tarotTrigger" class="mascot-trigger"
                            aria-label="めるにゃと今日のタロット占いをする"
                            title="クリックして運勢を占う">
                            <img
                                src="<%=request.getContextPath()%>/images/マスコット02.png"
                                alt="MeruPoriの森の案内人"
                                class="mascot-image">
                        </button>

                        <div class="mascot-bubble">

                            <p id="merunyanMessage"
                                data-username="<%=session.getAttribute("loginUserName")%>">

                                やあ！${sessionScope.loginUserName} さん！<br>
                                森の市場へようこそ。<br>
                                素敵な宝物を探してみてね！<br>
                                <span class="mascot-hint">✧ クリックで占い ✧</span>

                            </p>

                        </div>

                    </div>

                    <p class="mascot-name">
                        森の案内人 ✧ めるにゃ
                    </p>

                </div>

                <div class="menu-divider">

                    <span class="divider-line"></span>
                    <span class="divider-decoration">❧</span>
                    <span class="divider-line"></span>

                </div>

                <!-- 3つのメニュー -->
                <div class="menu-grid">

                    <a href="<%=request.getContextPath()%>/ProductRegisterServlet"
                        class="menu-card">

                        <span class="card-icon">
                            <i class="fa-solid fa-box-open"></i>
                        </span>

                        <h3>商品登録</h3>

                        <p>新しい商品を森の市場へ出品しましょう。</p>

                        <span class="card-arrow">→</span>

                    </a>

                    <a href="<%=request.getContextPath()%>/GoodsListServlet"
                        class="menu-card">

                        <span class="card-icon">
                            <i class="fa-solid fa-bag-shopping"></i>
                        </span>

                        <h3>出品一覧</h3>

                        <p>出品した商品を確認できます。</p>

                        <span class="card-arrow">→</span>

                    </a>

                    <a href="<%=request.getContextPath()%>/BuyServlet"
                        class="menu-card">

                        <span class="card-icon">◇</span>

                        <h3>購入履歴</h3>

                        <p>これまでのお買い物を確認できます。</p>

                        <span class="card-arrow">→</span>

                    </a>

                </div>

            </section>

            <!-- おすすめ商品 -->
            <section class="recommend-section">

                <div class="section-heading">

                    <p class="eyebrow">TODAY'S FINDS</p>

                    <h2>森で見つけたもの</h2>

                    <p>今日のおすすめ商品</p>

                </div>

                <div class="product-grid">

                    <%
                    if (recommendList != null) {

                        for (Goods goods : recommendList) {

                            // 売り切れ商品は表示しない
                            if (!goods.isStatus()) {
                                continue;
                            }

                            // 最大3商品
                            if (displayCount >= 3) {
                                break;
                            }

                            displayCount++;
                    %>

                    <!-- おすすめ商品カード -->
                    <a href="<%=request.getContextPath()%>/GoodsDetailServlet?goodsid=<%=goods.getGoodsid()%>"
                        class="product-card">

                        <div class="product-visual">

                            <img
                                src="<%=request.getContextPath()%>/GoodsImageServlet?goodsid=<%=goods.getGoodsid()%>"
                                alt="<%=goods.getGoodsname()%>"
                                onerror="this.style.display='none'; this.nextElementSibling.style.display='flex';">

                            <div class="no-image" style="display:none;">
                                🌲
                            </div>

                            <span class="status-badge available">
                                ON SALE
                            </span>

                        </div>

                        <div class="product-info">

                            <span class="product-category">
                                <%=goods.getCategoryName()%>
                            </span>

                            <h3><%=goods.getGoodsname()%></h3>

                            <p class="product-price">
                                ¥<%=goods.getPrice()%>
                            </p>

                        </div>

                    </a>

                    <%
                        }
                    }

                    if (displayCount == 0) {
                    %>

                    <p>現在、おすすめできる商品はありません。</p>

                    <%
                    }
                    %>

                </div>

            </section>

        </main>

        <!-- フッター -->
        <footer class="site-footer">

            <p class="footer-decoration">
                ✧ ───────── ❧ ───────── ✧
            </p>

            <small>© M E R P O R I</small>

        </footer>

    </div>

    <!-- ログアウト確認モーダル -->
    <div class="logout-modal" id="logoutModal">

        <div class="logout-modal-content">

            <div class="logout-modal-icon">
                <i class="fa-solid fa-door-open"></i>
            </div>

            <h2>森を離れますか？</h2>

            <p>
                秘密の市場からログアウトします。<br>
                またのお越しをお待ちしております。
            </p>

            <div class="logout-modal-buttons">

                <button type="button" id="cancelLogout">
                    キャンセル
                </button>

                <a href="${pageContext.request.contextPath}/LogoutServlet">
                    ログアウト
                </a>

            </div>

        </div>

    </div>

    <!-- めるにゃのタロット占いモーダル -->
    <div class="tarot-modal" id="tarotModal" aria-hidden="true">
        <div class="tarot-modal-content" role="dialog" aria-modal="true"
            aria-labelledby="tarotTitle">
            <button type="button" class="tarot-close" id="closeTarotModal"
                aria-label="閉じる">×</button>

            <p class="tarot-subtitle">✧ めるにゃの秘密のタロット ✧</p>
            <h2 id="tarotTitle">今日の運勢を1枚選んでね</h2>

            <div class="tarot-cards" id="tarotCards">
                <button type="button" class="tarot-card" data-index="0">
                    <span class="tarot-card-back">☽</span>
                </button>
                <button type="button" class="tarot-card" data-index="1">
                    <span class="tarot-card-back">✧</span>
                </button>
                <button type="button" class="tarot-card" data-index="2">
                    <span class="tarot-card-back">♡</span>
                </button>
            </div>

            <div class="tarot-result" id="tarotResult" hidden>
                <p class="tarot-result-name" id="tarotCardName"></p>
                <p class="tarot-result-rank" id="tarotRank"></p>
                <p class="tarot-result-message" id="tarotMessage"></p>
                <p class="tarot-result-item" id="tarotLuckyItem"></p>
            </div>

            <div class="tarot-actions">
                <button type="button" class="tarot-retry" id="retryTarotBtn" hidden>
                    もう一度引く
                </button>
            </div>
        </div>
    </div>

    <!-- 共通JS -->
    <script src="${pageContext.request.contextPath}/js/theme.js"></script>
    <script src="${pageContext.request.contextPath}/js/bgm.js"></script>
    <script src="${pageContext.request.contextPath}/js/mypage-tarot.js"></script>

</body>
</html>
