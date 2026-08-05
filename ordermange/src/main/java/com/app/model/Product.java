package com.app.model;

public class Product {
	
	private int id, discountPercent,stockQuantity,minstocklevel;
	public String sku;
	private String name;
	private String category;
	private String brand;
	private String supplierEmail;
	private String description;
	private double price;
	
	public Product() {
		super();
	}


	public int getId() {
		return id;
	}

	public void setId(int id) {
		this.id = id;
	}

	public int getDiscountPercent() {
		return discountPercent;
	}

	public void setDiscountPercent(int discountPercent) {
		this.discountPercent = discountPercent;
	}


	public int getMinstocklevel() {
		return minstocklevel;
	}

	public void setMinstocklevel(int minstocklevel) {
		this.minstocklevel = minstocklevel;
	}

	public String getSku() {
		return sku;
	}

	public void setSku(String sku) {
		this.sku = sku;
	}

	public String getName() {
		return name;
	}

	public void setName(String name) {
		this.name = name;
	}

	public String getCategory() {
		return category;
	}

	public void setCategory(String category) {
		this.category = category;
	}

	public String getBrand() {
		return brand;
	}

	public void setBrand(String brand) {
		this.brand = brand;
	}

	public String getSupplierEmail() {
		return supplierEmail;
	}

	public void setSupplierEmail(String supplierEmail) {
		this.supplierEmail = supplierEmail;
	}

	public String getDescription() {
		return description;
	}

	public void setDescription(String description) {
		this.description = description;
	}

	public double getPrice() {
		return price;
	}

	public void setPrice(double price) {
		this.price = price;
	}

	public int getQuantity() {
		return stockQuantity;
	}

	public void setQuantity(int stockQuantity) {
		this.stockQuantity = stockQuantity;
	}
	
	
	

}