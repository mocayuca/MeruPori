
package merupori.app.controller;

import java.io.IOException;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import merupori.app.model.dao.GoodsDao;
import merupori.app.model.dto.Goods;

@WebServlet("/SearchServlet")
public class SearchServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        req.setCharacterEncoding("UTF-8");

        // 検索条件を取得
        String categoryIdStr = req.getParameter("categoryid");
        String keyword = req.getParameter("keyword");

        if (keyword != null) {
            keyword = keyword.trim();
        }

        Integer categoryId = null;

        try {
            // カテゴリが入力されている場合だけ数値に変換
            if (categoryIdStr != null && !categoryIdStr.trim().isEmpty()) {
                categoryId = Integer.parseInt(categoryIdStr.trim());
            }

            // DAOで検索
            GoodsDao dao = new GoodsDao();
            List<Goods> resultList = dao.search(categoryId, keyword);

            // 検索結果をJSPに渡す
            req.setAttribute("list", resultList);
            req.setAttribute("keyword", keyword);
            req.setAttribute("categoryid", categoryIdStr);

        } catch (NumberFormatException e) {
            req.setAttribute("errorMessage", "カテゴリの指定が正しくありません。");
        } catch (Exception e) {
            throw new ServletException(e);
        }

        // 検索結果画面へ
        req.getRequestDispatcher("/WEB-INF/views/goods.jsp")
           .forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        doGet(req, resp);
    }
}
