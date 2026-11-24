CREATE USER sales_rep PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER warehouse_mgr PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_user PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE customers (
  id SERIAL PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  email VARCHAR(255) UNIQUE NOT NULL,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
ALTER TABLE customers ADD COLUMN status VARCHAR(20) NOT NULL DEFAULT 'active';
ALTER TABLE customers ADD CONSTRAINT chk_customers_status CHECK (status IN ('active','inactive','banned'));
CREATE TABLE categories (
  id SERIAL PRIMARY KEY,
  name VARCHAR(100) NOT NULL UNIQUE,
  description TEXT
);
CREATE TABLE products (
  id SERIAL PRIMARY KEY,
  category_id INTEGER NOT NULL,
  sku VARCHAR(50) UNIQUE NOT NULL,
  name VARCHAR(200) NOT NULL,
  price NUMERIC(10,2) NOT NULL CHECK (price >= 0),
  stock_quantity INTEGER NOT NULL DEFAULT 0,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
ALTER TABLE products ADD CONSTRAINT fk_products_category FOREIGN KEY (category_id) REFERENCES categories(id) ON DELETE RESTRICT;
CREATE TABLE orders (
  id BIGSERIAL PRIMARY KEY,
  customer_id INTEGER NOT NULL,
  order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  status VARCHAR(20) NOT NULL CHECK (status IN ('pending','shipped','delivered','cancelled'))
);
ALTER TABLE orders ADD CONSTRAINT fk_orders_customer FOREIGN KEY (customer_id) REFERENCES customers(id) ON DELETE CASCADE;
CREATE TABLE order_items (
  order_id BIGINT NOT NULL,
  product_id INTEGER NOT NULL,
  quantity INTEGER NOT NULL CHECK (quantity > 0),
  unit_price NUMERIC(10,2) NOT NULL CHECK (unit_price >= 0),
  PRIMARY KEY (order_id, product_id)
);
ALTER TABLE order_items ADD CONSTRAINT fk_order_items_order FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE;
ALTER TABLE order_items ADD CONSTRAINT fk_order_items_product FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE RESTRICT;
CREATE TABLE inventory_logs (
  id SERIAL PRIMARY KEY,
  product_id INTEGER NOT NULL,
  changed_by TEXT NOT NULL,
  change_amount INTEGER NOT NULL,
  change_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  note TEXT
);
ALTER TABLE inventory_logs ADD CONSTRAINT fk_inventory_logs_product FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE RESTRICT;
CREATE INDEX idx_products_sku ON products (sku);
CREATE INDEX idx_orders_customer_id ON orders (customer_id);
CREATE INDEX idx_order_items_product_id ON order_items (product_id);
REVOKE ALL ON SCHEMA public FROM PUBLIC;
ALTER DEFAULT PRIVILEGES IN SCHEMA public REVOKE ALL ON TABLES FROM PUBLIC;
GRANT USAGE ON SCHEMA public TO sales_rep, warehouse_mgr, report_user;
GRANT SELECT, INSERT, UPDATE ON customers TO sales_rep;
GRANT SELECT, UPDATE ON products TO warehouse_mgr;
GRANT SELECT, UPDATE ON inventory_logs TO warehouse_mgr;
GRANT SELECT ON categories TO sales_rep, warehouse_mgr, report_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders, order_items TO sales_rep;
GRANT SELECT ON orders, order_items TO report_user;
GRANT USAGE, SELECT ON SEQUENCE customers_id_seq, categories_id_seq, products_id_seq, orders_id_seq, inventory_logs_id_seq TO sales_rep, warehouse_mgr, report_user;