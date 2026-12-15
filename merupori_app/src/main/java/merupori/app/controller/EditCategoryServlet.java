package merupori.app.controller;

import java.io.IOException;
import java.util.Objects;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import merupori.app.model.dao.CategoryDAO;
import merupori.app.model.dto.Category;

/**
 * Servlet implementation class EditCategoryServlet
 */
@WebServlet("/EditCategoryServlet")
public class EditCategoryServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	/**
	 * @see HttpServlet#HttpServlet()
	 */
	public EditCategoryServlet() {
		super();
		// TODO Auto-generated constructor stub
	}

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		request.setCharacterEncoding("UTF-8");

		String[] id = request.getParameterValues("categoryId");
		String[] name = request.getParameterValues("categoryName");

		//空欄のチェック
		if (id == null || name == null || id.length != name.length) {
			request.setAttribute("errorMsg", "空欄の項目があります。");
			request.getRequestDispatcher("CategoryServlet").forward(request, response);
			return;
		}

		for (int i = 0; i < id.length; i++) {
			// 空欄チェック
			if (id[i] == null || id[i].isEmpty() || name[i] == null || name[i].isEmpty()) {
				request.setAttribute("errorMsg", "空欄の項目があります。");
				request.getRequestDispatcher("CategoryServlet").forward(request, response);
				return;
			}

			// 重複チェック（i番目より後ろの要素 j と名前が同じか比べる）
			for (int j = i + 1; j < name.length; j++) {
				if (Objects.equals(name[i], name[j])) {
					request.setAttribute("errorMsg", "名前が重複しています。");
					request.getRequestDispatcher("CategoryServlet").forward(request, response);
					return;
				}
			}
		}

		try {
			CategoryDAO dao = new CategoryDAO();

			//編集実行
			for (int i = 0; i < id.length; i++) {
				Category category = new Category();
				category.setCategoryId(id[i]);
				category.setCategoryName(name[i]);

				dao.update(category);
			}
		} catch (Exception e) {
			throw new ServletException(e);
		}

		response.sendRedirect("CategoryServlet");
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
