package merupori.app.model.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;

import merupori.app.model.db.DbConnection;
import merupori.app.model.dto.Goods;

public class GoodsDao {

	public boolean markAsSoldOut(String goodsId) {
		String sql = "UPDATE goods SET status = false WHERE goods_id = ? AND status = true";
		
		try (Connection connection = DbConnection.open();
				java.sql.PreparedStatement statement = connection.prepareStatement(sql)) {
			
			statement.setString(1, goodsId);
			int updatedRows = statement.executeUpdate();
			return updatedRows == 1;
		}catch (Exception e) {
			e.printStackTrace();
			return false;
		}
	}
	public List<Goods> selectByCategoryId(int categoryid) throws Exception{
		Connection connection = DbConnection.open();
		
		String sql = "SELECT * FROM goods WHERE category_id = ?";
		
		PreparedStatement statement = connection.prepareStatement(sql);
		
		statement.setInt(1, categoryid);
		
		ResultSet rs = statement.executeQuery();
		
		List<Goods> resultList = new ArrayList<>();
		while (rs.next()) {
			Goods gs = new Goods();
			gs.setGoodsid(rs.getString("goods_id"));
			gs.setGoodsname(rs.getString("goods_name"));
			gs.setPrice(rs.getInt("price"));
			Timestamp ts = rs.getTimestamp("register_date");
			gs.setRegisterdate(ts != null ? ts.toLocalDateTime() : null);
			gs.setMemo(rs.getString("memo"));
			gs.setStatus(rs.getBoolean("status"));
			gs.setCategoryid(rs.getInt("category_id"));
			gs.setUserid(rs.getString("user_id"));
			gs.setConditionid(rs.getString("condition_id"));
			gs.setDeliveryid(rs.getString("delivery_id"));
		
			resultList.add(gs);
		}
		return resultList;
	}
	
	

    // カテゴリーIDから商品を検索（名前情報も取得）
    public List<Goods> selectByCategoryIdWithNames(int categoryid) throws Exception {

        String sql =
            "SELECT g.*, " +
            "c.category_name, " +
            "co.condition_name, " +
            "d.delivery_name, " +
            "u.user_name " +
            "FROM goods g " +
            "LEFT JOIN categories c ON g.category_id = c.category_id " +
            "LEFT JOIN conditions co ON g.condition_id = co.condition_id " +
            "LEFT JOIN deliveries d ON g.delivery_id = d.delivery_id " +
            "LEFT JOIN users u ON g.user_id = u.user_id " +
            "WHERE g.category_id = ?";

        List<Goods> resultList = new ArrayList<>();

        try (Connection connection = DbConnection.open();
             PreparedStatement statement = connection.prepareStatement(sql)) {

            statement.setInt(1, categoryid);

            try (ResultSet rs = statement.executeQuery()) {

                while (rs.next()) {
                    Goods gs = new Goods();

                    // 商品情報
                    gs.setGoodsid(rs.getString("goods_id"));
                    gs.setGoodsname(rs.getString("goods_name"));
                    gs.setPrice(rs.getInt("price"));

                    Timestamp ts = rs.getTimestamp("register_date");
                    gs.setRegisterdate(
                        ts != null ? ts.toLocalDateTime() : null
                    );

                    gs.setMemo(rs.getString("memo"));
                    gs.setStatus(rs.getBoolean("status"));

                    // ID情報（既存機能用に残す）
                    gs.setCategoryid(rs.getInt("category_id"));
                    gs.setUserid(rs.getString("user_id"));
                    gs.setConditionid(rs.getString("condition_id"));
                    gs.setDeliveryid(rs.getString("delivery_id"));

                    // 名前情報
                    gs.setCategoryName(rs.getString("category_name"));
                    gs.setConditionName(rs.getString("condition_name"));
                    gs.setDeliveryName(rs.getString("delivery_name"));
                    gs.setUserName(rs.getString("user_name"));

                    resultList.add(gs);
                }
            }
        }

        return resultList;
    }
    

    // 全商品を取得（カテゴリ名なども取得）
    public List<Goods> selectAllWithNames() throws Exception {

        String sql =
            "SELECT g.*, " +
            "c.category_name, " +
            "co.condition_name, " +
            "d.delivery_name, " +
            "u.user_name " +
            "FROM goods g " +
            "LEFT JOIN categories c ON g.category_id = c.category_id " +
            "LEFT JOIN conditions co ON g.condition_id = co.condition_id " +
            "LEFT JOIN deliveries d ON g.delivery_id = d.delivery_id " +
            "LEFT JOIN users u ON g.user_id = u.user_id";

        List<Goods> resultList = new ArrayList<>();

        try (Connection connection = DbConnection.open();
             PreparedStatement statement = connection.prepareStatement(sql);
             ResultSet rs = statement.executeQuery()) {

            while (rs.next()) {

                Goods gs = new Goods();

                // 商品情報
                gs.setGoodsid(rs.getString("goods_id"));
                gs.setGoodsname(rs.getString("goods_name"));
                gs.setPrice(rs.getInt("price"));

                Timestamp ts = rs.getTimestamp("register_date");
                gs.setRegisterdate(
                    ts != null ? ts.toLocalDateTime() : null
                );

                gs.setMemo(rs.getString("memo"));
                gs.setStatus(rs.getBoolean("status"));

                // ID情報
                gs.setCategoryid(rs.getInt("category_id"));
                gs.setUserid(rs.getString("user_id"));
                gs.setConditionid(rs.getString("condition_id"));
                gs.setDeliveryid(rs.getString("delivery_id"));

                // 名前情報
                gs.setCategoryName(rs.getString("category_name"));
                gs.setConditionName(rs.getString("condition_name"));
                gs.setDeliveryName(rs.getString("delivery_name"));
                gs.setUserName(rs.getString("user_name"));

                resultList.add(gs);
            }
        }

        return resultList;
    }

