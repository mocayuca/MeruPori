
package merupori.app.controller;

import java.io.IOException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import merupori.app.model.dao.CategoryDAO;
import merupori.app.model.dao.GoodsDao;
import merupori.app.model.dto.Category;
import merupori.app.model.dto.Goods;

@WebServlet("/MenuServlet")
public class MenuServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        showMenu(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        showMenu(request, response);
    }

    // カテゴリ一覧を取得してメニュー画面に渡す
    private void showMenu(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            // カテゴリ一覧情報
            CategoryDAO dao = new CategoryDAO();
            List<Category> categories = dao.all();

           
            // JSPに渡す
            request.setAttribute("categories", categories);
            
            // 登録済み商品をすべて取得
            GoodsDao goodsDao = new GoodsDao();
            List<Goods> goodsList = goodsDao.selectAllWithNames();
            
         // 商品をランダムに並び替える
            Collections.shuffle(goodsList);
            
            // 最大3件取得
            List<Goods> recommendList = new ArrayList<>(
                goodsList.subList(
                    0, Math.min(3, goodsList.size())
                )
            );
            
            request.setAttribute("recommendList", recommendList);


            // メニューページを表示
            request.getRequestDispatcher("/WEB-INF/views/menu.jsp")
                   .forward(request, response);

        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
    
    
}
