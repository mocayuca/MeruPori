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

	public List<Goods> select(String goodsId) throws Exception{
		Connection connection = DbConnection.open();
		
		String sql = "SELECT * FROM goods WHERE goodsName LIKE ? "
				+ "AND categoryId = ? AND conditionId = ? AND price >= ? AND price <= ?";
		
		PreparedStatement statement = connection.prepareStatement(sql);
		
		statement.setString(4, goodsId);
		
		ResultSet rs = statement.executeQuery();
		
		List<Goods> resultList = new ArrayList<>();
		while (rs.next()) {
			Goods gs = new Goods();
			gs.setGoodsid(rs.getString("goodsId"));
			gs.setGoodsname(rs.getString("goodsName"));
			gs.setPrice(rs.getInt("price"));
			Timestamp ts = rs.getTimestamp("registerDate");
			gs.setRegisterdate(ts != null ? ts.toLocalDateTime() : null);
			gs.setMemo(rs.getString("memo"));
			gs.setStatus(rs.getBoolean("status"));
			gs.setCategoryid(rs.getString("categoryId"));
			gs.setUserid(rs.getString("userId"));
			gs.setConditionid(rs.getString("conditionId"));
			gs.setDeriveryid(rs.getString("deriveryId"));
		
			resultList.add(gs);
		}
		return resultList;
	}
}
