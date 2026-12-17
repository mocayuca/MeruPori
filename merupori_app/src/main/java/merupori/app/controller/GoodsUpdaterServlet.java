
package merupori.app.controller;

import java.io.IOException;
import java.io.InputStream;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import jakarta.servlet.http.Part;

import merupori.app.model.dao.SGoodsDAO;
import merupori.app.model.dto.Goods;

@WebServlet("/GoodsUpdaterServlet")
@MultipartConfig(
    maxFileSize = 5242880,
    maxRequestSize = 6291456
)
public class GoodsUpdaterServlet extends HttpServlet {

	// カテゴリーIDチェック（0～9）
	private boolean validCategory(String id) {
	    return id != null && id.matches("[0-9]");
	}

	// 商品状態チェック（C0000～C0004）
	private boolean validCondition(String id) {
	    return id != null && id.matches("C000[0-4]");
	}

	// 配送方法チェック
	private boolean validDelivery(String id) {
	    return "D0001".equals(id) || "D0002".equals(id);
	    }

    // マスターリストを設定
    private void setMasterList(
            HttpServletRequest request,
            SGoodsDAO dao) throws Exception {

        request.setAttribute(
            "categoryList", dao.getCategoryList());

        request.setAttribute(
            "conditionList", dao.getConditionList());

        request.setAttribute(
            "deliveryList", dao.getDeliveryList());
    }

