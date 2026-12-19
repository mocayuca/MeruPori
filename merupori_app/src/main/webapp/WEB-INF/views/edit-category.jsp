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

            <a href="${pageContext.request.contextPath}/MenuServlet">
                ← メニューへ戻る
            </a>

        </div>
</main>

<footer class="site-footer">
    <p>© M E R P O R I</p>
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

    function showValidationMessage(message) {
        const msgEl = document.getElementById("validationMessage");
        if (!msgEl) {
            alert(message);
            return;
        }
        msgEl.textContent = message;
        msgEl.style.display = "block";
    }

    function clearValidationMessage() {
        const msgEl = document.getElementById("validationMessage");
        if (!msgEl) return;
        msgEl.textContent = "";
        msgEl.style.display = "none";
    }

    function validateCategoryInputs() {
        clearValidationMessage();
        const inputs = Array.from(document.querySelectorAll(".category-name-input"));
        const seen = new Set();

        for (let i = 0; i < inputs.length; i++) {
            const rawValue = inputs[i].value;
            const trimmedValue = rawValue.trim();
            const normalized = trimmedValue.toLowerCase();
            if (seen.has(normalized)) {
                showValidationMessage("カテゴリー名が重複しています（「" + trimmedValue + "」）。");
                inputs[i].focus();
                return false;
            }
            seen.add(normalized);
        }

        return true;
    }

    function confirmCategoryChange() {
        if (!validateCategoryInputs()) {
            return false;
        }
        return confirm("カテゴリーの変更を保存しますか？");
    }
</script>

</body>
</html>
