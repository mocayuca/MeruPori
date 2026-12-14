package merupori.app.controller;

import java.io.IOException;
import java.util.List;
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
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

		String id = request.getParameter("categoryid");
		String name = request.getParameter("categoryname");
		
		//空欄のチェック
		if (id == null || id.isEmpty() || name == null || name.isEmpty()) {
			request.setAttribute("errorMsg", "空欄の項目があります。");
			request.getRequestDispatcher("edit-category.jsp").forward(request, response);
			return;
		}


		try (CategoryDAO dao = new CategoryDAO()) {

			//IDか名前が重複しているかのチェック（修正前）
			List<Category> list = (List<Category>) dao.all();

			if (list != null) {
				for (Category c : list) {
					if (Objects.equals(u.getUserName(), name) || Objects.equals(u.getUserPass(), pass)) {
						request.setAttribute("errorMsg", "IDまたは名前が既に使用されています。");
						request.getRequestDispatcher("user-register.jsp").forward(request, response);
						return;
					}
				}
			}

			//編集実行
			Category category = new Category();
			Category.setCategoryId(request.getParameter("categoryid"));
			Category.setCategoryName(request.getParameter("categoryname"));

			dao.update(category);

		} catch (Exception e) {
			throw new ServletException(e);
		}

		response.sendRedirect("CategoryServlet");
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}
