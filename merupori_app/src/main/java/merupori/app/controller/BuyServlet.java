package merupori.app.controller;

import java.io.IOException;
import java.util.List;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import merupori.app.model.dao.PostgresBuyDao;
import merupori.app.model.dto.Buy;

/**
 * Servlet implementation class BuyServlet
 */
@WebServlet("/BuyServlet")
public class BuyServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public BuyServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		System.out.println("BuyServlet doGet called");
		HttpSession session = request.getSession(false);
		System.out.println("BuyServlet session = " + session);
		System.out.println("BuyServlet userid = " + (session != null ? session.getAttribute("userid") : null));
		
	    String uesrId = (session != null) ? (String) session.getAttribute("userid") : null;
	    
	    if (uesrId == null || uesrId.isBlank()) {
	    	response.sendRedirect(request.getContextPath() + "/index.jsp");
	    	return;
	    }
		
		// DAOを使って購入履歴をUserごとに取得
		PostgresBuyDao dao = new PostgresBuyDao();
		List<Buy> buyList = dao.findAll(uesrId);
		System.out.println("BuyServlet buyList size = " + (buyList != null ? buyList.size() : -1));
		
		// 取得したリストをリクエストスコープに保存
		request.setAttribute("buyList", buyList);
		
		RequestDispatcher dispatcher = request.getRequestDispatcher("/WEB-INF/views/purchase-history.jsp");
		dispatcher.forward(request, response);
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}
