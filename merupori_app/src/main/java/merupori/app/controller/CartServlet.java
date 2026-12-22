package merupori.app.controller;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import merupori.app.model.dao.GoodsDao;
import merupori.app.model.dto.Goods;

/**
 * Servlet implementation class CartServlet
 */
@WebServlet("/CartServlet")
public class CartServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	
	private GoodsDao goodsDao = new GoodsDao();
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public CartServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		request.getRequestDispatcher("/WEB-INF/views/shoppingcart.jsp").forward(request, response);
	}
	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		request.setCharacterEncoding("UTF-8");
		
		HttpSession session = request.getSession();
		
		String action = request.getParameter("action");
		
		try {
			if("add".equals(action)) {
				
				String goodsId = request.getParameter("goodsId");
				
				if(goodsId == null || goodsId.isBlank()) {
					response.sendError(
							400, "商品IDが指定されていません");
					return;
				}
				
				Goods goods = goodsDao.findById(goodsId);
		
				if(goods == null || !goods.isStatus()) {
				response.sendError(
					400, "商品が見つからないか、既に売約済みです");
				return;
				}
		
				session.setAttribute("cartGoods", goods);
				session.setAttribute("cartQuantity", 1);
		
	}else if("update".equals(action)) {
			Goods goods = (Goods) session.getAttribute("cartGoods");
			
			if (goods == null) {
				response.sendRedirect(
						request.getContextPath() + "/CartServlet");
				return;
			}
			
			String quantityText = request.getParameter("quantity");
			
			int quantity;
			
			try {
				quantity = Integer.parseInt(quantityText);
				
			}catch (NumberFormatException e) {
				quantity = 1;
			}
			
			if (quantity < 1) {
				quantity = 1;
			}
			
			if (quantity > 99) {
				quantity = 99;
			}
			
			session.setAttribute("cartQuantity", quantity);
				
			}else if("remove".equals(action)) {
				
				session.removeAttribute("cartGoods");
				session.removeAttribute("cartQuantity");
			}
			
			response.sendRedirect(request.getContextPath() + "/CartServlet");
			
		}catch(Exception e) {
			throw new ServletException("買い物かごの処理に失敗しました", e);
			
		}
	}

}
