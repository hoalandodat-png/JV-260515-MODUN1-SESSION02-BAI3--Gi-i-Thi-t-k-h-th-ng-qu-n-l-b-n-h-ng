-- 1. Tạo database có tên SalesDB
CREATE DATABASE "SalesDB";
-- 2. Tạo schema có tên sales để nhóm các bảng
CREATE SCHEMA sales;
-- 3. Tạo bảng Customers (Bảng độc lập - Tạo trước)
CREATE TABLE sales.Customers (
                                 customer_id SERIAL PRIMARY KEY,              -- Số nguyên tự tăng, khóa chính
                                 first_name VARCHAR(50) NOT NULL,             -- Tên, tối đa 50 ký tự, không được để trống
                                 last_name VARCHAR(50) NOT NULL,              -- Họ, tối đa 50 ký tự, không được để trống
                                 email VARCHAR(255) NOT NULL UNIQUE,          -- Email, không trùng nhau, không được để trống
                                 phone VARCHAR(20)                            -- Số điện thoại (có thể bỏ trống)
);
-- 4. Tạo bảng Products (Bảng độc lập - Tạo trước)
CREATE TABLE sales.Products (
                                product_id SERIAL PRIMARY KEY,               -- Số nguyên tự tăng, khóa chính
                                product_name VARCHAR(100) NOT NULL,          -- Tên sản phẩm, tối đa 100 ký tự, không bỏ trống
                                price NUMERIC(10, 2) NOT NULL,               -- Giá sản phẩm (Dùng NUMERIC thay cho REAL để tối ưu tiền tệ không bị lệch số thập phân)
                                stock_quantity INT NOT NULL                  -- Số lượng kho, kiểu số nguyên, không bỏ trống
);
-- 5. Tạo bảng Orders (Phụ thuộc vào bảng Customers qua khóa ngoại)
CREATE TABLE sales.Orders (
                              order_id SERIAL PRIMARY KEY,                 -- Số nguyên tự tăng, khóa chính
                              customer_id INT NOT NULL,                    -- Kiểu INT tương ứng với cột customer_id của bảng cha
                              order_date TIMESTAMP NOT NULL DEFAULT NOW(), -- Ngày đặt hàng, không được bỏ trống (Mặc định lấy giờ hiện tại)

    -- Khai báo khóa ngoại tham chiếu đến bảng Customers
                              CONSTRAINT fk_orders_customers
                                  FOREIGN KEY (customer_id) REFERENCES sales.Customers(customer_id)
);
CREATE TABLE sales.OrderItems (
                                  order_item_id SERIAL PRIMARY KEY,            -- Số nguyên tự tăng, khóa chính
                                  order_id INT NOT NULL,                       -- Khóa ngoại tham chiếu Orders
                                  product_id INT NOT NULL,                     -- Khóa ngoại tham chiếu Products
                                  quantity INT NOT NULL,                       -- Số lượng sản phẩm trong đơn, không bỏ trống

    -- Ràng buộc CHECK: số lượng sản phẩm trong đơn không được nhỏ hơn 1
                                  CONSTRAINT chk_quantity_min CHECK (quantity >= 1),

    -- Khai báo các khóa ngoại
                                  CONSTRAINT fk_items_orders
                                      FOREIGN KEY (order_id) REFERENCES sales.Orders(order_id),

                                  CONSTRAINT fk_items_products
                                      FOREIGN KEY (product_id) REFERENCES sales.Products(product_id)
);