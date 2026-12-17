
package merupori.app.controller;

import java.io.IOException;
import java.util.List;
import java.util.Map;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import merupori.app.model.dao.SGoodsDAO;
import merupori.app.model.dto.Goods;

@WebServlet("/GoodsListServlet")
public class GoodsListServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        try {
            HttpSession session = request.getSession(false);

            if (session == null || session.getAttribute("userid") == null) {
                response.sendRedirect(
                    request.getContextPath() + "/LoginServlet");
                return;
            }

            // ログイン中のユーザーID
            String userid = (String) session.getAttribute("userid");

            // 表示モード取得（初期値はすべての商品）
            String mode = request.getParameter("mode");

            if (!"mine".equals(mode)) {
                mode = "all";
            }

            SGoodsDAO dao = new SGoodsDAO();

            List<Goods> goodsList;

            // 表示切り替え
            if ("mine".equals(mode)) {
                goodsList = dao.getGoodsListByUserId(userid);
            } else {
                goodsList = dao.getGoodsList();
            }

            // マスター情報取得
            List<Map<String, String>> categoryList =
                dao.getCategoryList();

            List<Map<String, String>> conditionList =
                dao.getConditionList();

            List<Map<String, String>> deliveryList =
                dao.getDeliveryList();

            request.setAttribute("goodsList", goodsList);
            request.setAttribute("categoryList", categoryList);
            request.setAttribute("conditionList", conditionList);
            request.setAttribute("deliveryList", deliveryList);

            // JSPに表示モードを渡す
            request.setAttribute("mode", mode);

            request.getRequestDispatcher(
                "/WEB-INF/views/goodsList.jsp"
            ).forward(request, response);

        } catch (Exception e) {
            throw new ServletException(
                "商品一覧の取得に失敗しました。", e);
        }
    }
}
