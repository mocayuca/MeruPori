package merupori.app.model.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

import merupori.app.model.db.DbConnection;
import merupori.app.model.dto.Buy;

public class PostgresBuyDao {
	
	public List<Buy> findAll(String userId){
		List<Buy> buyList = new ArrayList<>();
		
		String sql = "SELECT buy_id, user_id, goods_id, category_id, buy_date FROM "
				+ "buys WHERE user_id = ? ORDER BY buy_date ASC";
		
		try(Connection connection = DbConnection.open();
		PreparedStatement statement = connection.prepareStatement(sql)) {
		
		statement.setString(1, userId);
		
		try(ResultSet rs = statement.executeQuery()){
			while(rs.next()) {
				Buy buy = new Buy();
				buy.setBuyId(rs.getString("buyId"));
				buy.setUserId(rs.getString("userId"));
				buy.setGoodsId(rs.getString("goodsId"));
				Timestamp ts = rs.getTimestamp("buyDate");
				LocalDateTime buyDate = (ts != null) ? ts.toLocalDateTime() : null;
				buy.setBuyDate(buyDate);
				buyList.add(buy);
			}
		}	
			} catch(SQLException e) {
				e.printStackTrace();
		}
		
		return buyList;
	}
}

	
		



