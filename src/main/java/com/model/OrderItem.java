package com.model;

public class OrderItem {
    private int id;
    private int orderId;
    private int itemId;
    private int quantity;
    private double price;
    private String kitchenNotes;

    // Constructor
    public OrderItem() {}

    // Getters and Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public int getOrderId() { return orderId; }
    public void setOrderId(int orderId) { this.orderId = orderId; }

    public int getItemId() { return itemId; }
    public void setItemId(int itemId) { this.itemId = itemId; }

    public int getQuantity() { return quantity; }
    public void setQuantity(int quantity) { this.quantity = quantity; }

    public double getPrice() { return price; }
    public void setPrice(double price) { this.price = price; }

    public String getKitchenNotes() { return kitchenNotes; }
    public void setKitchenNotes(String kitchenNotes) { this.kitchenNotes = kitchenNotes; }
}