 // カテゴリ・商品名の両方に対応した検索メソッド
    public List<Goods> search(Integer categoryId, String keyword) throws Exception {

        StringBuilder sql = new StringBuilder();

        sql.append(
            "SELECT g.*, " +
            "c.category_name, " +
            "co.condition_name, " +
            "d.delivery_name, " +
            "u.user_name " +
            "FROM goods g " +
            "LEFT JOIN categories c ON g.category_id = c.category_id " +
            "LEFT JOIN conditions co ON g.condition_id = co.condition_id " +
            "LEFT JOIN deliveries d ON g.delivery_id = d.delivery_id " +
            "LEFT JOIN users u ON g.user_id = u.user_id " +
            "WHERE 1 = 1 "
        );

        // カテゴリが指定されている場合
        if (categoryId != null) {
            sql.append("AND g.category_id = ? ");
        }

        // キーワードが指定されている場合
        if (keyword != null && !keyword.isEmpty()) {
            sql.append("AND g.goods_name LIKE ? ");
        }

        sql.append("ORDER BY g.register_date DESC,g.register_date DESC");

        List<Goods> resultList = new ArrayList<>();

        try (Connection connection = DbConnection.open();
             PreparedStatement statement =
                 connection.prepareStatement(sql.toString())) {

            int index = 1;

            if (categoryId != null) {
                statement.setInt(index++, categoryId);
            }

            if (keyword != null && !keyword.isEmpty()) {
                statement.setString(index++, "%" + keyword + "%");
            }

            try (ResultSet rs = statement.executeQuery()) {
                while (rs.next()) {
                    Goods gs = new Goods();

                    gs.setGoodsid(rs.getString("goods_id"));
                    gs.setGoodsname(rs.getString("goods_name"));
                    gs.setPrice(rs.getInt("price"));

                    Timestamp ts = rs.getTimestamp("register_date");
                    gs.setRegisterdate(
                        ts != null ? ts.toLocalDateTime() : null
                    );

                    gs.setMemo(rs.getString("memo"));
                    gs.setStatus(rs.getBoolean("status"));

                    gs.setCategoryid(rs.getInt("category_id"));
                    gs.setUserid(rs.getString("user_id"));
                    gs.setConditionid(rs.getString("condition_id"));
                    gs.setDeliveryid(rs.getString("delivery_id"));

                    gs.setCategoryName(rs.getString("category_name"));
                    gs.setConditionName(rs.getString("condition_name"));
                    gs.setDeliveryName(rs.getString("delivery_name"));
                    gs.setUserName(rs.getString("user_name"));

                    resultList.add(gs);
                }
            }
        }

        return resultList;
    }

    // 商品IDから商品詳細を1件取得
    public Goods findById(String goodsid) throws Exception {

        String sql =
            "SELECT g.*, " +
            "c.category_name, " +
            "co.condition_name, " +
            "d.delivery_name, " +
            "u.user_name " +
            "FROM goods g " +
            "LEFT JOIN categories c ON g.category_id = c.category_id " +
            "LEFT JOIN conditions co ON g.condition_id = co.condition_id " +
            "LEFT JOIN deliveries d ON g.delivery_id = d.delivery_id " +
            "LEFT JOIN users u ON g.user_id = u.user_id " +
            "WHERE g.goods_id = ?";

        try (Connection connection = DbConnection.open();
             PreparedStatement statement = connection.prepareStatement(sql)) {

            statement.setString(1, goodsid);

            try (ResultSet rs = statement.executeQuery()) {

                if (rs.next()) {

                    Goods gs = new Goods();

                    // 商品情報
                    gs.setGoodsid(rs.getString("goods_id"));
                    gs.setGoodsname(rs.getString("goods_name"));
                    gs.setPrice(rs.getInt("price"));

                    Timestamp ts = rs.getTimestamp("register_date");
                    gs.setRegisterdate(
                        ts != null ? ts.toLocalDateTime() : null
                    );

                    gs.setMemo(rs.getString("memo"));
                    gs.setStatus(rs.getBoolean("status"));

                    // ID情報
                    gs.setCategoryid(rs.getInt("category_id"));
                    gs.setUserid(rs.getString("user_id"));
                    gs.setConditionid(rs.getString("condition_id"));
                    gs.setDeliveryid(rs.getString("delivery_id"));

                    // 名前情報
                    gs.setCategoryName(rs.getString("category_name"));
                    gs.setConditionName(rs.getString("condition_name"));
                    gs.setDeliveryName(rs.getString("delivery_name"));
                    gs.setUserName(rs.getString("user_name"));

                    return gs;
                }
            }
        }

        return null;
    }

	
}




