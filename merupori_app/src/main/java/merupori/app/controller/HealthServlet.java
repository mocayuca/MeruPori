package merupori.app.controller;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

/**
 * サーブレット/JSP起動確認用
 */
@WebServlet("/health")
public class HealthServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		request.setAttribute("status", "OK!");
		request.getRequestDispatcher("WEB-INF/views/health.jsp")
				.forward(request, response);
	}
}
