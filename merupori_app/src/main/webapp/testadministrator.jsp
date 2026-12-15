
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="merupori.app.model.dto.Goods" %>

<%
    List<Goods> goodslist =
        (List<Goods>) request.getAttribute("list");
%>

<!DOCTYPE html>
<html lang="ja" data-theme="dark">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>管理者画面 | 森のひそかなマーケット</title>
    <link rel="stylesheet" href="css/style.css">
</head>

<body>

<!-- 共通ヘッダー -->
<header class="site-header">
    <div class="header-inner">

        <a href="<%= request.getContextPath() %>/menu.jsp"
           class="site-logo">
            Merpori
        </a>

        <nav class="header-nav">
            <a href="<%= request.getContextPath() %>/menu.jsp">メニュー</a>
            <a href="<%= request.getContextPath() %>/CategoryServlet">
                カテゴリー編集
            </a>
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

<main class="page-container admin-container">

    <!-- ページタイトル -->
    <div class="page-heading">
        <h1>管理者画面</h1>
        <p class="heading-sub">
            商品やユーザーの情報を管理できます。
        </p>
    </div>

    <!-- 管理メニュー -->
    <section class="admin-menu-panel">

        <div class="admin-menu-text">
            <span class="admin-menu-icon">🌿</span>
            <div>
                <h2>カテゴリー管理</h2>
                <p>商品のカテゴリーを追加・編集できます。</p>
            </div>
        </div>

        <a href="<%= request.getContextPath() %>/CategoryServlet"
           class="admin-category-button">
            カテゴリーを編集する
        </a>

    </section>

    <!-- 商品・ユーザー管理 -->
    <section class="admin-panel">

        <div class="admin-panel-heading">
            <div>
                <h2>商品・ユーザー管理</h2>
                <p>削除する項目にチェックを入れてください。</p>
            </div>
        </div>

        <form action="<%= request.getContextPath() %>/AdmindeleteServlet"
              method="post"
              onsubmit="return confirmDelete();">

            <div class="admin-delete-toolbar">
                <p>選択した商品・ユーザーを削除します。</p>

                <button type="submit" class="admin-delete-button">
                    削除する
                </button>
            </div>

            <% if (goodslist == null || goodslist.isEmpty()) { %>

                <div class="admin-empty-state">
                    <div class="empty-icon">🌱</div>
                    <h3>登録されている商品はありません</h3>
                    <p>管理対象の商品が登録されると、ここに表示されます。</p>
                </div>

            <% } else { %>

                <div class="admin-table-wrapper">
                    <table class="admin-table">

                        <thead>
                            <tr>
                                <th>商品削除</th>
                                <th>商品ID</th>
                                <th>商品名</th>
                                <th>価格</th>
                                <th>登録日</th>
                                <th>商品説明</th>
                                <th>ステータス</th>
                                <th>カテゴリーID</th>
                                <th>ユーザー削除</th>
                                <th>ユーザーID</th>
                                <th>状態</th>
                            </tr>
                        </thead>

                        <tbody>
                            <% for (Goods goods : goodslist) { %>
                                <tr>
                                    <td>
                                        <input type="checkbox"
                                            name="delete"
                                            value="<%= goods.getGoodsid() %>"
                                            class="row-checkbox"
                                            aria-label="商品 <%= goods.getGoodsid() %> を削除">
                                    </td>

                                    <td><%= goods.getGoodsid() %></td>
                                    <td class="admin-goods-name">
                                        <%= goods.getGoodsname() %>
                                    </td>
                                    <td><%= goods.getPrice() %>円</td>
                                    <td><%= goods.getRegisterdate() %></td>
                                    <td class="admin-goods-memo">
                                        <%= goods.getMemo() %>
                                    </td>
                                    <td><%= goods.isStatus() %></td>
                                    <td><%= goods.getCategoryid() %></td>

                                    <td>
                                        <input type="checkbox"
                                            name="deleteUser"
                                            value="<%= goods.getUserid() %>"
                                            class="row-checkbox"
                                            aria-label="ユーザー <%= goods.getUserid() %> を削除">
                                    </td>

                                    <td><%= goods.getUserid() %></td>
                                    <td><%= goods.getConditionid() %></td>
                                </tr>
                            <% } %>
                        </tbody>

                    </table>
                </div>

            <% } %>

        </form>

    </section>

</main>

<footer class="site-footer">
    <p>© 森のひそかなマーケット</p>
</footer>

<script>
    // テーマ切替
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

    // 削除確認
    function confirmDelete() {
        const checkedCount =
            document.querySelectorAll(".row-checkbox:checked").length;

        if (checkedCount === 0) {
            alert("削除する項目を選択してください。");
            return false;
        }

        return confirm(checkedCount + " 件のデータを削除しますか？");
    }
</script>

</body>
</html>
