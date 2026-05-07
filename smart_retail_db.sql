
CREATE DATABASE smart_retail_db;
USE smart_retail_db;

-- 1 roles (parent)
CREATE TABLE roles (
    id INT AUTO_INCREMENT PRIMARY KEY,
    role_name VARCHAR(50),
    description VARCHAR(100)
);

-- 2 users (child)
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50),
    email VARCHAR(100),
    password VARCHAR(100),
    role_id INT,
    created_at TIMESTAMP,
    FOREIGN KEY (role_id) REFERENCES roles(id)
    ON DELETE SET NULL
    ON UPDATE CASCADE
);

-- 3 permissions 
CREATE TABLE permissions (
    id INT AUTO_INCREMENT PRIMARY KEY,
    permission_name VARCHAR(50)
);

-- 4  role_permissions
CREATE TABLE role_permissions (
    id INT AUTO_INCREMENT PRIMARY KEY,
    role_id INT,
    permission_id INT,
    FOREIGN KEY (role_id) REFERENCES roles(id),
    FOREIGN KEY (permission_id) REFERENCES permissions(id)
);

-- 5 customers
CREATE TABLE customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50),
    mobile VARCHAR(15),
    email VARCHAR(100),
    created_at TIMESTAMP
);

-- 6  customer_addresses
CREATE TABLE customer_addresses (
    id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    address_line VARCHAR(100),
    city VARCHAR(50),
    state VARCHAR(50),
    pincode VARCHAR(10),
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);

-- 7 vendors
CREATE TABLE vendors (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50),
    contact_person VARCHAR(50),
    mobile VARCHAR(15),
    email VARCHAR(100)
);

-- 8  categories
CREATE TABLE categories (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50),
    description VARCHAR(100)
);

-- 9  subcategories
CREATE TABLE subcategories (
    id INT AUTO_INCREMENT PRIMARY KEY,
    category_id INT,
    name VARCHAR(50),
    FOREIGN KEY (category_id) REFERENCES categories(id)
);

-- 10  brands
CREATE TABLE brands (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50)
);

-- 11 products
CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50),
    category_id INT,
    subcategory_id INT,
    brand_id INT,
    description VARCHAR(100),
    FOREIGN KEY (category_id) REFERENCES categories(id),
    FOREIGN KEY (subcategory_id) REFERENCES subcategories(id),
    FOREIGN KEY (brand_id) REFERENCES brands(id)
);

-- 12  product_variants
CREATE TABLE product_variants (
    id INT AUTO_INCREMENT PRIMARY KEY,
    product_id INT,
    size ENUM('XS','S','M','L','XL','XXL'),
    color ENUM('Red','Blue','Green','Black','White'),
    sku VARCHAR(20),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

-- 13  warehouses
CREATE TABLE warehouses (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50),
    location VARCHAR(50)
);

--  14 inventory
CREATE TABLE inventory (
    id INT AUTO_INCREMENT PRIMARY KEY,
    product_variant_id INT,
    quantity INT,
    warehouse_id INT,
    FOREIGN KEY (product_variant_id) REFERENCES product_variants(id),
    FOREIGN KEY (warehouse_id) REFERENCES warehouses(id)
);

-- 15 orders
CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    user_id INT,
    total_amount DECIMAL(10,2),
    status ENUM('pending','confirmed','shipped','delivered','cancelled'),
    created_at TIMESTAMP,
    FOREIGN KEY (customer_id) REFERENCES customers(id),
    FOREIGN KEY (user_id) REFERENCES users(id)
);

-- 16  order_items
CREATE TABLE order_items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    product_variant_id INT,
    quantity INT,
    price DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_variant_id) REFERENCES product_variants(id)
);

-- 17 order_status_history
CREATE TABLE order_status_history (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    status ENUM('pending','confirmed','shipped','delivered','cancelled'),
    updated_at TIMESTAMP,
    FOREIGN KEY (order_id) REFERENCES orders(id)
);

-- 18  payment_methods
CREATE TABLE payment_methods (
    id INT AUTO_INCREMENT PRIMARY KEY,
    method_name ENUM('cash','card','upi','netbanking')
);

-- 19 payments
CREATE TABLE payments (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    amount DECIMAL(10,2),
    payment_method_id INT,
    status ENUM('pending','paid','failed','refunded'),
    paid_at TIMESTAMP,
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (payment_method_id) REFERENCES payment_methods(id)
);

-- 20 purchases
CREATE TABLE purchases (
    id INT AUTO_INCREMENT PRIMARY KEY,
    vendor_id INT,
    total_amount DECIMAL(10,2),
    created_at TIMESTAMP,
    FOREIGN KEY (vendor_id) REFERENCES vendors(id)
);

-- 21 purchase_items
CREATE TABLE purchase_items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    purchase_id INT,
    product_variant_id INT,
    quantity INT,
    cost_price DECIMAL(10,2),
    FOREIGN KEY (purchase_id) REFERENCES purchases(id),
    FOREIGN KEY (product_variant_id) REFERENCES product_variants(id)
);

-- 22 coupons
CREATE TABLE coupons (
    id INT AUTO_INCREMENT PRIMARY KEY,
    code VARCHAR(50),
    discount_type ENUM('percentage','flat'),
    discount_value DECIMAL(10,2),
    expiry_date DATE
);

-- 23 order_coupons
CREATE TABLE order_coupons (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    coupon_id INT,
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (coupon_id) REFERENCES coupons(id)
);

-- 24 activity_logs
CREATE TABLE activity_logs (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    action ENUM('login','logout','create','update','delete'),
    created_at TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id)
);

-- audit_logs
CREATE TABLE audit_logs (
    id INT AUTO_INCREMENT PRIMARY KEY,
    table_name VARCHAR(50),
    record_id INT,
    action ENUM('insert','update','delete'),
    changed_at TIMESTAMP
);