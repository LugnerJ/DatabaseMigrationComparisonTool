DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS departments CASCADE;

DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS app_auditor;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_auditor WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(100) NOT NULL,
    budget NUMERIC(12, 2) CHECK (budget >= 0),
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    cost_center VARCHAR(50) UNIQUE
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    phone_number VARCHAR(30),
    registration_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    loyalty_points INTEGER DEFAULT 0 CHECK (loyalty_points >= 0),
    account_status VARCHAR(20) DEFAULT 'ACTIVE',
    credit_limit NUMERIC(10, 2) DEFAULT 1000.00
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    manager_id INTEGER REFERENCES employees(employee_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(10, 2) CHECK (salary > 0),
    job_title VARCHAR(100) NOT NULL,
    performance_score INTEGER CHECK (performance_score BETWEEN 1 AND 5)
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    parent_category_id INTEGER REFERENCES categories(category_id),
    category_name VARCHAR(100) NOT NULL,
    description TEXT,
    display_order INTEGER DEFAULT 0,
    is_featured BOOLEAN DEFAULT FALSE
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES categories(category_id),
    product_name VARCHAR(150) NOT NULL,
    sku VARCHAR(64) UNIQUE NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL CHECK (unit_price >= 0),
    units_in_stock INTEGER NOT NULL CHECK (units_in_stock >= 0),
    reorder_level INTEGER NOT NULL CHECK (reorder_level >= 0),
    discontinued BOOLEAN DEFAULT FALSE,
    weight_kg NUMERIC(6, 2),
    dimensions VARCHAR(50)
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    order_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    required_date TIMESTAMP WITHOUT TIME ZONE,
    shipped_date TIMESTAMP WITHOUT TIME ZONE,
    status VARCHAR(30) DEFAULT 'PENDING',
    shipping_address TEXT NOT NULL,
    shipping_city VARCHAR(50) NOT NULL,
    shipping_country VARCHAR(50) NOT NULL,
    freight_charge NUMERIC(8, 2) DEFAULT 0.00,
    discount_amount NUMERIC(8, 2) DEFAULT 0.00
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    unit_price NUMERIC(10, 2) NOT NULL CHECK (unit_price >= 0),
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    discount_rate NUMERIC(4, 2) DEFAULT 0.00 CHECK (discount_rate >= 0 AND discount_rate <= 1),
    line_total NUMERIC(12, 2) GENERATED ALWAYS AS (unit_price * quantity * (1 - discount_rate)) STORED
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    record_id INTEGER NOT NULL,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_values TEXT,
    new_values TEXT,
    ip_address VARCHAR(45)
);

GRANT CONNECT ON DATABASE postgres TO app_admin;
GRANT CONNECT ON DATABASE postgres TO app_user;
GRANT CONNECT ON DATABASE postgres TO app_auditor;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON customers, orders, order_items TO app_user;
GRANT SELECT ON products, categories, departments, employees TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_auditor;

REVOKE INSERT, UPDATE, DELETE ON audit_logs FROM app_user;
REVOKE INSERT, UPDATE, DELETE ON audit_logs FROM app_admin;

ALTER TABLE customers ALTER COLUMN account_status SET DEFAULT 'PENDING_VERIFICATION';
ALTER TABLE products ALTER COLUMN discontinued SET DEFAULT FALSE;
ALTER TABLE orders ALTER COLUMN status SET DEFAULT 'PROCESSING';
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE categories ALTER COLUMN is_featured SET DEFAULT FALSE;

COMMENT ON TABLE departments IS 'Stores organizational departments with their budgets and cost centers';
COMMENT ON TABLE customers IS 'Stores customer profiles, loyalty points, and credit limits';
COMMENT ON TABLE employees IS 'Stores employee records, hierarchy, and performance metrics';
COMMENT ON TABLE categories IS 'Stores hierarchical product categorization';
COMMENT ON TABLE products IS 'Stores catalog items, inventory levels, and pricing';
COMMENT ON TABLE orders IS 'Stores transaction headers, shipping details, and fulfillment status';
COMMENT ON TABLE order_items IS 'Stores line items associated with orders with computed totals';
COMMENT ON TABLE audit_logs IS 'Stores system audit trails for compliance and security monitoring';

INSERT INTO departments (department_name, location, budget, cost_center) VALUES 
('Executive Leadership', 'New York', 5000000.00, 'CC-100'),
('Research and Development', 'San Francisco', 3500000.00, 'CC-200'),
('Sales and Marketing', 'Chicago', 2500000.00, 'CC-300'),
('Customer Support', 'Austin', 1200000.00, 'CC-400'),
('Information Technology', 'Seattle', 4000000.00, 'CC-500');

