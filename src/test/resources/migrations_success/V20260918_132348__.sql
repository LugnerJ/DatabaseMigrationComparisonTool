DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS stores CASCADE;

DROP USER IF EXISTS migration_admin_user;
DROP USER IF EXISTS inventory_manager_user;
DROP USER IF EXISTS sales_analyst_user;

CREATE USER migration_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER inventory_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER sales_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE stores (
    store_id SERIAL PRIMARY KEY,
    store_code VARCHAR(50) UNIQUE NOT NULL,
    store_name VARCHAR(150) NOT NULL,
    region VARCHAR(100) NOT NULL,
    country VARCHAR(100) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    operational_budget NUMERIC(15, 2) CHECK (operational_budget >= 0.00),
    metadata JSON,
    opened_date DATE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    uuid UUID UNIQUE NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(50),
    date_of_birth DATE,
    loyalty_tier VARCHAR(50) DEFAULT 'Standard',
    total_lifetime_spend NUMERIC(15, 2) DEFAULT 0.00,
    preferences JSON,
    is_blacklisted BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    store_id INT REFERENCES stores(store_id),
    employee_code VARCHAR(50) UNIQUE NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    role_title VARCHAR(100) NOT NULL,
    salary NUMERIC(12, 2) CHECK (salary > 0.00),
    hire_date DATE NOT NULL,
    termination_date DATE,
    permissions JSON,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    parent_category_id INT REFERENCES categories(category_id),
    category_name VARCHAR(150) NOT NULL,
    category_slug VARCHAR(150) UNIQUE NOT NULL,
    description TEXT,
    display_order INT DEFAULT 0,
    is_visible BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INT REFERENCES categories(category_id),
    sku VARCHAR(100) UNIQUE NOT NULL,
    product_name VARCHAR(200) NOT NULL,
    short_description VARCHAR(500),
    long_description TEXT,
    unit_price NUMERIC(12, 2) NOT NULL CHECK (unit_price >= 0.00),
    cost_price NUMERIC(12, 2) NOT NULL CHECK (cost_price >= 0.00),
    weight_grams NUMERIC(10, 2),
    stock_quantity INT NOT NULL DEFAULT 0 CHECK (stock_quantity >= 0),
    reorder_threshold INT DEFAULT 10,
    attributes JSON,
    is_discontinued BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    store_id INT REFERENCES stores(store_id),
    employee_id INT REFERENCES employees(employee_id),
    order_reference VARCHAR(100) UNIQUE NOT NULL,
    order_status VARCHAR(50) NOT NULL DEFAULT 'Pending',
    subtotal_amount NUMERIC(15, 2) NOT NULL,
    tax_amount NUMERIC(15, 2) NOT NULL,
    shipping_amount NUMERIC(15, 2) NOT NULL,
    discount_amount NUMERIC(15, 2) DEFAULT 0.00,
    total_amount NUMERIC(15, 2) NOT NULL,
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    payment_method VARCHAR(50) NOT NULL,
    payment_reference VARCHAR(150),
    notes TEXT,
    ordered_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    fulfilled_at TIMESTAMP WITH TIME ZONE
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    quantity_ordered INT NOT NULL CHECK (quantity_ordered > 0),
    unit_price_at_sale NUMERIC(12, 2) NOT NULL,
    total_item_amount NUMERIC(12, 2) NOT NULL,
    tax_rate_applied NUMERIC(5, 2) NOT NULL,
    item_discount NUMERIC(12, 2) DEFAULT 0.00,
    fulfillment_status VARCHAR(50) DEFAULT 'Processing',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    actor_username VARCHAR(100) NOT NULL,
    action_type VARCHAR(50) NOT NULL,
    target_table VARCHAR(100) NOT NULL,
    target_record_id INT,
    old_state JSON,
    new_state JSON,
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

GRANT CONNECT ON DATABASE postgres TO migration_admin_user;
GRANT CONNECT ON DATABASE postgres TO inventory_manager_user;
GRANT CONNECT ON DATABASE postgres TO sales_analyst_user;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin_user;

GRANT SELECT, INSERT, UPDATE ON TABLE products TO inventory_manager_user;
GRANT SELECT, INSERT, UPDATE ON TABLE categories TO inventory_manager_user;
GRANT SELECT ON TABLE stores TO inventory_manager_user;
GRANT SELECT ON TABLE audit_logs TO inventory_manager_user;
GRANT USAGE, SELECT ON SEQUENCE products_product_id_seq TO inventory_manager_user;
GRANT USAGE, SELECT ON SEQUENCE categories_category_id_seq TO inventory_manager_user;

GRANT SELECT ON TABLE orders TO sales_analyst_user;
GRANT SELECT ON TABLE order_items TO sales_analyst_user;
GRANT SELECT ON TABLE products TO sales_analyst_user;
GRANT SELECT ON TABLE customers TO sales_analyst_user;
GRANT SELECT ON TABLE stores TO sales_analyst_user;
GRANT SELECT ON TABLE employees TO sales_analyst_user;
GRANT SELECT ON TABLE categories TO sales_analyst_user;