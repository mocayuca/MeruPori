
package merupori.app.controller;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/TestLoginServlet")
public class TestLoginServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(true);

        // テスト用ユーザーID
        session.setAttribute("userid", "U0001");

        // 商品一覧へ移動
        response.sendRedirect(
            request.getContextPath() + "/GoodsListServlet");
    }
}
