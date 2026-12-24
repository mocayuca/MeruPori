
package merupori.app.controller;

import java.io.IOException;
import java.util.List;
import java.util.Objects;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import merupori.app.model.dao.AdminDAO;
import merupori.app.model.dao.UserDAO;
import merupori.app.model.dto.Admin;
import merupori.app.model.dto.User;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        HttpSession session = request.getSession();

        String name = request.getParameter("loginname");
        String pass = request.getParameter("password");

        // 空欄チェック
        if (name == null || name.trim().isEmpty()
                || pass == null || pass.isEmpty()) {

        	 session.setAttribute("errorMsg", "名前またはパスワードを入力してください。");
        	    response.sendRedirect(request.getContextPath() + "/index.jsp");
        	    
            return;
        }

        try {
            // ユーザーのログイン
            UserDAO dao = new UserDAO();
            List<User> userlist = dao.select(name);

            if (userlist != null) {
                for (User u : userlist) {

                    if (Objects.equals(u.getUserName(), name)
                            && Objects.equals(u.getUserPass(), pass)) {

                        session.setAttribute("userid", u.getUserId());
                        session.setAttribute("isAdmin", false);
                        session.setAttribute("loginUserName",u.getUserName());
                        session.setAttribute("loginUserPass", u.getUserPass());
                        request.setAttribute("user", u);

                        
                     // メニュー画面へリダイレクト
                        response.sendRedirect(
                            request.getContextPath() + "/MenuServlet"
                        );
                        return;
                }
            }
            }
            // 管理者のログイン
            AdminDAO admindao = new AdminDAO();
            List<Admin> adminlist = admindao.select(name);

            if (adminlist != null) {
                for (Admin ad : adminlist) {

                    if (Objects.equals(ad.getAdminname(), name)
                            && Objects.equals(ad.getAdminpass(), pass)) {

                        session.setAttribute("adminid", ad.getAdminid());
                        session.setAttribute("isAdmin", true);
                        session.setAttribute("loginUserName",ad.getAdminname());

                        response.sendRedirect(request.getContextPath() + "/AdminServlet");
                        return;
                    }
                }
            }

            // ログイン失敗
            session.setAttribute("errorMsg", "名前またはパスワードが間違っています。");
            response.sendRedirect(request.getContextPath() + "/index.jsp");
            return;
            

        } catch (Exception e) {
            throw new ServletException("ログイン処理中にエラーが発生しました。", e);
        }
    }
    
    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        response.sendRedirect(
                request.getContextPath() + "/index.jsp");
    }
}
