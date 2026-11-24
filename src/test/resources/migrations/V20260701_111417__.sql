CREATE USER super_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER hr_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER inventory_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER sales_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE customers (
  id BIGSERIAL PRIMARY KEY,
  name VARCHAR(255) NOT NULL,
  email VARCHAR(255) UNIQUE NOT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE products (
  id BIGSERIAL PRIMARY KEY,
  name VARCHAR(255) NOT NULL,
  sku VARCHAR(50) UNIQUE NOT NULL,
  price NUMERIC(12,2) NOT NULL CHECK (price >= 0),
  stock INT NOT NULL DEFAULT 0
);

CREATE TABLE orders (
  id BIGSERIAL PRIMARY KEY,
  customer_id BIGINT NOT NULL,
  order_date DATE NOT NULL DEFAULT CURRENT_DATE,
  status VARCHAR(50) NOT NULL CHECK (status IN ('pending','shipped','delivered','cancelled')),
  CONSTRAINT fk_orders_customer FOREIGN KEY (customer_id) REFERENCES customers(id) ON DELETE CASCADE
);

CREATE TABLE order_items (
  order_id BIGINT NOT NULL,
  product_id BIGINT NOT NULL,
  quantity INT NOT NULL CHECK (quantity > 0),
  unit_price NUMERIC(12,2) NOT NULL CHECK (unit_price >= 0),
  PRIMARY KEY (order_id, product_id),
  CONSTRAINT fk_order_items_order FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE,
  CONSTRAINT fk_order_items_product FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE RESTRICT
);

CREATE TABLE suppliers (
  id BIGSERIAL PRIMARY KEY,
  name VARCHAR(255) NOT NULL,
  contact_email VARCHAR(255) UNIQUE NOT NULL
);

CREATE TABLE inventory (
  product_id BIGINT PRIMARY KEY,
  supplier_id BIGINT NOT NULL,
  restock_threshold INT NOT NULL DEFAULT 10,
  restock_date DATE,
  CONSTRAINT fk_inventory_product FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE,
  CONSTRAINT fk_inventory_supplier FOREIGN KEY (supplier_id) REFERENCES suppliers(id) ON DELETE RESTRICT
);

CREATE TABLE shipments (
  id BIGSERIAL PRIMARY KEY,
  order_id BIGINT NOT NULL,
  shipped_date DATE,
  carrier VARCHAR(255),
  tracking_number VARCHAR(255) UNIQUE,
  CONSTRAINT fk_shipments_order FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE
);

CREATE TABLE employees (
  id BIGSERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  department VARCHAR(100),
  hired_at DATE NOT NULL DEFAULT CURRENT_DATE
);

CREATE TABLE departments (
  id SERIAL PRIMARY KEY,
  name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE employee_department (
  employee_id BIGINT NOT NULL,
  department_id INT NOT NULL,
  assigned_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  PRIMARY KEY (employee_id, department_id),
  CONSTRAINT fk_emp_dept_emp FOREIGN KEY (employee_id) REFERENCES employees(id) ON DELETE CASCADE,
  CONSTRAINT fk_emp_dept_dept FOREIGN KEY (department_id) REFERENCES departments(id) ON DELETE CASCADE
);

CREATE INDEX idx_orders_customer_id ON orders(customer_id);
CREATE INDEX idx_order_items_product_id ON order_items(product_id);
CREATE INDEX idx_inventory_restock_date ON inventory(restock_date);
CREATE INDEX idx_shipments_tracking_number ON shipments(tracking_number);

REVOKE ALL PRIVILEGES ON customers FROM PUBLIC;
REVOKE ALL PRIVILEGES ON products FROM PUBLIC;
REVOKE ALL PRIVILEGES ON orders FROM PUBLIC;
REVOKE ALL PRIVILEGES ON order_items FROM PUBLIC;
REVOKE ALL PRIVILEGES ON suppliers FROM PUBLIC;
REVOKE ALL PRIVILEGES ON inventory FROM PUBLIC;
REVOKE ALL PRIVILEGES ON shipments FROM PUBLIC;
REVOKE ALL PRIVILEGES ON employees FROM PUBLIC;
REVOKE ALL PRIVILEGES ON departments FROM PUBLIC;
REVOKE ALL PRIVILEGES ON employee_department FROM PUBLIC;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customers, products, orders, order_items, inventory, suppliers, shipments, employees, departments, employee_department TO super_admin;
GRANT SELECT, INSERT, UPDATE ON TABLE customers, orders, order_items TO hr_manager;
GRANT SELECT, UPDATE ON TABLE inventory, suppliers TO inventory_user;
GRANT SELECT ON TABLE products, orders, order_items, customers TO sales_analyst;

GRANT USAGE ON SEQUENCE customers_id_seq, products_id_seq, orders_id_seq, suppliers_id_seq, shipments_id_seq, employees_id_seq, departments_id_seq TO super_admin;
GRANT USAGE ON SEQUENCE customers_id_seq, orders_id_seq TO hr_manager;
GRANT USAGE ON SEQUENCE products_id_seq, suppliers_id_seq TO inventory_user;
GRANT USAGE ON SEQUENCE products_id_seq TO sales_analyst;