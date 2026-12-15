package merupori.app.model.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import merupori.app.model.db.DbConnection;
import merupori.app.model.dto.Admin;

public class AdminDAO {
	//selectを実行するメソッド
	public List<Admin> select(String name) throws Exception {
		//データベース接続する
		Connection connection = DbConnection.open();
		//実行するSQLを作成する
		String sql = "SELECT * FROM admins WHERE admin_name = ?";
		//ステートメントの取得する
		PreparedStatement statement = connection.prepareStatement(sql);
		//ステートメントのプレースホルダーに変数を格納する
		statement.setString(1, name);
		//SQLを実行する
		ResultSet rs = statement.executeQuery();
		//検索結果を受け取り1行ずつ読み込む
		List<Admin> resultList = new ArrayList<>();
		while (rs.next()) {
			//検索結果１レコードの内容を取得しJabaBeanに格納する
			Admin admin = new Admin();
			admin.setAdminid(rs.getString("admin_id"));
			admin.setAdminname(rs.getString("admin_name"));
			admin.setAdminpass(rs.getString("admin_pass"));

			//検索結果をListへ格納
			resultList.add(admin);
		}
		return resultList;
	}
}
