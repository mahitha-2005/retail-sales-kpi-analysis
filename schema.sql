PRAGMA foreign_keys = ON;
CREATE TABLE categories(category_id INTEGER PRIMARY KEY, category_name TEXT NOT NULL UNIQUE);
CREATE TABLE products(product_id INTEGER PRIMARY KEY, category_id INTEGER NOT NULL REFERENCES categories(category_id), product_name TEXT NOT NULL UNIQUE, price INTEGER NOT NULL CHECK(typeof(price)='integer' AND price>=0));
CREATE TABLE sales(sale_id INTEGER PRIMARY KEY, product_id INTEGER NOT NULL REFERENCES products(product_id), sale_date TEXT NOT NULL CHECK(length(sale_date)=10 AND date(sale_date,'+0 days') IS NOT NULL AND date(sale_date,'+0 days')=sale_date), region TEXT, quantity INTEGER NOT NULL CHECK(typeof(quantity)='integer' AND quantity>0), unit_price INTEGER NOT NULL CHECK(typeof(unit_price)='integer' AND unit_price>=0));
INSERT INTO categories VALUES (1,'Stationery'),(2,'Electronics'),(3,'Accessories');
INSERT INTO products VALUES (1,1,'Notebook',60),(2,1,'Pen',20),(3,2,'Mouse',500),(4,2,'Keyboard',800),(5,3,'Pouch',150),(6,3,'Bottle',250);
INSERT INTO sales VALUES
(1,1,'2026-01-01','North',2,60),(2,2,'2026-01-02','South',5,20),(3,3,'2026-01-03','North',1,500),(4,4,'2026-01-04','East',1,800),(5,1,'2026-01-05','South',3,60),(6,2,'2026-01-06',NULL,4,20),(7,3,'2026-01-07','East',2,500),(8,4,'2026-01-08','North',1,800),(9,1,'2026-01-09','East',4,60),(10,2,'2026-01-10','North',10,20),(11,3,'2026-01-11','South',1,500),(12,4,'2026-01-12','South',2,800),(13,1,'2026-01-13','North',1,60),(14,2,'2026-01-14','East',3,20),(15,3,'2026-01-15','South',2,500);
