package merupori.app.controller;

import java.io.IOException;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import merupori.app.model.dao.GoodsDao;
import merupori.app.model.dto.Goods;

/**
 * Servlet implementation class SearchServlet
 */
@WebServlet("/SearchServlet")
public class SearchServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		try {
			GoodsDao dao = new GoodsDao();
			String categoryid = req.getParameter("categoryid");
			List<Goods> resultList = dao.selectByCategoryId(categoryid);
			req.setAttribute("list", resultList);
		}catch (Exception e) {
			throw new ServletException(e);

		}
			req.getRequestDispatcher("/WEB-INF/views/goods.jsp").forward(req, resp);
		}

		protected void doPost(HttpServletRequest req, HttpServletResponse resp)
			throws ServletException, IOException{
			doGet(req, resp);
		}
	}
