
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

@WebServlet("/ProductRegisterServlet")
@MultipartConfig(
    maxFileSize = 5242880,
    maxRequestSize = 6291456
)
public class ProductRegisterServlet extends HttpServlet {

    // カテゴリーIDチェック（0～9）
    private boolean validCategory(String id) {
        return id != null && id.matches("[0-9]");
    }

    // 商品状態チェック（C0000～C0006）
    private boolean validCondition(String id) {
        return id != null && id.matches("C000[0-6]");
    }

    // 配送方法チェック（D0000～D0008）
    private boolean validDelivery(String id) {
        return id != null && id.matches("D000[0-8]");
    }

    // マスター情報をJSPに渡す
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

    // 商品登録画面表示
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

        try {

            SGoodsDAO dao = new SGoodsDAO();

            setMasterList(request, dao);

            request.getRequestDispatcher(
                "/WEB-INF/views/productRegister.jsp"
            ).forward(request, response);

        } catch (Exception e) {

            throw new ServletException(
                "商品登録画面の表示に失敗しました。", e);
        }
    }

    // 商品登録処理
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

        try {

            SGoodsDAO dao = new SGoodsDAO();

            // 商品名チェック
            if (goodsname == null
                    || goodsname.isBlank()
                    || goodsname.length() > 100) {

                forwardError(request, response, dao,
                        "商品名を正しく入力してください。");
                return;
            }

            // 価格入力チェック
            if (priceText == null || priceText.isBlank()) {

                forwardError(request, response, dao,
                        "価格を入力してください。");
                return;
            }

            // 商品説明チェック
            if (memo == null || memo.isBlank()
                    || memo.length() > 1000) {

                forwardError(request, response, dao,
                        "商品説明を正しく入力してください。");
                return;
            }

            // カテゴリーチェック
            if (!validCategory(categoryidText)) {

                forwardError(request, response, dao,
                        "カテゴリーを正しく選択してください。");
                return;
            }

            // 商品状態チェック
            if (!validCondition(conditionid)) {

                forwardError(request, response, dao,
                        "商品状態を正しく選択してください。");
                return;
            }

            // 配送方法チェック
            if (!validDelivery(deriveryid)) {

                forwardError(request, response, dao,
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

                forwardError(request, response, dao,
                        "価格は1～2,147,483,647の整数で入力してください。");
                return;
            }

            // カテゴリーIDをint型に変換
            int categoryid;

            try {

                categoryid = Integer.parseInt(categoryidText);

            } catch (NumberFormatException e) {

                forwardError(request, response, dao,
                        "カテゴリーを正しく選択してください。");
                return;
            }

            // 商品画像取得（任意）
            Part imagePart = request.getPart("image");

            byte[] imageData = null;
            String imageType = null;

            // 画像が選択されている場合のみ処理
            if (imagePart != null && imagePart.getSize() > 0) {

                imageType = imagePart.getContentType();

                // 画像形式チェック
                if (!"image/jpeg".equals(imageType)
                        && !"image/png".equals(imageType)
                        && !"image/gif".equals(imageType)) {

                    forwardError(request, response, dao,
                            "画像形式はJPEG、PNG、GIFのみ対応しています。");
                    return;
                }

                // 画像データ取得
                try (InputStream input =
                        imagePart.getInputStream()) {

                    imageData = input.readAllBytes();
                }
            }

            // Goodsオブジェクト作成
            Goods goods = new Goods();

            goods.setGoodsname(goodsname);
            goods.setPrice(price);
            goods.setMemo(memo);
            goods.setStatus(true);

            goods.setCategoryid(categoryid);
            goods.setUserid(userid);
            goods.setConditionid(conditionid);
            goods.setDeliveryid(deriveryid);

            goods.setImageData(imageData);
            goods.setImageType(imageType);

            // 商品登録
            boolean result = dao.insertGoods(goods);

            if (result) {

                response.sendRedirect(
                    request.getContextPath()
                    + "/GoodsListServlet");

            } else {

                forwardError(request, response, dao,
                        "商品登録に失敗しました。");
            }

        } catch (Exception e) {

            throw new ServletException(
                "商品登録処理中にエラーが発生しました。", e);
        }
    }

    // エラー時に登録画面へ戻す
    private void forwardError(
            HttpServletRequest request,
            HttpServletResponse response,
            SGoodsDAO dao,
            String message)
            throws Exception {

        request.setAttribute("error", message);

        setMasterList(request, dao);

        request.getRequestDispatcher(
            "/WEB-INF/views/productRegister.jsp"
        ).forward(request, response);
    }
}
