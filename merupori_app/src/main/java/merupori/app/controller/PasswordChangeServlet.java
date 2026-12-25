
package merupori.app.controller;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import merupori.app.model.dao.UserDAO;

@WebServlet("/PasswordChangeServlet")
public class PasswordChangeServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        HttpSession session = request.getSession(false);

        // ログイン確認
        if (session == null
                || session.getAttribute("userid") == null
                || Boolean.TRUE.equals(session.getAttribute("isAdmin"))) {

            response.sendRedirect(
                request.getContextPath() + "/index.jsp");
            return;
        }

        String userId = (String) session.getAttribute("userid");

        String currentPassword =
                request.getParameter("currentPassword");

        String newPassword =
                request.getParameter("newPassword");

        String confirmPassword =
                request.getParameter("confirmPassword");

        String message;

        // 入力チェック
        if (currentPassword == null || currentPassword.isEmpty()
                || newPassword == null || newPassword.isEmpty()
                || confirmPassword == null || confirmPassword.isEmpty()) {

            message = "すべての項目を入力してください。";

        } else if (!newPassword.equals(confirmPassword)) {

            message = "新しいパスワードが一致しません。";

        } else if (currentPassword.equals(newPassword)) {

            message = "現在と異なるパスワードを設定してください。";

        } else {

            try {
                UserDAO dao = new UserDAO();

                boolean changed = dao.changePassword(
                        userId,
                        currentPassword,
                        newPassword);

                if (changed) {
                    message = "パスワードを変更しました。";
                } else {
                    message = "現在のパスワードが正しくありません。";
                }

            } catch (Exception e) {
                throw new ServletException(
                        "パスワード変更処理中にエラーが発生しました。", e);
            }
        }

        // 結果を保存してマイページへ戻る
        session.setAttribute("passwordChangeMessage", message);

        response.sendRedirect(
                request.getContextPath() + "/MyPageServlet");
    }

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        response.sendRedirect(
                request.getContextPath() + "/MyPageServlet");
    }
}
