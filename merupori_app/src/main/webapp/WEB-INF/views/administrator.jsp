
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="java.util.List"%>
<%@ page import="merupori.app.model.dto.Goods"%>
<%@ page import="merupori.app.model.dto.User"%>

<%
List<Goods> goodslist = (List<Goods>) request.getAttribute("list");
List<User> userlist = (List<User>) request.getAttribute("userlist");
%>



<!DOCTYPE html>
<html lang="ja" data-theme="dark">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Merpori | 管理者画面</title>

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

	<!-- 共通ヘッダー -->
	<header class="site-header">
		<div class="header-inner">

			<a href="<%=request.getContextPath()%>/MenuServlet" class="site-logo">
				<img src="<%=request.getContextPath()%>/images/logo2.png"
				alt="Merpori">
			</a>
			<nav class="header-nav">
				<a href="<%=request.getContextPath()%>/MenuServlet">メニュー</a> <a
					href="<%=request.getContextPath()%>/CategoryServlet"> カテゴリー編集 </a>
				<a href="${pageContext.request.contextPath}/LogoutServlet"
					class="logout-link" id="logoutButton"> ☽ログアウト </a>


			</nav>
			<button class="theme-toggle" id="themeToggle" type="button"
				aria-label="ライトモードとダークモードを切り替える" title="テーマ切り替え">
				<span aria-hidden="true">☀</span> <span class="toggle-divider"
					aria-hidden="true">|</span> <span aria-hidden="true">☾</span>
			</button>

		</div>
	</header>

	<main class="page-container admin-container">

		<!-- ページタイトル -->
		<div class="page-heading">
			<span class="admin-menu-icon">🌿</span>
			<h1>管理者画面</h1>
			<p class="heading-sub">商品やユーザーの情報を管理できます。</p>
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

			<a href="<%=request.getContextPath()%>/CategoryServlet"
				class="admin-category-button"> カテゴリーを編集する </a>

		</section>

		<!-- 商品・ユーザー管理 -->
		<section class="admin-panel">

			<div class="admin-panel-heading">
				<div>
					<h2>商品・ユーザー管理</h2>
					<p>削除する項目にチェックを入れてください。</p>
				</div>
			</div>

			<form action="<%=request.getContextPath()%>/AdmindeleteServlet"
				method="post" class="delete-form">

				<div class="admin-delete-toolbar">
					<p>選択した商品・ユーザーを削除します。</p>

					<button type="submit" class="admin-delete-button">削除する</button>
				</div>

				<%
				if (goodslist == null || goodslist.isEmpty()) {
				%>

				<div class="admin-empty-state">
					<div class="empty-icon">🌱</div>
					<h3>登録されている商品はありません</h3>
					<p>管理対象の商品が登録されると、ここに表示されます。</p>
				</div>

				<%
				} else {
				%>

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
								<th>カテゴリー</th>
								<th>ユーザー削除</th>
								<th>ユーザー</th>
								<th>状態</th>
							</tr>
						</thead>

						<tbody>
							<%
							for (Goods goods : goodslist) {
							%>
							<tr>
								<td><input type="checkbox" name="delete"
									value="<%=goods.getGoodsid()%>" class="row-checkbox"
									data-type="商品" data-name="<%=goods.getGoodsname()%>"
									aria-label="商品 <%=goods.getGoodsid()%> を削除"></td>

								<td><%=goods.getGoodsid()%></td>
								<td class="admin-goods-name"><%=goods.getGoodsname()%></td>
								<td><%=goods.getPrice()%>円</td>
								<td><%=goods.getRegisterdate()%></td>
								<td class="admin-goods-memo"><%=goods.getMemo()%></td>
								<td><%=goods.isStatus() ? "在庫有り" : "完売"%></td>
								<td><%=goods.getCategoryName()%></td>
								<td><input type="checkbox" name="deleteUser"
									value="<%=goods.getUserid()%>" class="row-checkbox"
									data-type="ユーザー" data-name="<%=goods.getUserName()%>"
									aria-label="ユーザー <%=goods.getUserid()%> を削除"></td>

								<td><%=goods.getUserName()%></td>
								<td><%=goods.getConditionName()%></td>
							</tr>
							<%
							}
							%>
						</tbody>

					</table>
				</div>

				<%
				}
				%>

			</form>

		</section>

		<section class="admin-panel">
			<div class="admin-panel-heading">
				<div>
					<h2>ユーザー管理</h2>
					<p>削除する項目にチェックを入れてください。</p>
				</div>
			</div>
			<form action="<%=request.getContextPath()%>/AdmindeleteServlet"
				method="post" class="delete-form">

				<div class="admin-delete-toolbar">


					<p>選択したユーザーを削除します。</p>

					<button type="submit" class="admin-delete-button">削除する</button>
				</div>

				<%
				if (userlist == null || userlist.isEmpty()) {
				%>

				<div class="admin-empty-state">
					<div class="empty-icon">🌱</div>
					<h3>登録されているユーザーはいません</h3>
					<p>管理対象のユーザーが登録されると、ここに表示されます。</p>
				</div>

				<%
				} else {
				%>

				<div class="admin-table-wrapper">
					<table class="admin-table">

						<thead>
							<tr>
								<th>ユーザー削除</th>
								<th>ユーザーID</th>
								<th>ユーザー名</th>
							</tr>
						</thead>

						<tbody>
							<%
							for (User user : userlist) {
							%>
							<tr>
								<td><input type="checkbox" name="deleteUser"
									value="<%=user.getUserId()%>" class="row-checkbox"
									data-type="ユーザー" data-name="<%=user.getUserName()%>"
									aria-label="ユーザー<%=user.getUserId()%>を削除"></td>

								<td><%=user.getUserId()%></td>
								<td class="admin-users-name"><%=user.getUserName()%></td>
							</tr>
							<%
							}
							%>
						</tbody>
					</table>
				</div>
				<%
				}
				%>


			</form>
		</section>
		<!-- メニューページへ戻る -->
		<%-- <div class="back-link">

			<a href="${pageContext.request.contextPath}/MenuServlet"> ←
				メニューへ戻る </a>

		</div> --%>

	</main>

	<footer class="site-footer">
		<p>© M E R P O R I</p>
	</footer>

	<!-- 管理者ログアウト確認ダイアログ -->
	<div class="logout-modal" id="logoutModal">
		<div class="logout-modal-content">

			<div class="logout-modal-icon">✧</div>

			<h2>管理画面を離れますか？</h2>

			<p>
				ログアウトすると、管理者セッションが終了します。<br> またのお越しをお待ちしております。
			</p>

			<div class="logout-modal-buttons">
				<button type="button" id="cancelLogout">キャンセル</button>

				<a href="${pageContext.request.contextPath}/LogoutServlet">
					ログアウト </a>
			</div>

		</div>
	</div>


	<div class="logout-modal" id="deleteModal">
		<div class="logout-modal-content">

			<div class="logout-modal-icon" id="deleteModalIcon">⚠</div>

			<h2 id="deleteModalTitle">本当に削除しますか？</h2>

			<p id="deleteModalMessage">
				選択した項目を削除します。<br> この操作は取り消せません。
			</p>

			<div class="logout-modal-buttons">
				<button type="button" id="cancelDelete">キャンセル</button>

				<button type="button" id="executeDelete" class="admin-delete-button">
					削除する</button>

			</div>
		</div>
	</div>

	<!-- JavaScript -->
	<script src="${pageContext.request.contextPath}/js/theme.js" defer></script>

	<script>
	document.addEventListener('DOMContentLoaded', () =>{
			const deleteForms = document.querySelectorAll('.delete-form');
			const deleteModal = document.getElementById('deleteModal');
			const deleteIcon = document.getElementById('deleteModalIcon');
			const deleteTitle = document.getElementById('deleteModalTitle');
			const deleteMessage = document.getElementById('deleteModalMessage');
			const cancelDeleteBtn = document.getElementById('cancelDelete');
			const executeDeleteBtn = document.getElementById('executeDelete');

			//商品・ユーザーフォームかユーザーフォームかをチェック
			let targetForm = null;

			deleteForms.forEach(form =>{
				form.addEventListener('submit', (e) =>{

					e.preventDefault();

					const checkedBoxes = form.querySelectorAll('.row-checkbox:checked');

					if(checkedBoxes.length === 0){
						targetForm = null;
						deleteIcon.textContent = '🌱';
						deleteTitle.textContent = '項目が選択されていません';
						deleteMessage.innerHTML = '削除する項目にチェックを入れてください。';

						//削除ボタンを隠し、キャンセルボタンを閉じるボタンに変更
						executeDeleteBtn.style.display = 'none';
						cancelDeleteBtn.textContent = '閉じる';

						deleteModal.classList.add('active', 'is-open', 'show');
						deleteModal.style.display = 'flex';
						return;
						}

					const seenItems = new Set();
					let listHtml = '<div style="padding: 10px; margin: 12px 0; max-height: 150px; overflow-y: auto; background: rgba(0, 0, 0, 0.25); border-radius: 6px; text-align: left; font-size: 12px;">';

					checkedBoxes.forEach(box => {
						const type = box.dataset.type;
						const id = box.value;
						const name = box.dataset.name;

						// 同じ種別・同じIDがすでにあればスキップ（重複まとめ）
						const uniqueKey = type + '-' + id;
						if (seenItems.has(uniqueKey)) {
							return;
						}
						seenItems.add(uniqueKey);

						const safeName = (name || '名称なし').replace(/</g, '&lt;').replace(/>/g, '&gt;');
						listHtml += '<div style="padding: 4px 0; border-bottom: 1px solid rgba(218, 185, 119, 0.2);">・【' + type + '】ID: <strong>' + id + '</strong> / ' + safeName + '</div>';
					});
					listHtml += '</div>';

						//削除ダイアログ
						targetForm = form;
						deleteIcon.textContent = '⚠';
						deleteTitle.textContent = '本当に削除しますか？';
						deleteMessage.innerHTML =
							 '選択した項目を削除します。<br>' + 
							 listHtml +
							 'この操作は取り消せません。';


						//隠した削除ボタンの表示、閉じるにしたキャンセルボタンをもとに戻す
						executeDeleteBtn.style.display = 'inline-block';
						cancelDeleteBtn.textContent = 'キャンセル';

						deleteModal.classList.add('active','is-open','show');
						deleteModal.style.display = 'flex';
					
					});
				});
			//キャンセルボタンが押されたとき
			cancelDeleteBtn.addEventListener('click',() => {
				deleteModal.classList.remove('active','is-open','show');
				deleteModal.style.display ='none';
				targetForm = null;
				});
			//削除ボタンが押されたとき
			executeDeleteBtn.addEventListener('click',() =>{
				if(targetForm){
					targetForm.submit();
					}
				});

		});
	</script>



</body>
</html>
