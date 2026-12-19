
package merupori.app.controller;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import merupori.app.model.dao.SGoodsDAO;
import merupori.app.model.dto.Goods;

@WebServlet("/BuyServlet")
public class BuyServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        String userId = (session != null)
                ? (String) session.getAttribute("userid")
                : null;

        if (userId == null || userId.isBlank()) {
            response.sendRedirect(
                request.getContextPath() + "/index.jsp"
            );
            return;
        }

        try {
            SGoodsDAO dao = new SGoodsDAO();

            List<Goods> buyList =
                dao.getPurchaseHistory(userId);

            request.setAttribute("buyList", buyList);

            RequestDispatcher dispatcher =
                request.getRequestDispatcher(
                    "/WEB-INF/views/purchase-history.jsp"
                );

            dispatcher.forward(request, response);

        } catch (SQLException e) {
            throw new ServletException(
                "購入履歴の取得に失敗しました。", e
            );
        }
    }

    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
