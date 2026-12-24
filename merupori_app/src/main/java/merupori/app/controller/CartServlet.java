package merupori.app.controller;

import java.io.IOException;
import java.util.LinkedHashMap;
import java.util.Map;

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
		HttpSession session = request.getSession();
		Map<String, Goods> cart = getOrCreateCart(session);
		request.setAttribute("cartItems", cart.values());
		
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
			if ("add".equals(action)) {
			    String goodsId = request.getParameter("goodsId");

			    if (goodsId == null || goodsId.isBlank()) {
			        session.setAttribute("cartError", "商品IDが指定されていません。");
			        response.sendRedirect(request.getContextPath() + "/CartServlet");
			        return;
			    }

			    Goods goods = goodsDao.findById(goodsId);
			    if (goods == null || !goods.isStatus()) {
			        session.setAttribute("cartError", "この商品は、既に売約済みです。");
			        response.sendRedirect(request.getContextPath() + "/CartServlet");
			        return;
			    }

			    Map<String, Goods> cart = getOrCreateCart(session);
			    cart.put(goodsId, goods);
				
			}else if ("remove".equals(action)) {
				String goodsId = request.getParameter("goodsId");
				
				if (goodsId != null && !goodsId.isBlank()) {
					Map<String, Goods> cart = getOrCreateCart(session);
					cart.remove(goodsId);
				}
			
			}else if ("clear".equals(action)) {
				session.removeAttribute("cart");
			}
			
			response.sendRedirect(request.getContextPath() + "/CartServlet");

		}catch(Exception e) {
			throw new ServletException("買い物かごの処理に失敗しました", e);
			
		}
	}
	@SuppressWarnings("unchecked")
	private Map<String, Goods> getOrCreateCart(HttpSession session) {
		Object attr = session.getAttribute("cart");
		if (attr instanceof Map<?, ?>) {
			return (Map<String, Goods>) attr;
		}
		Map<String, Goods> cart = new LinkedHashMap<>();
		session.setAttribute("cart", cart);
		return cart;
	}

}
