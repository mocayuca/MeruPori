package merupori.app.model.dto;

import java.time.LocalDateTime;

public class Buy {
	
	private String buyId;
	private String userId;
	private String goodsId;
	private LocalDateTime buyDate;
	private String pickup_point;
	
	
	public String getPickup_point() {
		return pickup_point;
	}
	public void setPickup_point(String pickup_point) {
		this.pickup_point = pickup_point;
	}
	public String getBuyId() {
		return buyId;
	}
	public void setBuyId(String buyId) {
		this.buyId = buyId;
	}
	public String getUserId() {
		return userId;
	}
	public void setUserId(String userId) {
		this.userId = userId;
	}
	public String getGoodsId() {
		return goodsId;
	}
	public void setGoodsId(String goodsId) {
		this.goodsId = goodsId;
	}
	public LocalDateTime getBuyDate() {
		return buyDate;
	}
	public void setBuyDate(LocalDateTime buyDate) {
		this.buyDate = buyDate;
	}
	
	
	

}
