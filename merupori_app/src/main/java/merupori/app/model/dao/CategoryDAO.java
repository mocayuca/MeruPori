package merupori.app.model.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import merupori.app.model.db.DbConnection;
import merupori.app.model.dto.Category;

public class CategoryDAO {
	//全件取得メソッド
	public List<Category> all() throws Exception {

		try (Connection connection = DbConnection.open()) {

			String sql = "SELECT * FROM categories";

			PreparedStatement statement = connection.prepareStatement(sql);

			ResultSet rs = statement.executeQuery();

			List<Category> resultList = new ArrayList<>();

			while (rs.next()) {
				Category category = new Category();
				category.setCategoryId(rs.getString("category_id"));
				category.setCategoryName(rs.getString("category_name"));

				resultList.add(category);
			}
			return resultList;
		}
	}

	//編集メソッド
	public void update(Category category) throws Exception {
		String sql = "UPDATE categories SET category_name = ? WHERE category_id = ?";

		try (Connection connection = DbConnection.open();
				PreparedStatement statement = connection.prepareStatement(sql)) {

			statement.setString(1, category.getCategoryName());
			statement.setInt(2, Integer.parseInt(category.getCategoryId()));

			statement.executeUpdate();
			
		}
	}

	

}
