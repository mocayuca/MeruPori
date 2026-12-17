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
}
