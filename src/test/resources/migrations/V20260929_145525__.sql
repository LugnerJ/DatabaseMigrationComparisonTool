DROP TABLE IF EXISTS inventory_transactions;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS supplier_contracts;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS customers;

DROP USER IF EXISTS erp_admin;
DROP USER IF EXISTS erp_analyst;
DROP USER IF EXISTS erp_read_only;

CREATE USER erp_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER erp_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER erp_read_only WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id BIGSERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL UNIQUE,
    budget NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
    manager_name VARCHAR(100),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id BIGSERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(50),
    hire_date DATE NOT NULL,
    job_title VARCHAR(100) NOT NULL,
    salary NUMERIC(12, 2) NOT NULL,
    department_id BIGINT REFERENCES departments(department_id),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id BIGSERIAL PRIMARY KEY,
    company_name VARCHAR(200) NOT NULL,
    contact_name VARCHAR(150),
    contact_email VARCHAR(255) NOT NULL UNIQUE,
    billing_address TEXT NOT NULL,
    shipping_address TEXT,
    credit_limit NUMERIC(12, 2) DEFAULT 5000.00,
    is_preferred BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id BIGSERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    parent_category_id BIGINT REFERENCES categories(category_id),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    product_name VARCHAR(200) NOT NULL,
    sku VARCHAR(100) UNIQUE NOT NULL,
    category_id BIGINT REFERENCES categories(category_id),
    unit_price NUMERIC(10, 2) NOT NULL,
    cost_price NUMERIC(10, 2) NOT NULL,
    quantity_in_stock INT NOT NULL DEFAULT 0,
    reorder_level INT DEFAULT 10,
    is_discontinued BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT REFERENCES customers(customer_id),
    employee_id BIGINT REFERENCES employees(employee_id),
    order_date TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    required_date TIMESTAMP WITH TIME ZONE,
    shipped_date TIMESTAMP WITH TIME ZONE,
    ship_via_carrier VARCHAR(100),
    freight_cost NUMERIC(10, 2) DEFAULT 0.00,
    status VARCHAR(50) NOT NULL DEFAULT 'Pending',
    shipping_notes TEXT
);

CREATE TABLE order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT REFERENCES orders(order_id),
    product_id BIGINT REFERENCES products(product_id),
    quantity INT NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    discount NUMERIC(5, 2) DEFAULT 0.00
);

CREATE TABLE inventory_transactions (
    transaction_id BIGSERIAL PRIMARY KEY,
    product_id BIGINT REFERENCES products(product_id),
    quantity_changed INT NOT NULL,
    transaction_type VARCHAR(50) NOT NULL,
    transaction_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    reference_id BIGINT,
    remarks TEXT
);

CREATE TABLE supplier_contracts (
    contract_id BIGSERIAL PRIMARY KEY,
    supplier_name VARCHAR(200) NOT NULL,
    contract_start DATE NOT NULL,
    contract_end DATE NOT NULL,
    terms TEXT,
    value_amount NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_by_employee BIGINT REFERENCES employees(employee_id)
);

ALTER TABLE customers ADD COLUMN tax_identifier VARCHAR(50);
ALTER TABLE customers ADD COLUMN internal_notes TEXT;
ALTER TABLE orders ADD COLUMN billing_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE orders ADD COLUMN loyalty_points_earned INT DEFAULT 0;
ALTER TABLE products ADD COLUMN last_stock_take_date DATE;

CREATE INDEX idx_employees_dept ON employees(department_id);
CREATE INDEX idx_products_category ON products(category_id);
CREATE INDEX idx_orders_customer ON orders(customer_id);
CREATE INDEX idx_orders_employee ON orders(employee_id);
CREATE INDEX idx_order_items_order ON order_items(order_id);
CREATE INDEX idx_order_items_product ON order_items(product_id);
CREATE INDEX idx_inv_tx_product ON inventory_transactions(product_id);
CREATE INDEX idx_supplier_contracts_employee ON supplier_contracts(created_by_employee);

GRANT ALL PRIVILEGES ON TABLE departments TO erp_admin;
GRANT ALL PRIVILEGES ON TABLE employees TO erp_admin;
GRANT ALL PRIVILEGES ON TABLE customers TO erp_admin;
GRANT ALL PRIVILEGES ON TABLE categories TO erp_admin;
GRANT ALL PRIVILEGES ON TABLE products TO erp_admin;
GRANT ALL PRIVILEGES ON TABLE orders TO erp_admin;
GRANT ALL PRIVILEGES ON TABLE order_items TO erp_admin;
GRANT ALL PRIVILEGES ON TABLE inventory_transactions TO erp_admin;
GRANT ALL PRIVILEGES ON TABLE supplier_contracts TO erp_admin;

GRANT SELECT, INSERT, UPDATE ON TABLE orders TO erp_analyst;
GRANT SELECT, INSERT, UPDATE ON TABLE order_items TO erp_analyst;
GRANT SELECT ON TABLE products TO erp_analyst;
GRANT SELECT ON TABLE customers TO erp_analyst;
GRANT SELECT, INSERT ON TABLE inventory_transactions TO erp_analyst;

GRANT SELECT ON TABLE departments TO erp_read_only;
GRANT SELECT ON TABLE employees TO erp_read_only;
GRANT SELECT ON TABLE customers TO erp_read_only;
GRANT SELECT ON TABLE categories TO erp_read_only;
GRANT SELECT ON TABLE products TO erp_read_only;
GRANT SELECT ON TABLE orders TO erp_read_only;
GRANT SELECT ON TABLE order_items TO erp_read_only;
GRANT SELECT ON TABLE inventory_transactions TO erp_read_only;
GRANT SELECT ON TABLE supplier_contracts TO erp_read_only;