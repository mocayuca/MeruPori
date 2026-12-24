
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

@WebServlet("/CartServlet")
public class CartServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private GoodsDao goodsDao = new GoodsDao();

    /**
     * カート画面を表示する
     */
    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        Map<String, Goods> cart = getOrCreateCart(session);

        request.setAttribute("cartItems", cart.values());

        // エラーメッセージ
        request.setAttribute(
            "cartError",
            session.getAttribute("cartError")
        );

        request.setAttribute(
            "cartMessage",
            session.getAttribute("cartMessage")
        );

        session.removeAttribute("cartError");
        session.removeAttribute("cartMessage");

        request.getRequestDispatcher(
            "/WEB-INF/views/shoppingcart.jsp"
        ).forward(request, response);
    }

    /**
     * カートへの追加・削除・全削除
     */
    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        HttpSession session = request.getSession();

        String action = request.getParameter("action");

        try {

            // 商品をカートに追加
            if ("add".equals(action)) {

                String goodsId = request.getParameter("goodsId");

                if (goodsId == null || goodsId.isBlank()) {
                    session.setAttribute(
                        "cartError",
                        "商品IDが指定されていません。"
                    );

                    response.sendRedirect(
                        request.getContextPath() + "/CartServlet"
                    );
                    return;
                }

                // ログイン確認
                String userId = (String) session.getAttribute("userid");

                if (userId == null) {
                    session.setAttribute(
                        "cartError",
                        "カートを利用するにはログインしてください。"
                    );

                    response.sendRedirect(
                        request.getContextPath() + "/index.jsp"
                    );
                    return;
                }

                // 商品情報を取得
                Goods goods = goodsDao.findById(goodsId);

                if (goods == null) {
                    session.setAttribute(
                        "cartError",
                        "商品が見つかりません。"
                    );

                    response.sendRedirect(
                        request.getContextPath() + "/CartServlet"
                    );
                    return;
                }

                // 売り切れ商品を拒否
                if (!goods.isStatus()) {
                    session.setAttribute(
                        "cartError",
                        "この商品は既に売り切れています。"
                    );

                    response.sendRedirect(
                        request.getContextPath() + "/CartServlet"
                    );
                    return;
                }

                // 自分の商品を拒否
                if (userId.equals(goods.getUserid())) {
                    session.setAttribute(
                        "cartError",
                        "自分が出品した商品はカートに追加できません。"
                    );

                    response.sendRedirect(
                        request.getContextPath() + "/CartServlet"
                    );
                    return;
                }

                // カートに追加
                Map<String, Goods> cart = getOrCreateCart(session);

                cart.put(goodsId, goods);

                session.setAttribute(
                    "cartMessage",
                    "商品をカートに追加しました。"
                );

            // 商品をカートから削除
            } else if ("remove".equals(action)) {

                String goodsId = request.getParameter("goodsId");

                if (goodsId != null && !goodsId.isBlank()) {
                    Map<String, Goods> cart = getOrCreateCart(session);
                    cart.remove(goodsId);
                }

            // カートを空にする
            } else if ("clear".equals(action)) {

                session.removeAttribute("cart");

            }

            response.sendRedirect(
                request.getContextPath() + "/CartServlet"
            );

        } catch (Exception e) {
            throw new ServletException(
                "買い物かごの処理に失敗しました。",
                e
            );
        }
    }

    /**
     * カートを取得する。存在しない場合は新規作成する。
     */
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
