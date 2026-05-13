package com.model;

public class Inventory {
    private int id;
    private String itemName;
    private String category;
    private String currentQuantity;
    private String minQuantity;
    private double unitPrice;
    private String lastUpdated;

    // Constructor
    public Inventory() {}

    // Getters and Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getItemName() { return itemName; }
    public void setItemName(String itemName) { this.itemName = itemName; }

    public String getCategory() { return category; }
    public void setCategory(String category) { this.category = category; }

    public String getCurrentQuantity() { return currentQuantity; }
    public void setCurrentQuantity(String currentQuantity) { this.currentQuantity = currentQuantity; }

    public String getMinQuantity() { return minQuantity; }
    public void setMinQuantity(String minQuantity) { this.minQuantity = minQuantity; }

    public double getUnitPrice() { return unitPrice; }
    public void setUnitPrice(double unitPrice) { this.unitPrice = unitPrice; }

    public String getLastUpdated() { return lastUpdated; }
    public void setLastUpdated(String lastUpdated) { this.lastUpdated = lastUpdated; }
}
