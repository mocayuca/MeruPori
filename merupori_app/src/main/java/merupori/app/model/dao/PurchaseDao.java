package merupori.app.model.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import merupori.app.model.db.DbConnection;
import merupori.app.model.dto.Buy;

public class PurchaseDao {

	public boolean insert(Buy buy) {
		
		String sql = "INSERT INTO buys"
				+ "(buy_id, user_id, goods_id, buy_date)"
				+ "VALUES (?, ?, ?, ?)";
		
        try (Connection con = DbConnection.open();
                PreparedStatement ps = con.prepareStatement(sql)) {

               ps.setString(1, buy.getBuyId());
               ps.setString(2, buy.getUserId());
               ps.setString(3, buy.getGoodsId());
               ps.setObject(4, buy.getBuyDate());

               int result = ps.executeUpdate();

               return result > 0;

           } catch (SQLException e) {
               e.printStackTrace();
               return false;
           }
	}
}
