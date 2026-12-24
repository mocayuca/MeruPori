<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="java.util.List"%>
<%@ page import="merupori.app.model.dto.Category"%>

<!DOCTYPE html>
<html lang="ja" data-theme="dark">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Merpori | カテゴリー編集</title>

<!-- Google Fonts：Kaisei Opti -->
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link
	href="https://fonts.googleapis.com/css2?family=Kaisei+Opti&display=swap"
	rel="stylesheet">

<!-- 共通CSS -->
<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
	<header class="site-header">
		<div class="header-inner">
			<a href="<%=request.getContextPath()%>/MenuServlet" class="site-logo">
				<img src="<%=request.getContextPath()%>/images/logo2.png"
				alt="Merpori">
			</a>

			<nav class="header-nav">
				<a href="<%=request.getContextPath()%>/MenuServlet">メニュー</a> <a
					href="<%=request.getContextPath()%>/AdminServlet">管理者画面</a>
			</nav>
			<button class="theme-toggle" id="themeToggle" type="button"
				aria-label="ライトモードとダークモードを切り替える" title="テーマ切り替え">
				<span aria-hidden="true">☀</span> <span class="toggle-divider"
					aria-hidden="true">|</span> <span aria-hidden="true">☾</span>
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

			<form id="categoryEditForm"
				action="<%=request.getContextPath()%>/EditCategoryServlet"
				method="POST">

				<%
				List<Category> categoryList = (List<Category>) request.getAttribute("list");

				if (categoryList != null && !categoryList.isEmpty()) {
				%>

				<div id="validationMessage" role="alert" aria-live="polite"
					style="display: none; color: #ff6b6b; margin-bottom: 12px;"></div>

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
								<td class="category-id"><span>#</span><%=c.getCategoryId()%>
									<input type="hidden" name="categoryId"
									value="<%=c.getCategoryId()%>"></td>

								<td><input type="text" class="category-name-input"
									name="categoryName" value="<%=c.getCategoryName()%>"
									pattern=".{1,50}"
									oninvalid="this.setCustomValidity('1～50文字以下にしてください。')"
									oninput="this.setCustomValidity('')" required>
									<p class="row-error-message"
										style="display: none; color: #ff6b6b; font-size: 0.85rem; margin: 4px 0 0;"></p>
								</td>
							</tr>
							<%
							}
							%>
						</tbody>
					</table>
				</div>

				<div class="category-edit-actions">
					<%-- <a href="<%=request.getContextPath()%>/CategoryServlet"
						class="back-button"> 戻る </a> --%>

					<button type="submit" class="category-save-button">✦
						変更を保存する</button>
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

			<a href="${pageContext.request.contextPath}/AdminServlet"> ←
				管理者画面へ戻る </a>

		</div>
	</main>

	<footer class="site-footer">
		<p>© M E R P O R I</p>
	</footer>

	<div class="logout-modal" id="confirmCategoryModal">
		<div class="logout-modal-content">
			<div class="logout-modal-icon">✦</div>
			<h2>カテゴリー名を変更しますか？</h2>
			<div id="confirmCategoryMessage"></div>
			<div class="logout-modal-buttons">
				<button type="button" id="cancelCategorySave">
					キャンセル
					</button>
					<button type="button" id="executeCategorySave"
						class="category-save-button">✦ 変更する</button>
			</div>
		</div>
	</div>

	<!-- JavaScript -->
	<script src="${pageContext.request.contextPath}/js/theme.js" defer></script>
	<script>

	document.addEventListener('DOMContentLoaded', () => {
	    const form = document.getElementById('categoryEditForm');
	    if (!form) return;

	    const modal = document.getElementById('confirmCategoryModal');
	    const modalMessage = document.getElementById('confirmCategoryMessage');
	    const cancelBtn = document.getElementById('cancelCategorySave');
	    const executeBtn = document.getElementById('executeCategorySave');

	    // 記号（< や >）が入力されても確認画面が崩れないようにする変換機能
	    const escapeHtml = (str) => {
	        return str
	            .replace(/&/g, '&amp;')
	            .replace(/</g, '&lt;')
	            .replace(/>/g, '&gt;')
	            .replace(/"/g, '&quot;');
	    };

form.addEventListener('submit', (e) =>{
	e.preventDefault();	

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
    if (hasBlank) return ;


    // 1. 全行の現在の入力値を配列に集める
    const allNames = inputs.map(input => input.value.trim());

    let firstDuplicateInput = null; // エラーを出す対象のinput要素
    const changedItemsHtml = []; //HTMLタグの配列

    // 2. 各行をチェック
    inputs.forEach(input => {
        // 前回のエラー表示・赤枠をリセット
        input.setCustomValidity("");
        input.style.borderColor = "";
        const rowError = input.parentElement.querySelector(".row-error-message");
        if (rowError) {
            rowError.style.display = "none";
            rowError.textContent = "";
        }

        const before = input.defaultValue.trim();
        const after = input.value.trim();

        // 同じ名前がリスト全体に2個以上あるか数える
        const count = allNames.filter(name => name === after).length;

        // 重複していて、かつ「この行が新しく編集された行」なら毎回エラーにする
        if (count >= 2 && before !== after ) {
            input.style.borderColor = "#ff6b6b";
            if(rowError){
				rowError.textContent = "「" + after + "」は他のカテゴリーと重複しています。";
				rowError.style.display = "block";
                }

            //1つ目のエラーをカーソル移動用に記憶
            if(!firstDuplicateInput){
            firstDuplicateInput = input;
        }
        }

        // 新旧の比較
        if (before !== after) {
            const row = input.closest('tr');
            const idHidden = row ? row.querySelector('input[name="categoryId"]') : null;
            const idText = idHidden ? '#' + idHidden.value + ' ' : '';

            changedItemsHtml.push(
                '<div style="padding: 4px 0; border-bottom: 1px solid rgba(218, 185, 119, 0.2);">' +
                '・<strong>' + escapeHtml(idText) + '</strong>' +
                escapeHtml(before) + ' → <strong>' + escapeHtml(after) + '</strong>' +
                '</div>'
            );
        }
    });

    // 複数の重複エラー時にカーソルを一つ目に合わせる
    if (firstDuplicateInput) {
        validationMessage.style.display = "none";
        firstDuplicateInput.focus();
        return ;
}

    // 変更なしエラー
    if (changedItemsHtml.length === 0) {
        validationMessage.textContent = "変更されたカテゴリーがありません。";
        validationMessage.style.display = "block";
        return;
    }

    validationMessage.style.display = "none";

    // 確認ダイアログを表示
    const listBoxHtml =
        '<div style="padding: 10px; margin: 12px 0; max-height: 150px; overflow-y: auto; background: rgba(0, 0, 0, 0.25); border-radius: 6px; text-align: left; font-size: 12px;">' +
        changedItemsHtml.join('') +
        '</div>';

    modalMessage.innerHTML =
        '<p>以下の内容でカテゴリーを更新します。</p>' +
        listBoxHtml;

    modal.classList.add('active', 'is-open', 'show');
    modal.style.display = 'flex';
});

// 【変更⑦：追加】モーダル内の「キャンセル」ボタンが押されたときの動き
cancelBtn.addEventListener('click', () => {
    modal.classList.remove('active', 'is-open', 'show');
    modal.style.display = 'none';
});

// 【変更⑧：追加】モーダル内の「✦ 更新する」ボタンが押されたときの動き
executeBtn.addEventListener('click', () => {
    form.submit(); // ここで初めてサーバーへ送信する
});
});
</script>

</body>
</html>
