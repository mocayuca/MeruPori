package merupori.app.controller;

import java.io.IOException;
import java.util.List;
import java.util.Objects;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import merupori.app.model.dao.UserDAO;
import merupori.app.model.dto.User;

/**
 * Servlet implementation class UserRegisterServlet
 */
@WebServlet("/UserRegisterServlet")
public class UserRegisterServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	/**
	 * @see HttpServlet#HttpServlet()
	 */
	public UserRegisterServlet() {
		super();
		// TODO Auto-generated constructor stub
	}

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		request.setCharacterEncoding("UTF-8");

		String name = request.getParameter("loginname");
		String pass = request.getParameter("password");
		String passConfirm = request.getParameter("passwordcheck");

		//空欄のチェック
		if (name == null || name.isEmpty() || pass == null || pass.isEmpty() || passConfirm == null
				|| passConfirm.isEmpty()) {
			request.setAttribute("errorMsg", "未記入の項目があります。");
			request.getRequestDispatcher("user-register.jsp").forward(request, response);
			return;
		}

		//パスワードが一致しているかのチェック
		if (!pass.equals(passConfirm)) {
			request.setAttribute("errorMsg", "パスワードが一致しません。");
			request.getRequestDispatcher("user-register.jsp").forward(request, response);
			return;
		}

		try  {
			
			UserDAO dao = new UserDAO();

			//名前かパスワードが重複しているかのチェック
			List<User> list =  dao.findall();

			if (list != null) {
				for (User u : list) {
					if (Objects.equals(u.getUserName(), name) || Objects.equals(u.getUserPass(), pass)) {
						request.setAttribute("errorMsg", "名前またはパスワードが既に使用されています。");
						request.getRequestDispatcher("user-register.jsp").forward(request, response);
						return;
					}
				}
			}

			User user = new User();
			user.setUserName(request.getParameter("loginname"));
			user.setUserPass(request.getParameter("password"));

			dao.insert(user);

		} catch (Exception e) {
			throw new ServletException(e);
		}

		response.sendRedirect("index.jsp");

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
