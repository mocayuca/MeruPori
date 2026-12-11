package merupori.app.model.db;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public final class DbConnection {
	//インスタンス生成させたくない場合に利用（例:Math)
	private DbConnection() {
		
	}
	public static Connection open() throws SQLException{
		String url = System.getenv("INVENTORY_DB_URL");
		String user = System.getenv("INVENTORY_DB_USER");
		String password = System.getenv("INVENTORY_DB_PASSWORD");
		System.out.println(url + "\n" + user + "\n" + password);
		//必須ではない
		if(url== null || url.isBlank()
				|| user== null || user.isBlank()
				|| password == null) {
			throw new SQLException("INVENTORY_DB_URL/INVENTORY_DB_USER/"
					+"INVENTORY_DB_PASSWORD を設定してください");
		}
		
		//なぜかこれ書かないとJDBC読み込まない。
		try {
			Class.forName("org.postgresql.Driver");
		}catch (ClassNotFoundException e) {
			throw new SQLException(
					"PostgreSQL JDBC ドライバーが見つかりません",e);
			
		}
		return DriverManager.getConnection(url,user,password);
		}
	}