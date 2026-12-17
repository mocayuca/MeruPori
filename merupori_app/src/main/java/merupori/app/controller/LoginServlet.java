package merupori.app.controller;

import java.io.IOException;
import java.util.List;
import java.util.Objects;

import jakarta.servlet.RequestDispatcher;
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

/**
 * Servlet implementation class LoginServlet
 */
@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	/**
	 * @see HttpServlet#HttpServlet()
	 */
	public LoginServlet() {
		super();
		// TODO Auto-generated constructor stub
	}

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		
		request.setCharacterEncoding("UTF-8");
		
		HttpSession session = request.getSession();

		String name = request.getParameter("loginname");
		String pass = request.getParameter("password");

		//空欄のチェック
		if (name == null || name.isEmpty() || pass == null || pass.isEmpty()) {
			request.setAttribute("errorMsg", "名前またはパスワードを入力してください。");
			request.getRequestDispatcher("index.jsp").forward(request, response);
			return;
		}

		//Userのログイン機能
		try {
			UserDAO dao = new UserDAO() ;

				List<User> userlist = (List<User>) dao.select(name);

				if (userlist != null && !userlist.isEmpty()) {

					User loginUser = null;
					for (User u : userlist) {
						if (Objects.equals(u.getUserName(), name) && Objects.equals(u.getUserPass(), pass)) {
							loginUser = u;
							break;
						}
					}
					if (loginUser != null) {

						request.setAttribute("user", loginUser);

						session.setAttribute("userid", loginUser.getUserId());

						RequestDispatcher rd = request.getRequestDispatcher("/MenuServlet");
						rd.forward(request, response);
						return;
					}
				}
			
			//管理者のログイン機能
			AdminDAO admindao = new AdminDAO();

				List<Admin> adminlist = (List<Admin>) admindao.select(name);

				if (adminlist != null && !adminlist.isEmpty()) {

					Admin loginAdmin = null;
					for (Admin ad : adminlist) {
						if (Objects.equals(ad.getAdminname(), name) && Objects.equals(ad.getAdminpass(), pass)) {
							loginAdmin = ad;
							break;
						}
					}
					if (loginAdmin != null) {

						request.setAttribute("admin", loginAdmin);

						session.setAttribute("adminid", loginAdmin.getAdminid());

						RequestDispatcher rd = request.getRequestDispatcher("AdminServlet");
						rd.forward(request, response);
						return;
					}
				}
			
			// どちらも一致しなかった場合
			request.setAttribute("errorMsg", "名前またはパスワードが間違っています。");
			request.getRequestDispatcher("index.jsp").forward(request, response);

		} catch (Exception e) {
			throw new ServletException(e);
		}
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}
