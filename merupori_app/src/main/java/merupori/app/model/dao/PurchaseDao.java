package merupori.app.model.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import merupori.app.model.db.DbConnection;
import merupori.app.model.dto.Buy;

public class PurchaseDao {

	public boolean insert(Buy buy) {
		
		String sql = "INSERT INTO buys"
				+ "(user_id, goods_id, buy_date, pickup_point)"
				+ "VALUES (?, ?, ?, ?)";
		
        try (Connection con = DbConnection.open();
                PreparedStatement ps = con.prepareStatement(sql)) {

               ps.setString(1, buy.getUserId());
               ps.setString(2, buy.getGoodsId());
               ps.setObject(3, buy.getBuyDate());
               ps.setString(4, buy.getPickup_point());

               int result = ps.executeUpdate();

               return result > 0;

           } catch (SQLException e) {
               e.printStackTrace();
               return false;
           }
	}
}
