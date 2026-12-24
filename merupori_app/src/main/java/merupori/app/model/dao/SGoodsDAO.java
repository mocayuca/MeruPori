
package merupori.app.model.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

import merupori.app.model.db.DbConnection;
import merupori.app.model.dto.Goods;

public class SGoodsDAO {

    // 商品情報をGoodsに変換
    private Goods mapGoods(ResultSet rs) throws SQLException {

        Goods goods = new Goods();

        goods.setGoodsid(rs.getString("goods_id"));
        goods.setGoodsname(rs.getString("goods_name"));
        goods.setPrice(rs.getInt("price"));

        Timestamp timestamp = rs.getTimestamp("register_date");

        if (timestamp != null) {
            goods.setRegisterdate(timestamp.toLocalDateTime());
        }

        goods.setMemo(rs.getString("memo"));
        goods.setStatus(rs.getBoolean("status"));

        goods.setCategoryid(rs.getInt("category_id"));

        goods.setUserid(rs.getString("user_id"));
        goods.setConditionid(rs.getString("condition_id"));
        goods.setDeliveryid(rs.getString("delivery_id"));

        goods.setImageData(rs.getBytes("image_data"));
        goods.setImageType(rs.getString("image_type"));

        goods.setCategoryName(rs.getString("category_name"));
        goods.setConditionName(rs.getString("condition_name"));
        goods.setDeliveryName(rs.getString("delivery_name"));

        // 出品者名
        goods.setUserName(rs.getString("user_name"));

        return goods;
    }

