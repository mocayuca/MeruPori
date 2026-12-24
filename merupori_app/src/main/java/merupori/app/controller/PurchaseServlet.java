package merupori.app.controller;

import java.io.IOException;
import java.time.LocalDateTime;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import merupori.app.model.dao.GoodsDao;
import merupori.app.model.dao.PurchaseDao;
import merupori.app.model.dto.Buy;
import merupori.app.model.dto.Goods;

/**
 * Servlet implementation class PurchaseServlet
 */
@WebServlet("/PurchaseServlet")
public class PurchaseServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    private PurchaseDao purchaseDao = new PurchaseDao();
    private GoodsDao goodsDao = new GoodsDao();

	/**
	 * 購入画面を表示する
	 */
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("userid") == null) {
            response.sendRedirect(request.getContextPath() + "/index.jsp");
            return;
        }

        String userId = (String) session.getAttribute("userid");

        String goodsId = request.getParameter("goodsId");

        if (goodsId == null || goodsId.isBlank()) {
            goodsId = request.getParameter("goodsid");
        }

        if (!canPurchase(goodsId, userId, request, response)) {
            return;
        }

        request.setAttribute("goodsId", goodsId);

        request.getRequestDispatcher("/WEB-INF/views/purchase.jsp")
               .forward(request, response);
    }
	/**
	 * 購入確認画面への遷移
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		request.setCharacterEncoding("UTF-8");
		
		// セッションを取得する
		HttpSession session = request.getSession(false);
		
		if(session == null || session.getAttribute("userid") == null) {
			response.sendRedirect(request.getContextPath() + "/index.jsp");
			return;
		}
		
		// ログインユーザーID
		String userId = (String) session.getAttribute("userid");
		
		// フォームから入力内容を取得する
		String action = request.getParameter("action");
		String goodsId = request.getParameter("goodsId");
		String payName = request.getParameter("payName");
		String deliveryName = request.getParameter("deliveryName");
		String pickup_point = request.getParameter("pickup_point");
		
		// 商品IDから商品情報を取得
		Goods goods = null;
		String goodsName= "";
		
		try {
			if(goodsId != null && !goodsId.isBlank()) {
				goods = goodsDao.findById(goodsId);
				
				if(goods != null) {
					goodsName = goods.getGoodsname();
				}
			}
		}catch(Exception e) {
			e.printStackTrace();
		}
		
		// pickup_pointがnullの場合は空文字にする
		if (pickup_point == null) {
		    pickup_point = "";
		}
		// 商品詳細画面に戻る
		if ("toGoods".equals(action)) {
			request.setAttribute("goodsId", goodsId);
			request.getRequestDispatcher("/WEB-INF/views/goods.jsp").forward(request, response);
			return;
		}
		
		// 自分の商品・売り切れ商品の購入を防止
		if (!canPurchase(goodsId, userId, request, response)) {
		    return;
		}
		
		// 入力内容のチェック
		if (goodsId == null || goodsId.isBlank()
				|| goodsName == null ||goodsName.isBlank()
		        || payName == null || payName.isBlank()
		        || deliveryName == null || deliveryName.isBlank()
		        || ("コンビニ".equals(deliveryName)
		            && (pickup_point == null || pickup_point.isBlank()))) {

		    request.setAttribute("errorMessage", "未選択の項目があります。項目を選択してください。");

		    request.setAttribute("goodsId", goodsId);
		    request.setAttribute("payName", payName);
		    request.setAttribute("deliveryName", deliveryName);
		    request.setAttribute("pickup_point", pickup_point);

		    request.getRequestDispatcher("/WEB-INF/views/purchase.jsp").forward(request, response);
		    return;
		}
		// 購入情報を作成
		if ("complete".equals(action)) {
		    boolean stockUpdated = goodsDao.markAsSoldOut(goodsId);

		    if (!stockUpdated) {
		        request.setAttribute("errorMessage", "購入処理に失敗しました。または、商品が売約済みでした。");

		        request.setAttribute("goodsId", goodsId);
		        request.setAttribute("goodsName", goodsName);
		        request.setAttribute("payName", payName);
		        request.setAttribute("deliveryName", deliveryName);
		        request.setAttribute("pickup_point", pickup_point);

		        request.getRequestDispatcher("/WEB-INF/views/parchaseCheck.jsp").forward(request, response);
		        return;
		    }

		    Buy by = new Buy();
		    by.setUserId(userId);
		    by.setGoodsId(goodsId);
		    by.setBuyDate(LocalDateTime.now());
		    by.setPickup_point(pickup_point);
		    
		    // Daoで購入情報を登録
		    boolean result = purchaseDao.insert(by);
		    
		    if (result) {
		        // 購入成功後、メニューページへ戻る
		        response.sendRedirect(request.getContextPath() + "/MenuServlet");
		        return;
		    } else {
		        request.setAttribute("errorMessage", "購入履歴の登録に失敗しました。");

		        request.setAttribute("goodsId", goodsId);
		        request.setAttribute("goodsName", goodsName);
		        request.setAttribute("payName", payName);
		        request.setAttribute("deliveryName", deliveryName);
		        request.setAttribute("pickup_point", pickup_point);

		        request.getRequestDispatcher("/WEB-INF/views/parchaseCheck.jsp").forward(request, response);
		        return;
		    }
		}
	// 通常送信
		request.setAttribute("goodsId", goodsId);
		request.setAttribute("goodsName", goodsName);
		request.setAttribute("payName", payName);
		request.setAttribute("deliveryName", deliveryName);
		request.setAttribute("pickup_point", pickup_point);
		
		request.getRequestDispatcher("/WEB-INF/views/parchaseCheck.jsp").forward(request, response);	
	}
	/**
	 * 自分の商品・売り切れ商品の購入を防止する
	 */
	private boolean canPurchase(
	        String goodsId,
	        String userId,
	        HttpServletRequest request,
	        HttpServletResponse response
	) throws IOException, ServletException {

	    if (goodsId == null || goodsId.isBlank()) {
	        response.sendError(HttpServletResponse.SC_BAD_REQUEST, "商品IDが指定されていません。");
	        return false;
	    }

	    try {
	        Goods goods = goodsDao.findById(goodsId);

	        if (goods == null) {
	            response.sendError(HttpServletResponse.SC_NOT_FOUND, "商品が見つかりません。");
	            return false;
	        }

	        // 自分の商品なら購入できない
	        if (userId.equals(goods.getUserid())) {
	            response.sendRedirect(
	                request.getContextPath()
	                + "/GoodsDetailServlet?goodsid=" + goodsId
	                + "&purchaseError=own"
	            );
	            return false;
	        }

	        // 売り切れ商品なら購入できない
	        if (!goods.isStatus()) {
	            response.sendRedirect(
	                request.getContextPath()
	                + "/GoodsDetailServlet?goodsid=" + goodsId
	                + "&purchaseError=sold"
	            );
	            return false;
	        }

	        return true;

	    } catch (Exception e) {
	        throw new ServletException("商品情報の確認に失敗しました。", e);
	    }
	}
		
	}

