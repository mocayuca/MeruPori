
package merupori.app.controller;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import merupori.app.model.dao.SGoodsDAO;
import merupori.app.model.dao.UserDAO;

@WebServlet("/AdmindeleteServlet")
public class AdmindeleteServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public AdmindeleteServlet() {
        super();
    }

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        // 管理者かどうか確認
        HttpSession session = request.getSession(false);

        if (session == null
                || !Boolean.TRUE.equals(session.getAttribute("isAdmin"))) {

            response.sendRedirect(
                    request.getContextPath() + "/index.jsp");
            return;
        }

        String[] deleteGoods = request.getParameterValues("delete");
        String[] deleteUser = request.getParameterValues("deleteUser");

        try {
            // ユーザー削除（＋そのユーザーの全商品削除）
            if (deleteUser != null && deleteUser.length > 0) {
                UserDAO userDao = new UserDAO();
                userDao.deleteUser(deleteUser);
            }

            // 個別の商品削除
            if (deleteGoods != null && deleteGoods.length > 0) {
                SGoodsDAO goodsDao = new SGoodsDAO();
                goodsDao.deleteadmingoods(deleteGoods);
            }

        } catch (Exception e) {
            throw new ServletException(e);
        }

        // 削除後、一覧画面を表示
        response.sendRedirect(
                request.getContextPath() + "/AdminServlet");
    }

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        doGet(request, response);
    }
}
