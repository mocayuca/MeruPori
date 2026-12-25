package merupori.app.controller;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/MyPageServlet")
public class MyPageServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        // ログイン確認
        if (session == null
                || session.getAttribute("userid") == null
                || Boolean.TRUE.equals(session.getAttribute("isAdmin"))) {

            response.sendRedirect(
                request.getContextPath() + "/index.jsp");
            return;
        }

        // JSPへユーザー情報を渡す
        request.setAttribute(
            "userId", session.getAttribute("userid"));

        request.setAttribute(
            "userName", session.getAttribute("loginUserName"));

        // パスワード変更結果を取得
        String passwordChangeMessage =
                (String) session.getAttribute("passwordChangeMessage");

        request.setAttribute(
                "passwordChangeMessage", passwordChangeMessage);

        session.removeAttribute("passwordChangeMessage");

        request.getRequestDispatcher(
            "/WEB-INF/views/mypage.jsp"
        ).forward(request, response);
    }
}