    // 商品登録
    public boolean insertGoods(Goods goods) throws SQLException {

        String sql =
            "INSERT INTO goods "
            + "(goods_name, price, register_date, memo, status, "
            + "category_id, user_id, condition_id, delivery_id, "
            + "image_data, image_type) "
            + "VALUES (?, ?, CURRENT_TIMESTAMP, ?, TRUE, ?, ?, ?, ?, ?, ?)";

        try (Connection con = DbConnection.open();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, goods.getGoodsname());
            ps.setInt(2, goods.getPrice());
            ps.setString(3, goods.getMemo());
            ps.setInt(4, goods.getCategoryid());
            ps.setString(5, goods.getUserid());
            ps.setString(6, goods.getConditionid());
            ps.setString(7, goods.getDeliveryid());
            ps.setBytes(8, goods.getImageData());
            ps.setString(9, goods.getImageType());

            return ps.executeUpdate() == 1;
        }
    }


    // 並び替え条件を取得
    private String getOrderBy(String sort) {

        switch (sort) {

            case "cheap":
                return "g.price ASC";

            case "expensive":
                return "g.price DESC";

            case "old":
                return "g.register_date ASC";

            case "new":
            default:
                return "g.register_date DESC";
        }
    }

    // 商品一覧取得（購入情報・出品者名付き・並び替え対応）
    public List<Goods> getGoodsList(String sort) throws SQLException {

        List<Goods> list = new ArrayList<>();

        String orderBy = getOrderBy(sort);

        String sql =
            "SELECT g.*, "
            + "c.category_name, "
            + "co.condition_name, "
            + "d.delivery_name, "
            + "u.user_name, "
            + "b.buy_date, "
            + "b.pickup_point "
            + "FROM goods g "
            + "LEFT JOIN categories c "
            + "ON g.category_id = c.category_id "
            + "LEFT JOIN conditions co "
            + "ON g.condition_id = co.condition_id "
            + "LEFT JOIN deliveries d "
            + "ON g.delivery_id = d.delivery_id "
            + "LEFT JOIN users u "
            + "ON g.user_id = u.user_id "
            + "LEFT JOIN public.buys b "
            + "ON g.goods_id = b.goods_id "
            + "ORDER BY g.status DESC, " + orderBy;

        try (Connection con = DbConnection.open();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {

                Goods goods = mapGoods(rs);

                Timestamp buyTimestamp = rs.getTimestamp("buy_date");

                if (buyTimestamp != null) {
                    goods.setBuyDate(
                        buyTimestamp.toLocalDateTime()
                    );
                }

                goods.setPickupPoint(
                    rs.getString("pickup_point")
                );

                list.add(goods);
            }
        }

        return list;
    }

    // 自分が出品した商品だけ取得（購入情報・並び替え対応）
    public List<Goods> getGoodsListByUserId(
            String userid, String sort) throws SQLException {

        List<Goods> list = new ArrayList<>();

        String orderBy = getOrderBy(sort);

        String sql =
            "SELECT g.*, "
            + "c.category_name, "
            + "co.condition_name, "
            + "d.delivery_name, "
            + "u.user_name, "
            + "b.buy_date, "
            + "b.pickup_point "
            + "FROM goods g "
            + "LEFT JOIN categories c "
            + "ON g.category_id = c.category_id "
            + "LEFT JOIN conditions co "
            + "ON g.condition_id = co.condition_id "
            + "LEFT JOIN deliveries d "
            + "ON g.delivery_id = d.delivery_id "
            + "LEFT JOIN users u "
            + "ON g.user_id = u.user_id "
            + "LEFT JOIN public.buys b "
            + "ON g.goods_id = b.goods_id "
            + "WHERE g.user_id = ? "
            + "ORDER BY g.status DESC, " + orderBy;

        try (Connection con = DbConnection.open();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, userid);

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {

                    Goods goods = mapGoods(rs);

                    // 購入日時を取得
                    Timestamp buyTimestamp =
                        rs.getTimestamp("buy_date");

                    if (buyTimestamp != null) {
                        goods.setBuyDate(
                            buyTimestamp.toLocalDateTime()
                        );
                    }

                    // 受け渡し場所を取得
                    goods.setPickupPoint(
                        rs.getString("pickup_point")
                    );

                    list.add(goods);
                }
            }
        }

        return list;
    }
    
    

    // 自分の商品一覧取得（従来の呼び出しにも対応）
    public List<Goods> getGoodsListByUserId(String userid)
            throws SQLException {

        return getGoodsListByUserId(userid, "new");
    }
    
 // ほかの人が出品した商品だけ取得（並び替え対応）
    public List<Goods> getGoodsListByOtherUsers(
            String userid, String sort) throws SQLException {

        List<Goods> list = new ArrayList<>();

        String orderBy = getOrderBy(sort);

        String sql =
            "SELECT g.*, "
            + "c.category_name, "
            + "co.condition_name, "
            + "d.delivery_name, "
            + "u.user_name "
            + "FROM goods g "
            + "LEFT JOIN categories c "
            + "ON g.category_id = c.category_id "
            + "LEFT JOIN conditions co "
            + "ON g.condition_id = co.condition_id "
            + "LEFT JOIN deliveries d "
            + "ON g.delivery_id = d.delivery_id "
            + "LEFT JOIN users u "
            + "ON g.user_id = u.user_id "
            + "WHERE g.user_id != ? "
            + "ORDER BY g.status DESC, " + orderBy;

        try (Connection con = DbConnection.open();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, userid);

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {
                    list.add(mapGoods(rs));
                }
            }
        }

        return list;
    }
    
    // 商品IDから取得
    public Goods getGoodsById(String goodsid) throws SQLException {

        String sql =
            "SELECT g.*, "
            + "c.category_name, "
            + "co.condition_name, "
            + "d.delivery_name, "
            + "u.user_name "
            + "FROM goods g "
            + "LEFT JOIN categories c "
            + "ON g.category_id = c.category_id "
            + "LEFT JOIN conditions co "
            + "ON g.condition_id = co.condition_id "
            + "LEFT JOIN deliveries d "
            + "ON g.delivery_id = d.delivery_id "
            + "LEFT JOIN users u "
            + "ON g.user_id = u.user_id "
            + "WHERE g.goods_id = ?";

        try (Connection con = DbConnection.open();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, goodsid);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {
                    return mapGoods(rs);
                }
            }
        }

        return null;
    }



    // 商品更新
    // 新しい画像がない場合は既存画像を維持する
    public boolean updateGoods(
            String goodsid,
            String userid,
            String goodsname,
            int price,
            String memo,
            int categoryid,
            String conditionid,
            String deliveryid,
            byte[] imageData,
            String imageType) throws SQLException {

        String sql =
            "UPDATE goods SET "
            + "goods_name = ?, "
            + "price = ?, "
            + "memo = ?, "
            + "category_id = ?, "
            + "condition_id = ?, "
            + "delivery_id = ?, "
            + "image_data = COALESCE(?, image_data), "
            + "image_type = COALESCE(?, image_type) "
            + "WHERE goods_id = ? "
            + "AND user_id = ? "
            + "AND status = TRUE";

        try (Connection con = DbConnection.open();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, goodsname);
            ps.setInt(2, price);
            ps.setString(3, memo);
            ps.setInt(4, categoryid);
            ps.setString(5, conditionid);
            ps.setString(6, deliveryid);

            ps.setBytes(7, imageData);
            ps.setString(8, imageType);

            ps.setString(9, goodsid);
            ps.setString(10, userid);

            return ps.executeUpdate() == 1;
        }
    }


    // 商品削除
    public boolean deleteGoods(
            String goodsid,
            String userid) throws SQLException {

        String sql =
            "DELETE FROM goods "
            + "WHERE goods_id = ? "
            + "AND user_id = ? "
            + "AND status = TRUE";

        try (Connection con = DbConnection.open();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, goodsid);
            ps.setString(2, userid);

            return ps.executeUpdate() == 1;
        }
    }

    // 商品全件一覧取得（管理者用）
    public List<Goods> goodsall() throws SQLException {

        List<Goods> list = new ArrayList<>();

        String sql =
            "SELECT g.*, "
            + "c.category_name, "
            + "co.condition_name, "
            + "d.delivery_name, "
            + "u.user_name "
            + "FROM goods g "
            + "LEFT JOIN categories c "
            + "ON g.category_id = c.category_id "
            + "LEFT JOIN conditions co "
            + "ON g.condition_id = co.condition_id "
            + "LEFT JOIN deliveries d "
            + "ON g.delivery_id = d.delivery_id "
            + "LEFT JOIN users u "
            + "ON g.user_id = u.user_id "
            + "ORDER BY g.goods_id";

        try (Connection con = DbConnection.open();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                list.add(mapGoods(rs));
            }
        }

        return list;
    }

    // 管理者商品削除
    public void deleteadmingoods(String[] deleteGoods)
            throws SQLException {

        if (deleteGoods == null || deleteGoods.length == 0) {
            return;
        }

        String buyssql =
            "DELETE FROM public.buys WHERE goods_id = ?";

        String sql =
            "DELETE FROM goods WHERE goods_id = ?";

        try (Connection con = DbConnection.open();
             PreparedStatement buysstatement =
                 con.prepareStatement(buyssql);
             PreparedStatement ps =
                 con.prepareStatement(sql)) {

            // 外部キー制約があるため購入情報を先に削除
            for (String goodsId : deleteGoods) {

                if (goodsId != null && !goodsId.isBlank()) {

                    buysstatement.setString(1, goodsId);
                    buysstatement.addBatch();

                    ps.setString(1, goodsId);
                    ps.addBatch();
                }
            }

            buysstatement.executeBatch();
            ps.executeBatch();
        }
    }

    // マスターテーブル共通取得
    private List<Map<String, String>> getMasterList(
            String sql,
            String idColumn,
            String nameColumn) throws SQLException {

        List<Map<String, String>> list = new ArrayList<>();

        try (Connection con = DbConnection.open();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {

                Map<String, String> item = new LinkedHashMap<>();

                item.put("id", rs.getString(idColumn));
                item.put("name", rs.getString(nameColumn));

                list.add(item);
            }
        }

        return list;
    }

    // カテゴリー一覧
    public List<Map<String, String>> getCategoryList()
            throws SQLException {

        return getMasterList(
            "SELECT category_id, category_name "
            + "FROM categories ORDER BY category_id",
            "category_id",
            "category_name"
        );
    }

    // 商品状態一覧
    public List<Map<String, String>> getConditionList()
            throws SQLException {

        return getMasterList(
            "SELECT condition_id, condition_name "
            + "FROM conditions ORDER BY condition_id",
            "condition_id",
            "condition_name"
        );
    }

    // 配送方法一覧
    public List<Map<String, String>> getDeliveryList()
            throws SQLException {

        return getMasterList(
            "SELECT delivery_id, delivery_name "
            + "FROM deliveries ORDER BY delivery_id",
            "delivery_id",
            "delivery_name"
        );
    }
    
 // 購入履歴取得（商品情報・画像・購入日）
    public List<Goods> getPurchaseHistory(String userId)
            throws SQLException {

        List<Goods> list = new ArrayList<>();

        String sql =
        	    "SELECT g.*, "
        	    + "c.category_name, "
        	    + "co.condition_name, "
        	    + "d.delivery_name, "
        	    + "u.user_name, "
        	    + "b.buy_date, "
        	    + "b.pickup_point "
        	    + "FROM public.buys b "
        	    + "INNER JOIN goods g "
        	    + "ON b.goods_id = g.goods_id "
        	    + "LEFT JOIN categories c "
        	    + "ON g.category_id = c.category_id "
        	    + "LEFT JOIN conditions co "
        	    + "ON g.condition_id = co.condition_id "
        	    + "LEFT JOIN deliveries d "
        	    + "ON g.delivery_id = d.delivery_id "
        	    + "LEFT JOIN users u "
        	    + "ON g.user_id = u.user_id "
        	    + "WHERE b.user_id = ? "
        	    + "ORDER BY b.buy_date DESC";

        try (Connection con = DbConnection.open();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, userId);

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {

                    Goods goods = mapGoods(rs);

                    Timestamp buyTimestamp =
                        rs.getTimestamp("buy_date");

                    if (buyTimestamp != null) {
                        goods.setBuyDate(
                            buyTimestamp.toLocalDateTime()
                        );
                    }

                    goods.setPickupPoint(
                        rs.getString("pickup_point")
                    );

                    list.add(goods);
                }
            }
        }

        return list;
    }
    
}
