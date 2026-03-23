CREATE TABLE customers (
customer_id VARCHAR(10) PRIMARY KEY,
customer_name VARCHAR(100) NOT NULL,
customer_email VARCHAR(100),
customer_city VARCHAR(50)
);

CREATE TABLE products (
product_id VARCHAR(10) PRIMARY KEY,
product_name VARCHAR(100) NOT NULL,
category VARCHAR(50),
unit_price DECIMAL(10,2)
);

CREATE TABLE sales_reps (
sales_rep_id VARCHAR(10) PRIMARY KEY,
sales_rep_name VARCHAR(100) NOT NULL,
sales_rep_email VARCHAR(100)
);

CREATE TABLE orders (
order_id VARCHAR(10) PRIMARY KEY,
customer_id VARCHAR(10),
sales_rep_id VARCHAR(10),
order_date DATE,
FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
FOREIGN KEY (sales_rep_id) REFERENCES sales_reps(sales_rep_id)
);

CREATE TABLE order_items (
order_id VARCHAR(10),
product_id VARCHAR(10),
quantity INT,
PRIMARY KEY (order_id, product_id),
FOREIGN KEY (order_id) REFERENCES orders(order_id),
FOREIGN KEY (product_id) REFERENCES products(product_id)
);

INSERT INTO customers VALUES
('C001','Rahul Sharma','rahul@gmail.com','Mumbai'),
('C002','Anita Patel','anita@gmail.com','Delhi'),
('C003','Vikram Singh','vikram@gmail.com','Bangalore'),
('C004','Sara Khan','sara@gmail.com','Mumbai'),
('C005','Arjun Mehta','arjun@gmail.com','Pune');

INSERT INTO products VALUES
('P001','Laptop','Electronics',75000),
('P002','Headphones','Electronics',3000),
('P003','Office Chair','Furniture',8500),
('P004','Monitor','Electronics',12000),
('P005','Keyboard','Electronics',1500);