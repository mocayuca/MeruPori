<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List"%>
<%@ page import="merupori.app.model.dto.Goods"%>

<!DOCTYPE html>
<html lang="ja">
<head>
<meta charset="UTF-8">
<title>商品一覧</title>

<style>
body {
	font-family: sans-serif;
	margin: 30px;
	background: #f5f5f5;
}

h1 {
	text-align: center;
}

.top {
	text-align: right;
	margin-bottom: 20px;
}

.product {
	background: white;
	padding: 20px;
	margin-bottom: 20px;
	border-radius: 10px;
	border: 1px solid #ccc;
}

.product img {
	width: 150px;
	height: 150px;
	object-fit: contain;
}

.info {
	line-height: 1.7;
	overflow-wrap: anywhere;
}

.label {
	font-weight: bold;
}

.sold {
	color: red;
	font-weight: bold;
}

.available {
	color: green;
	font-weight: bold;
}

button {
	padding: 8px 15px;
	margin: 5px;
	cursor: pointer;
}
</style>
</head>

<body>

	<h1>商品一覧</h1>
	
	<div class="display-switch">

    <a href="${pageContext.request.contextPath}/GoodsListServlet?mode=all">
        すべての商品
    </a>

    <a href="${pageContext.request.contextPath}/GoodsListServlet?mode=mine">
        自分の商品
    </a>

</div>

	<div class="top">
		<a href="<%=request.getContextPath()%>/ProductRegisterServlet">
			<button type="button">商品を出品する</button>
		</a>
		<a href="<%=request.getContextPath()%>/SearchServlet">
			<button type="button">メニューに戻る</button>
		</a>
	</div>

	<%
	List<Goods> goodsList = (List<Goods>) request.getAttribute("goodsList");

	String userid = (String) session.getAttribute("userid");

	if (goodsList == null || goodsList.isEmpty()) {
	%>

	<p>現在、登録されている商品はありません。</p>

	<%
	} else {
	for (Goods goods : goodsList) {
	%>

	<div class="product">

		<h2><%=goods.getGoodsname()%></h2>

		<%
		if (goods.getImageData() != null) {
		%>
		<img
			src="<%=request.getContextPath()%>/GoodsImageServlet?goodsid=<%=goods.getGoodsid()%>"
			alt="商品画像">
		<%
		}
		%>

		<div class="info">

			<p>
				<span class="label">商品ID：</span>
				<%=goods.getGoodsid()%></p>

			<p>
				<span class="label">商品名：</span>
				<%=goods.getGoodsname()%></p>

			<p>
				<span class="label">価格：</span>
				<%=goods.getPrice()%>円
			</p>

			<p>
				<span class="label">登録日時：</span>
				<%=goods.getRegisterdate()%></p>

			<p>
				<span class="label">商品説明：</span>
				<%=goods.getMemo()%></p>

			<p>
				<span class="label">公開状態：</span>
				<%
				if (goods.isStatus()) {
				%>
				<span class="available">在庫あり</span>
				<%
				} else {
				%>
				<span class="sold">完売</span>
				<%
				}
				%>
			</p>

			<p>
				カテゴリー：
				<%=goods.getCategoryName()%>
			</p>

			<p>
				<span class="label">ユーザーID：</span>
				<%=goods.getUserid()%></p>

			<p>
				商品状態：
				<%=goods.getConditionName()%>
			</p>

			<p>
				配送方法：
				<%=goods.getDeliveryName()%>
			</p>
			<p>
    		<span class="label">購入日時：</span>
   			<%=goods.getBuyDate() != null
      		  ? goods.getBuyDate()
       		 : "未購入"%>
			</p>

<p>
    <span class="label">受取場所：</span>
    <%=goods.getPickup_point() != null
        ? goods.getPickup_point()
        : "未設定"%>
</p>
		

		</div>

		<%
		if (userid != null
				&& userid.equals(goods.getUserid())
				&& goods.isStatus()) {
		%>

		<a
			href="<%=request.getContextPath()%>/GoodsUpdaterServlet?goodsid=<%=java.net.URLEncoder.encode(goods.getGoodsid(), "UTF-8")%>">
			<button type="button">編集</button>
		</a>

		<form action="<%=request.getContextPath()%>/GoodsDeleterServlet"
			method="post" style="display: inline;"
			onsubmit="return confirm('この商品を削除しますか？');">

			<input type="hidden" name="goodsid" value="<%=goods.getGoodsid()%>">

			<button type="submit">削除</button>
		</form>

		<%
		}
		%>

	</div>

	<%
	}
	}
	%>

</body>
</html>
