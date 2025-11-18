-- database
create database eecohm_store;
\c eecohm_store;

-- suppliers
create table suppliers (
    id VARCHAR PRIMARY KEY,
    name VARCHAR,
    contact_name VARCHAR,
    phone VARCHAR,
    email VARCHAR,
    address VARCHAR
);
insert into suppliers (id, name, contact_name, phone, email, address) values
('sup001', 'global supplies inc.', 'alice johnson', '1234567890', 'alice@globalsupplies.com', '123 market street'),
('sup002', 'techwhale ltd.', 'bob smith', '0987654321', 'bob@techwhale.com', '456 tech avenue');
Select * from suppliers;


-- customers
create table customers (
    id VARCHAR PRIMARY KEY,
    name VARCHAR,
    phone VARCHAR,
    email VARCHAR,
    address VARCHAR
);
insert into customers (id, name, phone, email, address) values
('cus001', 'john doe', '5551234567', 'john@example.com', '789 elm street'),
('cus002', 'jane smith', '5559876543', 'jane@example.com', '321 oak avenue');
Select * from customers;



-- categories
create table categories (
    id VARCHAR PRIMARY KEY,
    name VARCHAR,
    description VARCHAR
);
insert into categories (id, name, description) values
('cat001', 'electronics', 'electronic items and gadgets'),
('cat002', 'stationery', 'office and school supplies');
Select * from categories;



-- products
CREATE TABLE products (
    id VARCHAR PRIMARY KEY,
    name VARCHAR,
    price DECIMAL,
    category_id VARCHAR REFERENCES categories(id),
    stock_quantity INT,
    description VARCHAR
);
insert into products (id, name, price, category_id, stock_quantity, description) values
('prd001', 'wireless mouse', 25.99, 'cat001', 150, 'ergonomic wireless mouse'),
('prd002', 'notebook', 3.50, 'cat002', 500, 'college-ruled notebook');
select * from products;



-- purchases
CREATE TABLE purchases (
    id VARCHAR PRIMARY KEY,
    supplier_id VARCHAR REFERENCES suppliers(id),
    rate DECIMAL,
    quantity INT,
    transaction_date DATE,
    product_id VARCHAR REFERENCES products(id)
);
insert into purchases (id, supplier_id, product_id, rate, quantity, transaction_date) values
('pur001', 'sup001', 'prd001', 20.00, 100, '2025-09-01'),
('pur002', 'sup002', 'prd002', 2.50, 300, '2025-09-03');
select * from purchases;


-- sales
CREATE TABLE sales (
    id VARCHAR PRIMARY KEY,
    product_id VARCHAR REFERENCES products(id),
    qty INT,
    rate DECIMAL,
    amount DECIMAL,
    sale_date DATE,
    customer_id VARCHAR REFERENCES customers(id)
);
insert into sales (id, product_id, customer_id, qty, rate, amount, sale_date) values
('sal001', 'prd001', 'cus001', 2, 25.99, 51.98, '2025-09-10'),
('sal002', 'prd002', 'cus002', 10, 3.50, 35.00, '2025-09-11');
select * from sales;



-- employees
CREATE TABLE employees (
    id VARCHAR PRIMARY KEY,
    name VARCHAR,
    position VARCHAR,
    phone VARCHAR,
    email VARCHAR
);
insert into employees (id, name, position, phone, email) values
('emp001', 'michael scott', 'sales manager', '5551112222', 'michael@eecohmstore.com'),
('emp002', 'pam beesly', 'receptionist', '5553334444', 'pam@eecohmstore.com');
select * from employees;



-- returns
CREATE TABLE returns (
    id VARCHAR PRIMARY KEY,
    sale_id VARCHAR REFERENCES sales(id),
    return_date DATE,
    reason VARCHAR
);
insert into returns (id, sale_id, return_date, reason) values
('ret001', 'sal002', '2025-09-13', 'damaged notebook');
select * returns;



--Sales with Product and Customer Info
SELECT 
    s.id AS sale_id,
    p.name AS product_name,
    c.name AS customer_name,
    s.qty,
    s.rate,
    s.amount,
    s.sale_date
FROM sales s
INNER JOIN products p ON s.product_id = p.id
INNER JOIN customers c ON s.customer_id = c.id;


--Purchases with Supplier and Product Info
SELECT 
    pu.id AS purchase_id,
    su.name AS supplier_name,
    pr.name AS product_name,
    pu.quantity,
    pu.rate,
    pu.transaction_date
FROM purchases pu
INNER JOIN suppliers su ON pu.supplier_id = su.id
INNER JOIN products pr ON pu.product_id = pr.id;


--Products with Category Info
SELECT 
    p.id AS product_id,
    p.name AS product_name,
    c.name AS category_name,
    p.price,
    p.stock_quantity
FROM products p
INNER JOIN categories c ON p.category_id = c.id;


--Returns with Sales and Customer Info
SELECT 
    r.id AS return_id,
    r.return_date,
    r.reason,
    s.id AS sale_id,
    c.name AS customer_name,
    p.name AS product_name
FROM returns r
INNER JOIN sales s ON r.sale_id = s.id
INNER JOIN customers c ON s.customer_id = c.id
INNER JOIN products p ON s.product_id = p.id;


--All Sales with Product, Customer, and Category Info
SELECT 
    s.id AS sale_id,
    p.name AS product_name,
    cat.name AS category_name,
    c.name AS customer_name,
    s.qty,
    s.amount
FROM sales s
INNER JOIN products p ON s.product_id = p.id
INNER JOIN categories cat ON p.category_id = cat.id
INNER JOIN customers c ON s.customer_id = c.id;


