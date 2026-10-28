DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS departments CASCADE;

DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS report_analyst;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_code VARCHAR(50) UNIQUE NOT NULL,
    department_name VARCHAR(150) NOT NULL,
    cost_center VARCHAR(50) DEFAULT 'CC-DEFAULT' NOT NULL,
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    metadata JSON DEFAULT '{}'::json NOT NULL
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER NOT NULL REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(50),
    hire_date DATE DEFAULT CURRENT_DATE NOT NULL,
    salary NUMERIC(12, 2) DEFAULT 0.00 NOT NULL,
    commission_pct NUMERIC(4, 2) DEFAULT 0.00 NOT NULL,
    job_title VARCHAR(100) NOT NULL,
    performance_score INTEGER DEFAULT 3 NOT NULL,
    is_manager BOOLEAN DEFAULT FALSE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    company_name VARCHAR(200),
    contact_first_name VARCHAR(100) NOT NULL,
    contact_last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(50),
    address_line1 VARCHAR(255) NOT NULL,
    address_line2 VARCHAR(255),
    city VARCHAR(100) NOT NULL,
    state_province VARCHAR(100),
    postal_code VARCHAR(20) NOT NULL,
    country VARCHAR(100) DEFAULT 'USA' NOT NULL,
    credit_limit NUMERIC(12, 2) DEFAULT 1000.00 NOT NULL,
    loyalty_tier VARCHAR(50) DEFAULT 'BRONZE' NOT NULL,
    is_verified BOOLEAN DEFAULT FALSE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    parent_category_id INTEGER REFERENCES categories(category_id),
    category_name VARCHAR(150) NOT NULL,
    description TEXT,
    display_order INTEGER DEFAULT 0 NOT NULL,
    is_featured BOOLEAN DEFAULT FALSE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER NOT NULL REFERENCES categories(category_id),
    sku VARCHAR(100) UNIQUE NOT NULL,
    product_name VARCHAR(200) NOT NULL,
    description TEXT,
    unit_price NUMERIC(10, 2) DEFAULT 0.00 NOT NULL,
    unit_cost NUMERIC(10, 2) DEFAULT 0.00 NOT NULL,
    units_in_stock INTEGER DEFAULT 0 NOT NULL,
    reorder_level INTEGER DEFAULT 10 NOT NULL,
    weight_kg NUMERIC(8, 3) DEFAULT 0.000 NOT NULL,
    dimensions VARCHAR(50),
    is_discontinued BOOLEAN DEFAULT FALSE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL REFERENCES customers(customer_id),
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    required_date TIMESTAMP WITH TIME ZONE NOT NULL,
    shipped_date TIMESTAMP WITH TIME ZONE,
    order_status VARCHAR(50) DEFAULT 'PENDING' NOT NULL,
    shipping_address VARCHAR(255) NOT NULL,
    shipping_city VARCHAR(100) NOT NULL,
    shipping_postal_code VARCHAR(20) NOT NULL,
    shipping_country VARCHAR(100) DEFAULT 'USA' NOT NULL,
    freight_charge NUMERIC(10, 2) DEFAULT 0.00 NOT NULL,
    tax_amount NUMERIC(10, 2) DEFAULT 0.00 NOT NULL,
    discount_total NUMERIC(10, 2) DEFAULT 0.00 NOT NULL,
    grand_total NUMERIC(12, 2) DEFAULT 0.00 NOT NULL,
    payment_method VARCHAR(50) DEFAULT 'CREDIT_CARD' NOT NULL,
    notes TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES orders(order_id),
    product_id INTEGER NOT NULL REFERENCES products(product_id),
    unit_price NUMERIC(10, 2) NOT NULL,
    quantity INTEGER DEFAULT 1 NOT NULL,
    discount NUMERIC(4, 2) DEFAULT 0.00 NOT NULL,
    line_total NUMERIC(12, 2) NOT NULL,
    fulfillment_status VARCHAR(50) DEFAULT 'UNFULFILLED' NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    record_id INTEGER NOT NULL,
    action_type VARCHAR(50) NOT NULL,
    old_values JSON DEFAULT '{}'::json NOT NULL,
    new_values JSON DEFAULT '{}'::json NOT NULL,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER NOT NULL,
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_analyst;

INSERT INTO departments (department_code, department_name, cost_center, metadata) 
VALUES ('ENG-01', 'Engineering and Development', 'CC-ENG-99', '{"floor": 4, "building": "Alpha"}');

INSERT INTO departments (department_code, department_name, cost_center, metadata) 
VALUES ('SALES-01', 'Global Sales and Marketing', 'CC-SALES-12', '{"floor": 2, "building": "Beta"}');

INSERT INTO employees (department_id, first_name, last_name, email, phone_number, job_title, salary, is_manager) 
VALUES (1, 'Alice', 'Smith', 'alice.smith@company.com', '555-0101', 'Principal Architect', 125000.00, TRUE);

INSERT INTO employees (department_id, first_name, last_name, email, phone_number, job_title, salary, is_manager) 
VALUES (2, 'Bob', 'Jones', 'bob.jones@company.com', '555-0202', 'Sales Director', 110000.00, TRUE);

INSERT INTO customers (company_name, contact_first_name, contact_last_name, email, phone, address_line1, city, postal_code, country, credit_limit, loyalty_tier, is_verified) 
VALUES ('Acme Corp', 'Road', 'Runner', 'runner@acme.com', '555-9999', '123 Desert Way', 'Phoenix', '85001', 'USA', 25000.00, 'GOLD', TRUE);

INSERT INTO categories (category_name, description, display_order, is_featured) 
VALUES ('Electronics', 'Electronic devices and accessories', 1, TRUE);

INSERT INTO products (category_id, sku, product_name, description, unit_price, unit_cost, units_in_stock, reorder_level, weight_kg, dimensions) 
VALUES (1, 'ELEC-001', 'Wireless Mouse', 'Ergonomic wireless mouse with USB receiver', 49.99, 15.50, 150, 20, 0.125, '10x5x3 cm');

INSERT INTO orders (customer_id, employee_id, required_date, shipping_address, shipping_city, shipping_postal_code, shipping_country, freight_charge, tax_amount, grand_total, notes) 
VALUES (1, 2, CURRENT_TIMESTAMP + INTERVAL '7 days', '123 Desert Way', 'Phoenix', '85001', 'USA', 15.00, 4.00, 68.99, 'Express delivery requested');

INSERT INTO order_items (order_id, product_id, unit_price, quantity, discount, line_total, fulfillment_status) 
VALUES (1, 1, 49.99, 1, 0.00, 49.99, 'FULFILLED')