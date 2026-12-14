package merupori.app.model.db;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public final class DbConnection {
	//インスタンス生成させたくない場合に利用（例:Math)
	private DbConnection() {
		
	}
	public static Connection open() throws SQLException{
		String id = System.getenv("MERUPORI_DB_ID");
		String name = System.getenv("MERUPORI_DB_NAME");
		String password = System.getenv("MERUPORI_DB_PASSWORD");
		System.out.println(id + "\n" + name + "\n" + password);
		//必須ではない
		if(id== null || id.isBlank()
				|| name== null || name.isBlank()
				|| password == null) {
			throw new SQLException("MERUPORI_DB_ID/MERUPORI_DB_NAME/"
					+"MERUPORI_DB_PASSWORD を設定してください");
		}
		
		//なぜかこれ書かないとJDBC読み込まない。
		try {
			Class.forName("org.postgresql.Driver");
		}catch (ClassNotFoundException e) {
			throw new SQLException(
					"PostgreSQL JDBC ドライバーが見つかりません",e);
			
		}
		return DriverManager.getConnection(id,name,password);
		}
	}