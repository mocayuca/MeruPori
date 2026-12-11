
package merupori.app.controller;

import java.io.IOException;
import java.util.List;
import java.util.Map;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import merupori.app.model.dao.SGoodsDAO;
import merupori.app.model.dto.Goods;

@WebServlet("/GoodsListServlet")
public class GoodsListServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {


        System.out.println(
            "goodsList.jsp = "
            + getServletContext().getResource(
                "/WEB-INF/views/goodsList.jsp"
            )
        );

        System.out.println(
            "productRegister.jsp = "
            + getServletContext().getResource(
                "/WEB-INF/views/productRegister.jsp"
            )
        );

        System.out.println(
            "goodsUpdate.jsp = "
            + getServletContext().getResource(
                "/WEB-INF/views/goodsUpdate.jsp"
            )
        );

        System.out.println("=======================");

        try {
            SGoodsDAO dao = new SGoodsDAO();

            // 商品一覧を取得
            List<Goods> goodsList = dao.getGoodsList();

            // カテゴリー一覧を取得
            List<Map<String, String>> categoryList =
                dao.getCategoryList();

            // 商品状態一覧を取得
            List<Map<String, String>> conditionList =
                dao.getConditionList();

            // 配達方法一覧を取得
            List<Map<String, String>> deliveryList =
                dao.getDeliveryList();

            request.setAttribute("goodsList", goodsList);
            request.setAttribute("categoryList", categoryList);
            request.setAttribute("conditionList", conditionList);
            request.setAttribute("deliveryList", deliveryList);

            request.getRequestDispatcher(
                "/WEB-INF/views/goodsList.jsp"
            ).forward(request, response);

        } catch (Exception e) {
            throw new ServletException(
                "商品一覧の取得に失敗しました。", e
            );
        }
    }
}
