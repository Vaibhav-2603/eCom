package entity;

import jakarta.persistence.*;

@Entity
public class Product {

    // ================= PRIMARY KEY =================

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    // ================= BASIC FIELDS =================

    @Column(nullable = false)
    private String name;

    @Column(length = 1000)
    private String description;

    private double price;

    private int stock;

    // ================= NEW FIELDS =================

    @Column(nullable = false)
    private String category;

    @Column(nullable = false)
    private String brand;

    private String imageUrl;

    // ================= RELATION =================

    @ManyToOne
    @JoinColumn(name = "vendor_id")
    private User vendor;

    // ================= CONSTRUCTORS =================

    public Product() {
    }

    public Product(String name,
                   String description,
                   double price,
                   int stock,
                   String category,
                   String brand,
                   String imageUrl,
                   User vendor) {

        this.name = name;
        this.description = description;
        this.price = price;
        this.stock = stock;
        this.category = category;
        this.brand = brand;
        this.imageUrl = imageUrl;
        this.vendor = vendor;
    }

    // ================= GETTERS =================

    public Long getId() {
        return id;
    }

    public String getName() {
        return name;
    }

    public String getDescription() {
        return description;
    }

    public double getPrice() {
        return price;
    }

    public int getStock() {
        return stock;
    }

    public String getCategory() {
        return category;
    }

    public String getBrand() {
        return brand;
    }

    public String getImageUrl() {
        return imageUrl;
    }

    public User getVendor() {
        return vendor;
    }

    // ================= SETTERS =================

    public void setId(Long id) {
        this.id = id;
    }

    public void setName(String name) {
        this.name = name;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public void setPrice(double price) {
        this.price = price;
    }

    public void setStock(int stock) {
        this.stock = stock;
    }

    public void setCategory(String category) {
        this.category = category;
    }

    public void setBrand(String brand) {
        this.brand = brand;
    }

    public void setImageUrl(String imageUrl) {
        this.imageUrl = imageUrl;
    }

    public void setVendor(User vendor) {
        this.vendor = vendor;
    }

    // ================= TO STRING =================

    @Override
    public String toString() {
        return "Product{" +
                "id=" + id +
                ", name='" + name + '\'' +
                ", description='" + description + '\'' +
                ", price=" + price +
                ", stock=" + stock +
                ", category='" + category + '\'' +
                ", brand='" + brand + '\'' +
                ", imageUrl='" + imageUrl + '\'' +
                '}';
    }
}