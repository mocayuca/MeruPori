
<%@ page contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>
<%@ page import="merupori.app.model.dto.Goods" %>

<%
    Goods goods = (Goods) request.getAttribute("goods");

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
<title>商品編集</title>

<style>
body {
    font-family: sans-serif;
    max-width: 650px;
    margin: 40px auto;
    padding: 20px;
    background: #f5f5f5;
}

h1 {
    text-align: center;
}

.form-area {
    background: white;
    padding: 25px;
    border-radius: 10px;
}

label {
    display: block;
    margin-top: 18px;
    font-weight: bold;
}

input, textarea, select {
    width: 100%;
    padding: 10px;
    margin-top: 6px;
    box-sizing: border-box;
}

textarea {
    height: 120px;
}

button {
    width: 100%;
    margin-top: 25px;
    padding: 12px;
    background: #4caf50;
    color: white;
    border: none;
    cursor: pointer;
}

.error {
    color: red;
}

.product-image {
    max-width: 250px;
    display: block;
    margin-top: 10px;
}
</style>
</head>

<body>

<h1>商品編集</h1>

<div class="form-area">

<p class="error">${error}</p>

<% if (goods != null) { %>

<form action="${pageContext.request.contextPath}/GoodsUpdaterServlet"
      method="post"
      enctype="multipart/form-data">

    <input type="hidden" name="goodsid"
           value="<%= goods.getGoodsid() %>">

    <label>商品画像</label>

    <% if (goods.getImageData() != null) { %>
        <img class="product-image"
             src="${pageContext.request.contextPath}/GoodsImageServlet?goodsid=<%= goods.getGoodsid() %>"
             alt="現在の商品画像">
    <% } %>

    <input type="file" name="image"
           accept="image/jpeg,image/png,image/gif">

    <label>商品名</label>
    <input type="text" name="goodsname"
           maxlength="100"
           value="<%= goods.getGoodsname() %>"
           required>

    <label>商品価格（円）</label>
    <input type="number" name="price"
           min="1" step="1"
           value="<%= goods.getPrice() %>"
           required>

    <label>カテゴリー</label>
    <select name="categoryid" required>
        <option value="">選択してください</option>

        <% if (categoryList != null) {
            for (Map<String, String> item : categoryList) { %>

            <option value="<%= item.get("id") %>"
                <%= item.get("id").equals(goods.getCategoryid())
                    ? "selected" : "" %>>
                <%= item.get("name") %>
            </option>

        <% }
        } %>
    </select>

    <label>商品説明</label>
    <textarea name="memo"
              maxlength="1000"
              required><%= goods.getMemo() == null ? "" : goods.getMemo() %></textarea>

    <label>商品状態</label>
    <select name="conditionid" required>
        <option value="">選択してください</option>

        <% if (conditionList != null) {
            for (Map<String, String> item : conditionList) { %>

            <option value="<%= item.get("id") %>"
                <%= item.get("id").equals(goods.getConditionid())
                    ? "selected" : "" %>>
                <%= item.get("name") %>
            </option>

        <% }
        } %>
    </select>

    <label>配達方法</label>
    <select name="deriveryid" required>
        <option value="">選択してください</option>

        <% if (deliveryList != null) {
            for (Map<String, String> item : deliveryList) { %>

            <option value="<%= item.get("id") %>"
                <%= item.get("id").equals(goods.getDeriveryid())
                    ? "selected" : "" %>>
                <%= item.get("name") %>
            </option>

        <% }
        } %>
    </select>

    <button type="submit">商品を更新する</button>

</form>

<% } else { %>

<p>商品情報が取得できませんでした。</p>

<% } %>

<p>
    <a href="${pageContext.request.contextPath}/GoodsListServlet">
        商品一覧に戻る
    </a>
</p>

</div>

</body>
</html>
