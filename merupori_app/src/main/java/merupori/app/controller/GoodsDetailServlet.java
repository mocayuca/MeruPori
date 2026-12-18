
package merupori.app.controller;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import merupori.app.model.dao.GoodsDao;
import merupori.app.model.dto.Goods;

@WebServlet("/GoodsDetailServlet")
public class GoodsDetailServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String goodsid = request.getParameter("goodsid");

        if (goodsid == null || goodsid.isEmpty()) {
            response.sendError(
                HttpServletResponse.SC_BAD_REQUEST,
                "商品IDが指定されていません。"
            );
            return;
        }

        try {
            GoodsDao dao = new GoodsDao();

            // 商品IDから商品情報を取得
            Goods goods = dao.findById(goodsid);

            if (goods == null) {
                response.sendError(
                    HttpServletResponse.SC_NOT_FOUND,
                    "商品が見つかりません。"
                );
                return;
            }

            request.setAttribute("goods", goods);

            request.getRequestDispatcher(
                "/WEB-INF/views/goodsdetail.jsp"
            ).forward(request, response);

        } catch (Exception e) {
            throw new ServletException(
                "商品詳細情報の取得に失敗しました。", e
            );
        }
    }
}
