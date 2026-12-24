
package merupori.app.controller;

import java.io.IOException;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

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

            // 表示モード取得
            String mode = request.getParameter("mode");

            if (!"mine".equals(mode) && !"others".equals(mode)) {
                mode = "all";
            }

            // 並び替え条件取得
            String sort = request.getParameter("sort");

            if (sort == null || sort.isEmpty()) {
                sort = "new";
            }

            SGoodsDAO dao = new SGoodsDAO();

            // 商品一覧取得（並び替え条件を維持）
            List<Goods> goodsList = dao.getGoodsList(sort);

            // 表示モードによる絞り込み
            if ("mine".equals(mode)) {

                // 自分の商品だけ表示
                goodsList = goodsList.stream()
                    .filter(goods ->
                        userid.equals(goods.getUserid()))
                    .collect(Collectors.toList());

            } else if ("others".equals(mode)) {

                // 自分以外の商品だけ表示
                goodsList = goodsList.stream()
                    .filter(goods ->
                        !userid.equals(goods.getUserid()))
                    .collect(Collectors.toList());
            }

            // マスター情報取得
            List<Map<String, String>> categoryList =
                dao.getCategoryList();

            List<Map<String, String>> conditionList =
                dao.getConditionList();

            List<Map<String, String>> deliveryList =
                dao.getDeliveryList();

            // JSPへデータを渡す
            request.setAttribute("goodsList", goodsList);
            request.setAttribute("categoryList", categoryList);
            request.setAttribute("conditionList", conditionList);
            request.setAttribute("deliveryList", deliveryList);

            // 表示モード・並び替え条件
            request.setAttribute("mode", mode);
            request.setAttribute("sort", sort);

            request.getRequestDispatcher(
                "/WEB-INF/views/goodsList.jsp"
            ).forward(request, response);

        } catch (Exception e) {
            throw new ServletException(
                "商品一覧の取得に失敗しました。", e);
        }
    }
}
