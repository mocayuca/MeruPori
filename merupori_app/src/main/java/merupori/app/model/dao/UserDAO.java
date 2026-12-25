package merupori.app.model.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import merupori.app.model.db.DbConnection;
import merupori.app.model.dto.User;

public class UserDAO {

	//ログイン用ユーザー検索
	public List<User> select(String name) throws Exception {

		try (Connection connection = DbConnection.open()) {

			String sql = "SELECT * FROM users WHERE user_name = ?";

			PreparedStatement statement = connection.prepareStatement(sql);

			statement.setString(1, name);

			ResultSet rs = statement.executeQuery();

			List<User> resultList = new ArrayList<>();

			while (rs.next()) {

				User user = new User();

				user.setUserId(rs.getString("user_id"));
				user.setUserName(rs.getString("user_name"));
				user.setUserPass(rs.getString("user_pass"));

				resultList.add(user);

			}
			return resultList;
		}
	}

	//ユーザーログイン用 findall
	public List<User> findall() throws Exception {

		try (Connection connection = DbConnection.open()) {
			//実行するSQLを作成する
			String sql = "SELECT * FROM users ";

			PreparedStatement statement = connection.prepareStatement(sql);

			ResultSet rs = statement.executeQuery();

			List<User> resultList = new ArrayList<>();
			while (rs.next()) {

				User user = new User();
				user.setUserId(rs.getString("user_id"));
				user.setUserName(rs.getString("user_name"));
				user.setUserPass(rs.getString("user_pass"));

				resultList.add(user);
			}
			return resultList;
		}
	}

	//新規ユーザー登録
	public void insert(User user) throws Exception {

		try (Connection connection = DbConnection.open()) {
			//実行するSQLを作成する
			String sql = "INSERT INTO users(user_name, user_pass) VALUES ( ?,?)";

			PreparedStatement statement = connection.prepareStatement(sql);

			
			statement.setString(1, user.getUserName());
			statement.setString(2, user.getUserPass());

			statement.executeUpdate();

		
		}
	}

	//管理者用ユーザー削除
	public void deleteUser(String[] deleteUserid) throws Exception {
		if (deleteUserid == null || deleteUserid.length == 0) {
			return;
		}

		String buyssql = "DELETE FROM buys WHERE user_id = ?";
		String goodssql = "DELETE FROM goods WHERE user_id = ?";
		String usersql = "DELETE FROM users WHERE user_id = ?";

		try (Connection connection = DbConnection.open();
				PreparedStatement buysstatement = connection.prepareStatement(buyssql);
				PreparedStatement goodsstatement = connection.prepareStatement(goodssql);
				PreparedStatement userstatement = connection.prepareStatement(usersql)) {

			for (String userid : deleteUserid) {
				
				buysstatement.setString(1, userid);
				buysstatement.addBatch();
				
				goodsstatement.setString(1, userid);
				goodsstatement.addBatch();

				userstatement.setString(1, userid);
				userstatement.addBatch();
			}

			
			buysstatement.executeBatch();
			goodsstatement.executeBatch();
			userstatement.executeBatch();
			
		}
	}

	// パスワード変更
	public boolean changePassword(
	        String userId,
	        String currentPassword,
	        String newPassword) throws Exception {

	    try (Connection connection = DbConnection.open()) {

	        String sql = "UPDATE users "
	                   + "SET user_pass = ? "
	                   + "WHERE user_id = ? AND user_pass = ?";

	        try (PreparedStatement statement =
	                connection.prepareStatement(sql)) {

	            statement.setString(1, newPassword);
	            statement.setString(2, userId);
	            statement.setString(3, currentPassword);

	            int result = statement.executeUpdate();

	            return result == 1;
	        }
	    }
	}
	
	
}
