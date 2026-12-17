
<%@ page contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>

<%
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
<title>商品登録</title>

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
    resize: vertical;
}

button {
    width: 100%;
    margin-top: 25px;
    padding: 12px;
    background: #4caf50;
    color: white;
    border: none;
    cursor: pointer;
    border-radius: 5px;
}

.top {
    text-align: right;
    margin-bottom: 20px;
}

.back {
    display: block;
    text-align: center;
    margin-top: 20px;
}

.error {
    color: red;
    font-weight: bold;
}
</style>
</head>

<body>

<h1>商品登録</h1>

<div class="top">
    <a href="<%=request.getContextPath()%>/SearchServlet">
        <button type="button">メニューに戻る</button>
    </a>
</div>

<div class="form-area">

<p class="error">
    ${error}
</p>

<form action="${pageContext.request.contextPath}/ProductRegisterServlet"
      method="post"
      enctype="multipart/form-data">

    <!-- 商品画像 -->
    <label>商品画像</label>
    <input type="file"
           name="image"
           accept="image/jpeg,image/png,image/gif"
           >

    <!-- 商品名 -->
    <label>商品名</label>
    <input type="text"
           name="goodsname"
           maxlength="100"
           required>

    <!-- 商品価格 -->
    <label>商品価格（円）</label>
    <input type="number"
           name="price"
           min="1"
           max="2147483647"
           step="1"
           required>

    <!-- カテゴリー -->
    <label>カテゴリー</label>
    <select name="categoryid" required>
        <option value="">選択してください</option>

        <% if (categoryList != null) {
            for (Map<String, String> item : categoryList) { %>

            <option value="<%= item.get("id") %>">
                <%= item.get("name") %>
            </option>

        <%  }
        } %>
    </select>

    <!-- 商品説明 -->
    <label>商品説明</label>
    <textarea name="memo"
              maxlength="1000"
              placeholder="商品の説明を入力してください"
              required></textarea>

    <!-- 商品状態 -->
    <label>商品状態</label>
    <select name="conditionid" required>
        <option value="">選択してください</option>

        <% if (conditionList != null) {
            for (Map<String, String> item : conditionList) { %>

            <option value="<%= item.get("id") %>">
                <%= item.get("name") %>
            </option>

        <%  }
        } %>
    </select>

    <!-- 配達方法 -->
    <label>配達方法</label>
    <select name="deriveryid" required>
        <option value="">選択してください</option>

        <% if (deliveryList != null) {
            for (Map<String, String> item : deliveryList) { %>

            <option value="<%= item.get("id") %>">
                <%= item.get("name") %>
            </option>

        <%  }
        } %>
    </select>

    <!-- 出品ボタン -->
    <button type="submit">
        商品を出品する
    </button>

</form>

<!-- 戻るボタン -->
<a class="back"
   href="${pageContext.request.contextPath}/GoodsListServlet">
    戻る
</a>

</div>

</body>
</html>
