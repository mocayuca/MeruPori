<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="merupori.app.model.dto.Category" %>

<!DOCTYPE html>
<html lang="ja" data-theme="dark">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>カテゴリー編集 | 森のひそかなマーケット</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

<header class="site-header">
    <div class="header-inner">
        <a href="menu.jsp" class="site-logo">Merpori</a>

        <nav class="header-nav">
            <a href="menu.jsp">メニュー</a>
            <a href="testadministrator.jsp">管理者画面</a>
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
        <p class="heading-sub">CATEGORY MANAGEMENT</p>
        <h1>カテゴリー編集</h1>
        <p>市場に並ぶ商品のカテゴリーを整えましょう。</p>
    </div>

    <section class="category-edit-panel">

        <div class="panel-heading">
            <div>
                <h2>カテゴリー一覧</h2>
                <p>カテゴリー名を変更して更新できます。</p>
            </div>
            <span class="category-count">
                CATEGORY
            </span>
        </div>

        <form id="categoryEditForm"
              action="<%= request.getContextPath() %>/EditCategoryServlet"
              method="POST">

            <%
                List<Category> categoryList =
                    (List<Category>) request.getAttribute("list");

                if (categoryList != null && !categoryList.isEmpty()) {
            %>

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
                                       maxlength="50"
                                       required>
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

</main>

<footer class="site-footer">
    <p>© 森のひそかなマーケット</p>
</footer>

<script>
    const themeToggle = document.getElementById("themeToggle");

    themeToggle.addEventListener("click", function() {
        const html = document.documentElement;
        const currentTheme = html.getAttribute("data-theme");

        html.setAttribute(
            "data-theme",
            currentTheme === "dark" ? "light" : "dark"
        );
    });

    const MAX_CATEGORY_LENGTH = 50;
    const categoryForm = document.getElementById("categoryEditForm");

    function normalizeCategoryName(value) {
        return value.trim().toLowerCase();
    }

    function validateSingleInput(input, allInputs) {
        const rawValue = input.value;
        const trimmedValue = rawValue.trim();

        input.setCustomValidity("");

        if (trimmedValue === "") {
            input.setCustomValidity("カテゴリー名を入力してください（空欄・空白のみは不可）。");
            return false;
        }

        if (trimmedValue.length > MAX_CATEGORY_LENGTH) {
            input.setCustomValidity("カテゴリー名は" + MAX_CATEGORY_LENGTH + "文字以内で入力してください。");
            return false;
        }

        const normalizedCurrent = normalizeCategoryName(trimmedValue);
        for (const otherInput of allInputs) {
            if (otherInput === input) continue;

            const normalizedOther = normalizeCategoryName(otherInput.value);
            if (normalizedOther !== "" && normalizedOther === normalizedCurrent) {
                input.setCustomValidity("「" + trimmedValue + "」は他のカテゴリーと重複しています。別の名前を入力してください。");
                return false;
            }
        }

        return true;
    }

    function validateAllInputs(showMessageForFirstInvalid) {
        const inputs = Array.from(document.querySelectorAll(".category-name-input"));
        let firstInvalidInput = null;

        for (const input of inputs) {
            const isValid = validateSingleInput(input, inputs);
            if (!isValid && !firstInvalidInput) {
                firstInvalidInput = input;
            }
        }

        if (firstInvalidInput) {
            if (showMessageForFirstInvalid) {
                firstInvalidInput.reportValidity();
                firstInvalidInput.focus();
            }
            return false;
        }

        return true;
    }

    document.querySelectorAll(".category-name-input").forEach(function(input) {
        input.addEventListener("input", function() {
            validateAllInputs(false);
        });

        input.addEventListener("invalid", function() {
            if (input.validity.valueMissing) {
                input.setCustomValidity("カテゴリー名を入力してください（空欄・空白のみは不可）。");
            }
        });
    });

    if (categoryForm) {
        categoryForm.addEventListener("submit", function(event) {
            const isAllValid = validateAllInputs(true);
            if (!isAllValid) {
                event.preventDefault();
                return;
            }

            if (!confirm("カテゴリーの変更を保存しますか？")) {
                event.preventDefault();
            }
        });
    }
</script>

</body>
</html>