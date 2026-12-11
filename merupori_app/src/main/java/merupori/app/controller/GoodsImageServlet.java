
package merupori.app.controller;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import merupori.app.model.dao.SGoodsDAO;
import merupori.app.model.dto.Goods;

@WebServlet("/GoodsImageServlet")
public class GoodsImageServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String goodsid = request.getParameter("goodsid");

        // 商品IDチェック
        if (goodsid == null || !goodsid.matches("G\\d{4}")) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST);
            return;
        }

        try {
            SGoodsDAO dao = new SGoodsDAO();

            // 商品情報を取得
            Goods goods = dao.getGoodsById(goodsid);

            if (goods == null
                    || goods.getImageData() == null
                    || goods.getImageData().length == 0) {

                response.sendError(HttpServletResponse.SC_NOT_FOUND);
                return;
            }

            byte[] imageData = goods.getImageData();
            String imageType = goods.getImageType();

            // 画像形式チェック
            if (!"image/jpeg".equals(imageType)
                    && !"image/png".equals(imageType)
                    && !"image/gif".equals(imageType)) {

                response.sendError(
                    HttpServletResponse.SC_UNSUPPORTED_MEDIA_TYPE);
                return;
            }

            // 画像を返却
            response.setContentType(imageType);
            response.setHeader(
                "X-Content-Type-Options", "nosniff");

            response.setContentLength(imageData.length);

            response.getOutputStream().write(imageData);

        } catch (Exception e) {
            throw new ServletException(
                "商品画像の取得に失敗しました。", e);
        }
    }
}