    // 編集画面表示
    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null
                || session.getAttribute("userid") == null) {

            response.sendRedirect(
                request.getContextPath() + "/LoginServlet");
            return;
        }

        String userid =
            (String) session.getAttribute("userid");

        String goodsid = request.getParameter("goodsid");

        if (goodsid == null || !goodsid.matches("G\\d{4}")) {
            response.sendError(
                HttpServletResponse.SC_BAD_REQUEST);
            return;
        }

        try {
            SGoodsDAO dao = new SGoodsDAO();

            Goods goods = dao.getGoodsById(goodsid);

            if (goods == null
                    || !userid.equals(goods.getUserid())) {

                response.sendError(
                    HttpServletResponse.SC_NOT_FOUND);
                return;
            }

            if (!goods.isStatus()) {
                response.sendError(
                    HttpServletResponse.SC_FORBIDDEN);
                return;
            }

            request.setAttribute("goods", goods);

            setMasterList(request, dao);

            request.getRequestDispatcher(
                "/WEB-INF/views/goodsUpdate.jsp"
            ).forward(request, response);

        } catch (Exception e) {
            throw new ServletException(
                "商品情報の取得に失敗しました。", e);
        }
    }

    // 商品更新処理
    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        HttpSession session = request.getSession(false);

        if (session == null
                || session.getAttribute("userid") == null) {

            response.sendRedirect(
                request.getContextPath() + "/LoginServlet");
            return;
        }

        String userid =
            (String) session.getAttribute("userid");

        String goodsid =
            request.getParameter("goodsid");

        String goodsname =
            request.getParameter("goodsname");

        String priceText =
            request.getParameter("price");

        String memo =
            request.getParameter("memo");

        String categoryidText =
            request.getParameter("categoryid");

        String conditionid =
            request.getParameter("conditionid");

        String deriveryid =
            request.getParameter("deriveryid");

        if (goodsid == null || !goodsid.matches("G\\d{4}")) {
            response.sendError(
                HttpServletResponse.SC_BAD_REQUEST);
            return;
        }

        try {
            SGoodsDAO dao = new SGoodsDAO();

            Goods existing = dao.getGoodsById(goodsid);

            if (existing == null
                    || !userid.equals(existing.getUserid())) {

                response.sendError(
                    HttpServletResponse.SC_NOT_FOUND);
                return;
            }

            if (!existing.isStatus()) {
                response.sendError(
                    HttpServletResponse.SC_FORBIDDEN);
                return;
            }

            // 入力チェック
            if (goodsname == null
                    || goodsname.isBlank()
                    || goodsname.length() > 100
                    || priceText == null
                    || priceText.isBlank()
                    || memo == null
                    || memo.isBlank()
                    || memo.length() > 1000
                    || !validCategory(categoryidText)
                    || !validCondition(conditionid)
                    || !validDelivery(deriveryid)) {

                forwardError(
                    request, response, dao, existing,
                    "すべての項目を正しく入力してください。");
                return;
            }
            
         // 入力チェック
            if (goodsname == null
                    || goodsname.isBlank()
                    || goodsname.length() > 100) {

                forwardError(request, response, dao, existing,
                        "商品名を正しく入力してください。");
                return;
            }

            if (priceText == null || priceText.isBlank()) {

                forwardError(request, response, dao, existing,
                        "価格を入力してください。");
                return;
            }

            if (memo == null || memo.isBlank()
                    || memo.length() > 1000) {

                forwardError(request, response, dao, existing,
                        "商品説明を正しく入力してください。");
                return;
            }

            if (!validCategory(categoryidText)) {

                forwardError(request, response, dao, existing,
                        "カテゴリーを正しく選択してください。");
                return;
            }

            if (!validCondition(conditionid)) {

                forwardError(request, response, dao, existing,
                        "商品状態を正しく選択してください。");
                return;
            }

            if (!validDelivery(deriveryid)) {

                forwardError(request, response, dao, existing,
                        "配送方法を正しく選択してください。");
                return;
            }

         // 価格チェック（1～2,147,483,647）
            int price;

            try {
                price = Integer.parseInt(priceText);

                if (price < 1 || price > Integer.MAX_VALUE) {
                    throw new NumberFormatException();
                }

            } catch (NumberFormatException e) {

                forwardError(
                    request, response, dao, existing,
                    "価格は1～2,147,483,647の整数で入力してください。");
                return;
            }

            // カテゴリーIDをint型に変換
            int categoryid;

            try {
                categoryid = Integer.parseInt(categoryidText);

            } catch (NumberFormatException e) {

                forwardError(
                    request, response, dao, existing,
                    "カテゴリーを正しく選択してください。");
                return;
            }

            // 元の画像を取得
            byte[] imageData = existing.getImageData();
            String imageType = existing.getImageType();

            Part imagePart = request.getPart("image");

            // 新しい画像が選択された場合のみ変更
            if (imagePart != null && imagePart.getSize() > 0) {

                imageType = imagePart.getContentType();

                if (!"image/jpeg".equals(imageType)
                        && !"image/png".equals(imageType)
                        && !"image/gif".equals(imageType)) {

                    forwardError(
                        request, response, dao, existing,
                        "画像形式はJPEG、PNG、GIFのみ対応しています。");
                    return;
                }

                try (InputStream input =
                        imagePart.getInputStream()) {

                    imageData = input.readAllBytes();
                }
            }

            // 商品更新
            boolean result = dao.updateGoods(
                goodsid,
                userid,
                goodsname,
                price,
                memo,
                categoryid,
                conditionid,
                deriveryid,
                imageData,
                imageType
            );

            if (result) {

                response.sendRedirect(
                    request.getContextPath()
                    + "/GoodsListServlet");

            } else {

                forwardError(
                    request, response, dao, existing,
                    "商品を更新できませんでした。");
            }

        } catch (Exception e) {

            throw new ServletException(
                "商品更新処理に失敗しました。", e);
        }
    }

    // エラー時に編集画面へ戻す
    private void forwardError(
            HttpServletRequest request,
            HttpServletResponse response,
            SGoodsDAO dao,
            Goods goods,
            String message)
            throws Exception {

        request.setAttribute("error", message);
        request.setAttribute("goods", goods);

        setMasterList(request, dao);

        request.getRequestDispatcher(
            "/WEB-INF/views/goodsUpdate.jsp"
        ).forward(request, response);
    }
}
