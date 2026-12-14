package merupori.app.model.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import merupori.app.model.dto.Category;

public class CategoryDAO {
	//全件取得メソッド
	public List<Category> all(String id) throws Exception{
		
		Connection connection = getConnection();
		
		String sql = "SELECT * FROM categwory = ?";
		
		PreparedStatement statement = connection.prepareStatement(sql);
		
		ResultSet rs = statement.executeQuery();
		
		List<Category> resultList = new ArrayList<>();
		
		while (rs.next()) {
			Category category = new Category();
			category.setCategoryId(rs.getString("categoryid"));
			category.setCategoryName(rs.getString("categoryname"));
			
			resultList.add(category);
		}
		return resultList;
	}
	
	//編集メソッド(修正前）
	public void insert(Category caategory) throws Exception{
		
		Connection connection = getConnection();
		
		String sql = "UPDATE * FROM category";
				
		PreparedStatement statement = connection.prepareStatement(sql);
		
		statement.executeUpdate();
		
		connection.commit();
		
		
	}
	

}
