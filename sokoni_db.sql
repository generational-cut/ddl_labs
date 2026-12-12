PRAGMA foreign_keys=OFF;
BEGIN TRANSACTION;
CREATE TABLE categories (
  category_no INTEGER PRIMARY KEY AUTOINCREMENT,
  category_name TEXT NOT NULL UNIQUE CHECK (length(trim(category_name)) > 0),
  description TEXT
);
INSERT INTO categories VALUES(1,'Beverages','Tea, coffee and soft drinks');
INSERT INTO categories VALUES(2,'Flour',NULL);
INSERT INTO categories VALUES(3,'Household','Cleaning and home items');
CREATE TABLE products (
  product_no INTEGER PRIMARY KEY AUTOINCREMENT,
  product_code TEXT NOT NULL UNIQUE,
  product_name TEXT NOT NULL CHECK (length(trim(product_name)) > 0),
  unit_price_kes NUMERIC(10,2) NOT NULL CHECK (unit_price_kes > 0),
  qty_in_stock INTEGER NOT NULL DEFAULT 0 CHECK (qty_in_stock >= 0),
  category_no INTEGER NOT NULL,
  FOREIGN KEY (category_no) REFERENCES categories(category_no)
);
INSERT INTO products VALUES(1,'BEV-001','Tea leaves 250g',150,40,1);
INSERT INTO products VALUES(2,'BEV-002','Instant coffee 50g',320,25,1);
INSERT INTO products VALUES(3,'FLR-001','Maize flour 2kg',180,60,2);
INSERT INTO products VALUES(4,'FLR-002','Wheat flour 2kg',210,35,2);
INSERT INTO products VALUES(5,'HSE-001','Bar soap 800g',220,30,3);
CREATE TABLE customers (
  customer_no INTEGER PRIMARY KEY AUTOINCREMENT,
  full_name TEXT NOT NULL CHECK (length(trim(full_name)) > 0),
  email TEXT UNIQUE,
  phone TEXT NOT NULL
);
INSERT INTO customers VALUES(1,'Grace Achieng','grace.achieng@example.com','0744 000 401');
INSERT INTO customers VALUES(2,'Peter Mutua',NULL,'0744 000 402');
INSERT INTO customers VALUES(3,'Lucy Wairimu','luy.w@example.com','0744 000 403');
CREATE TABLE order_items (
order_no INTEGER NOT NULL,
product_no INTEGER NOT NULL,
quantity INTEGER NOT NULL CHECK (quantity > 0),
unit_price_KES NUMERIC(10,2) NOT NULL CHECK (unit_price_KES > 0),
PRIMARY KEY (order_no, product_no),
FOREIGN KEY (order_no) REFERENCES orders(order_no),
FOREIGN KEY (product_no) REFERENCES products(product_no)
);
INSERT INTO order_items VALUES(1,1,2,150);
INSERT INTO order_items VALUES(1,3,1,180);
INSERT INTO order_items VALUES(2,5,3,220);
INSERT INTO order_items VALUES(3,2,1,320);
INSERT INTO order_items VALUES(3,4,2,210);
INSERT INTO order_items VALUES(4,1,1,150);
CREATE TABLE staff (
  staff_no INTEGER PRIMARY KEY AUTOINCREMENT,
  full_name TEXT NOT NULL CHECK (length(trim(full_name)) > 0),
  role TEXT NOT NULL
);
INSERT INTO staff VALUES(1,'Joseph KARIUKI','cashier');
INSERT INTO staff VALUES(2,'Ann Moraa','manager');
CREATE TABLE orders (
  order_no INTEGER PRIMARY KEY AUTOINCREMENT,
  customer_no INTEGER NOT NULL,
  staff_no INTEGER,
  ordered_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
  status TEXT NOT NULL DEFAULT 'pending'
    CHECK (status IN ('pending','paid','shipped','cancelled')),
  FOREIGN KEY (customer_no) REFERENCES customers(customer_no),
  FOREIGN KEY (staff_no) REFERENCES staff(staff_no)
);
INSERT INTO orders VALUES(1,1,1,'2026-12-09 10:30:00','paid');
INSERT INTO orders VALUES(2,2,1,'2026-12-10 14:05:00','shipped');
INSERT INTO orders VALUES(3,1,NULL,'2026-12-11 09:15:00','pending');
INSERT INTO orders VALUES(4,3,2,'2026-12-11 11:40:00','cancelled');
INSERT INTO orders VALUES(5,2,NULL,'2026-12-12 21:25:55','pending');
DELETE FROM sqlite_sequence;
INSERT INTO sqlite_sequence VALUES('categories',3);
INSERT INTO sqlite_sequence VALUES('products',5);
INSERT INTO sqlite_sequence VALUES('customers',3);
INSERT INTO sqlite_sequence VALUES('staff',2);
INSERT INTO sqlite_sequence VALUES('orders',5);
COMMIT;
