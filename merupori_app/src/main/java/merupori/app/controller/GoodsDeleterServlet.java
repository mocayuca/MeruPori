
package merupori.app.controller;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import merupori.app.model.dao.SGoodsDAO;
import merupori.app.model.dto.Goods;

@WebServlet("/GoodsDeleterServlet")
public class GoodsDeleterServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("userid") == null) {
            response.sendRedirect(
                request.getContextPath() + "/LoginServlet");
            return;
        }

        String userid = (String) session.getAttribute("userid");
        String goodsid = request.getParameter("goodsid");

        if (goodsid == null || !goodsid.matches("G\\d{4}")) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST);
            return;
        }

        try {
            SGoodsDAO dao = new SGoodsDAO();

            Goods goods = dao.getGoodsById(goodsid);

            if (goods == null || !userid.equals(goods.getUserid())) {
                response.sendError(HttpServletResponse.SC_NOT_FOUND);
                return;
            }

            if (!goods.isStatus()) {
                response.sendError(HttpServletResponse.SC_FORBIDDEN);
                return;
            }

            boolean result = dao.deleteGoods(goodsid, userid);

            if (result) {
                response.sendRedirect(
                    request.getContextPath() + "/GoodsListServlet");
            } else {
                response.sendRedirect(
                    request.getContextPath()
                    + "/GoodsListServlet?error=delete");
            }

        } catch (Exception e) {
            throw new ServletException(
                "商品削除処理に失敗しました。", e);
        }
    }
}