INSERT INTO customers (first_name, last_name, email, phone_number, loyalty_points, account_status, credit_limit) VALUES 
('John', 'Doe', 'john.doe@example.com', '555-0101', 150, 'ACTIVE', 2500.00),
('Jane', 'Smith', 'jane.smith@example.com', '555-0102', 320, 'ACTIVE', 5000.00),
('Robert', 'Johnson', 'robert.johnson@example.com', '555-0103', 45, 'ACTIVE', 1000.00),
('Emily', 'Davis', 'emily.davis@example.com', '555-0104', 890, 'VIP', 10000.00),
('Michael', 'Brown', 'michael.brown@example.com', '555-0105', 0, 'SUSPENDED', 500.00);

INSERT INTO employees (department_id, manager_id, first_name, last_name, email, hire_date, salary, job_title, performance_score) VALUES 
(1, NULL, 'Alice', 'Manager', 'alice.manager@example.com', '2015-06-15', 120000.00, 'Chief Executive Officer', 5),
(2, 1, 'Bob', 'Scientist', 'bob.scientist@example.com', '2018-03-20', 95000.00, 'Lead R&D Engineer', 4),
(3, 1, 'Charlie', 'Sales', 'charlie.sales@example.com', '2019-07-10', 85000.00, 'Sales Director', 4),
(4, 3, 'Diana', 'Support', 'diana.support@example.com', '2020-01-15', 60000.00, 'Support Lead', 3),
(5, 1, 'Evan', 'Admin', 'evan.admin@example.com', '2017-11-05', 105000.00, 'IT Director', 5);

INSERT INTO categories (parent_category_id, category_name, description, display_order, is_featured) VALUES 
(NULL, 'Electronics', 'Devices, gadgets, and electronic components', 1, TRUE),
(NULL, 'Apparel', 'Clothing, footwear, and accessories', 2, TRUE),
(1, 'Computers', 'Laptops, desktops, and computer parts', 1, TRUE),
(1, 'Mobile Phones', 'Smartphones and accessories', 2, TRUE),
(2, 'Footwear', 'Shoes, boots, and trainers', 1, FALSE);

INSERT INTO products (category_id, product_name, sku, unit_price, units_in_stock, reorder_level, discontinued, weight_kg, dimensions) VALUES 
(3, 'UltraBook Pro 15', 'COMP-UB-15', 1299.99, 45, 10, FALSE, 1.85, '35x24x2 cm'),
(3, 'Desktop Gaming Rig', 'COMP-DS-GR', 1899.50, 15, 5, FALSE, 12.50, '50x20x45 cm'),
(4, 'SmartPhone X 128GB', 'MOB-SP-X128', 799.00, 120, 25, FALSE, 0.18, '15x7x0.8 cm'),
(4, 'Wireless Earbuds', 'MOB-WE-PRO', 149.99, 200, 50, FALSE, 0.05, '5x5x3 cm'),
(5, 'Running Sneakers', 'APP-SN-RUN', 89.99, 80, 20, FALSE, 0.60, '30x20x12 cm');

INSERT INTO orders (customer_id, employee_id, required_date, shipped_date, status, shipping_address, shipping_city, shipping_country, freight_charge, discount_amount) VALUES 
(1, 3, '2023-11-01', '2023-10-28', 'DELIVERED', '123 Main St', 'New York', 'USA', 15.00, 0.00),
(2, 3, '2023-11-05', '2023-11-02', 'SHIPPED', '456 Market St', 'San Francisco', 'USA', 25.50, 10.00),
(4, 3, '2023-11-10', '2023-11-08', 'PROCESSING', '789 Broad St', 'Chicago', 'USA', 10.00, 50.00),
(3, 3, '2023-11-15', NULL, 'PENDING', '321 Oak St', 'Austin', 'USA', 12.00, 0.00),
(5, 3, '2023-11-20', NULL, 'CANCELLED', '654 Pine St', 'Seattle', 'USA', 0.00, 0.00);

INSERT INTO order_items (order_id, product_id, unit_price, quantity, discount_rate) VALUES 
(1, 1, 1299.99, 1, 0.00),
(1, 4, 149.99, 2, 0.05),
(2, 2, 1899.50, 1, 0.10),
(3, 3, 799.00, 2, 0.05),
(4, 5, 89.99, 3, 0.00),
(5, 1, 1299.99, 1, 0.00);

INSERT INTO audit_logs (table_name, operation_type, record_id, performed_by, old_values, new_values, ip_address) VALUES 
('customers', 'INSERT', 1, 'app_admin', NULL, 'John Doe created', '192.168.1.10'),
('customers', 'INSERT', 2, 'app_admin', NULL, 'Jane Smith created', '192.168.1.10'),
('orders', 'INSERT', 1, 'app_user', NULL, 'Order 1 placed', '192.168.1.25'),
('orders', 'INSERT', 2, 'app_user', NULL, 'Order 2 placed', '192.168.1.25'),
('products', 'UPDATE', 1, 'app_admin', 'Stock: 50', 'Stock: 45', '192.168.1.10')