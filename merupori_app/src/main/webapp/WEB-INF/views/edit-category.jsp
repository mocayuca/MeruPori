<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="merupori.app.model.dto.Category" %>

<!DOCTYPE html>
<html lang="ja" data-theme="dark">
<head>
     <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Merpori | カテゴリー編集</title>

    <!-- Google Fonts：Kaisei Opti -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Kaisei+Opti&display=swap" rel="stylesheet">

    <!-- 共通CSS -->
    <link rel="stylesheet"
        href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<header class="site-header">
    <div class="header-inner">
         <a href="<%=request.getContextPath()%>/MenuServlet"
				class="site-logo"> <img
				src="<%=request.getContextPath()%>/images/logo2.png" alt="Merpori">
			</a>

        <nav class="header-nav">
            <a href="<%= request.getContextPath() %>/MenuServlet">メニュー</a>
            <a href="<%= request.getContextPath() %>/AdminServlet">管理者画面</a>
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

<main class="page-container category-edit-container">

    <div class="page-heading">
      <span class="admin-menu-icon">🌿</span>
        <h1>カテゴリー編集</h1>
        <p>市場に並ぶ商品のカテゴリーを整えましょう。</p>
    </div>

    <section class="category-edit-panel">

        <div class="panel-heading">
            <div>
                <h2>カテゴリー一覧</h2>
                <p>カテゴリー名を変更して更新できます。</p>
            </div>
            
        </div>

        <form action="<%= request.getContextPath() %>/EditCategoryServlet"
              method="POST"
              onsubmit="return confirmCategoryChange();">

            <%
                List<Category> categoryList =
                    (List<Category>) request.getAttribute("list");

                if (categoryList != null && !categoryList.isEmpty()) {
            %>

            <div id="validationMessage" role="alert" aria-live="polite" style="display:none; color:#ff6b6b; margin-bottom:12px;"></div>

            <div class="category-table-wrapper">
                <table class="category-table">
                    <thead>
                        <tr>
                            <th>カテゴリーID</th>
                            <th>カテゴリー名</th>
                        </tr>
                    </thead>

                    <tbody>
                    <%
                        for (int i = 0; i < categoryList.size(); i++) {
                            Category c = categoryList.get(i);
                    %>
                        <tr>
                            <td class="category-id">
                                <span>#</span><%= c.getCategoryId() %>
                                <input type="hidden"
                                       name="categoryId"
                                       value="<%= c.getCategoryId() %>">
                            </td>

                            <td>
                                <input type="text" 
         						class="category-name-input" 
         						name="categoryName" 
         						value="<%= c.getCategoryName() %>" 
         						pattern=".{1,50}"
         						oninvalid="this.setCustomValidity('1～50文字以下にしてください。')"
         						oninput="this.setCustomValidity('')"
         						required>
         						<p class="row-error-message" style="display:none; color:#ff6b6b; font-size:0.85rem; margin:4px 0 0;"></p>
                            </td>
                        </tr>
                    <%
                        }
                    %>
                    </tbody>
                </table>
            </div>

            <div class="category-edit-actions">
                <a href="<%= request.getContextPath() %>/CategoryServlet"
                   class="back-button">
                    戻る
                </a>

                <button type="submit" class="category-save-button">
                    ✦ 変更を保存する
                </button>
            </div>

            <%
                } else {
            %>
                <div class="empty-state">
                    <div class="empty-icon">🌿</div>
                    <h3>カテゴリーがありません</h3>
                    <p>編集できるカテゴリーは登録されていません。</p>
                </div>
            <%
                }
            %>

        </form>
    </section>
 <!-- メニューページへ戻る -->
        <div class="back-link">

            <a href="${pageContext.request.contextPath}/AdminServlet">
                ← 管理者画面へ戻る
            </a>

        </div>
</main>

<footer class="site-footer">
    <p>© M E R P O R I</p>
</footer>
 <!-- JavaScript -->
<script src="${pageContext.request.contextPath}/js/theme.js" defer></script>
<script>

function confirmCategoryChange() {
    const validationMessage = document.querySelector("#validationMessage");
    const inputs = Array.from(document.querySelectorAll(".category-name-input"));

    let hasBlank = false;
    inputs.forEach(input => {
        if (input.value.trim() === "") {
            input.value = "";
            input.reportValidity();
            hasBlank = true;
        }
    });
    if (hasBlank) return false;


    // 1. 全行の現在の入力値を配列に集める
    const allNames = inputs.map(input => input.value.trim());

    let duplicateInput = null; // エラーを出す対象のinput要素
    const changedItems = [];

    // 2. 各行をチェック
    inputs.forEach(input => {
        // 前回のエラー表示・赤枠をリセット
        input.setCustomValidity("");
        input.style.borderColor = "";
        const rowError = input.parentElement.querySelector(".row-error-message");
        if (rowError) {
            rowError.style.display = "none";
        }

        const before = input.defaultValue.trim();
        const after = input.value.trim();

        // 同じ名前がリスト全体に2個以上あるか数える
        const count = allNames.filter(name => name === after).length;

        // 重複していて、かつ「この行が新しく編集された行」ならエラー対象にする
        if (count >= 2 && before !== after && !duplicateInput) {
            duplicateInput = input;
        }

        // 新旧の比較
        if (before !== after) {
            changedItems.push("・" + before + " → " + after);
        }
    });

    // 重複エラーがある場合（編集された側のinputにエラーを出す）
    if (duplicateInput) {
        const msg = "「" + duplicateInput.value.trim() + "」は他のカテゴリーと重複しています。";
        
        // 該当のテキストボックスにエラーを出す
    duplicateInput.style.borderColor = "#ff6b6b";
    const targetError = duplicateInput.parentElement.querySelector(".row-error-message");
    if (targetError) {
        targetError.textContent = msg;
        targetError.style.display = "block";
    }

    validationMessage.style.display = "none";
    duplicateInput.focus();
    return false;
}

    // 変更なしエラー
    if (changedItems.length === 0) {
        validationMessage.textContent = "変更されたカテゴリーがありません。";
        validationMessage.style.display = "block";
        return false;
    }

    validationMessage.style.display = "none";

    // 確認ダイアログを表示
    const isOk = window.confirm(
        "以下の内容でカテゴリーを更新しますか？\n\n" + changedItems.join("\n")
    );

    if (isOk) {
        return true;
    } else {
        return false;
    }
}
</script>

</body>
</html>
