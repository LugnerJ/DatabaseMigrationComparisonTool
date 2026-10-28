DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS warehouse_locations;
DROP TABLE IF EXISTS warehouses;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

DROP USER IF EXISTS migration_readonly_user;
DROP USER IF EXISTS migration_readwrite_user;

CREATE USER migration_readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_readwrite_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL UNIQUE,
    cost_center_code VARCHAR(50) NOT NULL,
    budget NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(50),
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2) NOT NULL,
    department_id INT REFERENCES departments(department_id),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    company_name VARCHAR(200) NOT NULL,
    contact_name VARCHAR(200),
    contact_email VARCHAR(255) NOT NULL UNIQUE,
    billing_address TEXT NOT NULL,
    shipping_address TEXT NOT NULL,
    credit_limit NUMERIC(12, 2) NOT NULL DEFAULT 1000.00,
    is_preferred BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE warehouses (
    warehouse_id SERIAL PRIMARY KEY,
    warehouse_name VARCHAR(100) NOT NULL UNIQUE,
    address TEXT NOT NULL,
    capacity_cubic_meters NUMERIC(10, 2) NOT NULL,
    is_refrigerated BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE warehouse_locations (
    location_id SERIAL PRIMARY KEY,
    warehouse_id INT NOT NULL REFERENCES warehouses(warehouse_id),
    zone_code VARCHAR(10) NOT NULL,
    shelf_number INT NOT NULL,
    bin_number INT NOT NULL,
    max_weight_kg NUMERIC(8, 2) NOT NULL,
    is_occupied BOOLEAN NOT NULL DEFAULT FALSE,
    UNIQUE (warehouse_id, zone_code, shelf_number, bin_number)
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    sku VARCHAR(100) NOT NULL UNIQUE,
    product_name VARCHAR(255) NOT NULL,
    description TEXT,
    unit_price NUMERIC(10, 2) NOT NULL,
    weight_kg NUMERIC(8, 2) NOT NULL,
    minimum_stock_level INT NOT NULL DEFAULT 10,
    is_discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE inventory (
    inventory_id SERIAL PRIMARY KEY,
    product_id INT NOT NULL REFERENCES products(product_id),
    location_id INT NOT NULL REFERENCES warehouse_locations(location_id),
    quantity_on_hand INT NOT NULL DEFAULT 0,
    quantity_reserved INT NOT NULL DEFAULT 0,
    last_count_date DATE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL REFERENCES customers(customer_id),
    employee_id INT REFERENCES employees(employee_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    required_date TIMESTAMP WITH TIME ZONE,
    shipped_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50) NOT NULL DEFAULT 'Pending',
    freight_cost NUMERIC(10, 2) DEFAULT 0.00,
    shipping_notes TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT NOT NULL REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id INT NOT NULL REFERENCES products(product_id),
    quantity_ordered INT NOT NULL,
    unit_price_sold NUMERIC(10, 2) NOT NULL,
    discount_applied NUMERIC(5, 2) DEFAULT 0.00,
    UNIQUE(order_id, product_id)
);

INSERT INTO departments (department_name, cost_center_code, budget) VALUES
('Sales and Marketing', 'CC-SALES-01', 500000.00),
('Information Technology', 'CC-IT-02', 1200000.00),
('Logistics and Warehousing', 'CC-LOG-03', 750000.00),
('Human Resources', 'CC-HR-04', 250000.00),
('Finance and Accounting', 'CC-FIN-05', 400000.00);

INSERT INTO employees (first_name, last_name, email, phone_number, hire_date, salary, department_id, is_active) VALUES
('Alice', 'Smith', 'alice.smith@enterprise.com', '+1-555-0101', '2020-01-15', 85000.00, 1, TRUE),
('Bob', 'Jones', 'bob.jones@enterprise.com', '+1-555-0102', '2019-03-12', 95000.00, 2, TRUE),
('Charlie', 'Brown', 'charlie.brown@enterprise.com', '+1-555-0103', '2021-06-01', 60000.00, 3, TRUE),
('Diana', 'Prince', 'diana.prince@enterprise.com', '+1-555-0104', '2018-09-25', 110000.00, 5, TRUE);

INSERT INTO customers (company_name, contact_name, contact_email, billing_address, shipping_address, credit_limit, is_preferred) VALUES
('Acme Corporation', 'John Doe', 'john.doe@acme.com', '123 Industrial Way, Sector 7G', '123 Industrial Way, Sector 7G', 50000.00, TRUE),
('Globex Corporation', 'Hank Scorpio', 'hank@globex.com', '1000 Cypress Creek Rd', '1000 Cypress Creek Rd', 100000.00, TRUE),
('Initech LLC', 'Peter Gibbons', 'peter@initech.com', '4120 Freemont Ave, Austin, TX', '4120 Freemont Ave, Austin, TX', 5000.00, FALSE);

INSERT INTO warehouses (warehouse_name, address, capacity_cubic_meters, is_refrigerated) VALUES
('Central Distribution Center', '500 Logistics Blvd, Chicago, IL', 25000.00, FALSE),
('Cold Storage Facility Alpha', '120 Icebox Way, Minneapolis, MN', 8000.00, TRUE);

INSERT INTO warehouse_locations (warehouse_id, zone_code, shelf_number, bin_number, max_weight_kg, is_occupied) VALUES
(1, 'A', 1, 1, 1000.00, TRUE),
(1, 'A', 1, 2, 1000.00, FALSE),
(1, 'B', 3, 4, 1500.00, TRUE),
(2, 'COLD-A', 1, 1, 500.00, TRUE);

INSERT INTO products (sku, product_name, description, unit_price, weight_kg, minimum_stock_level, is_discontinued) VALUES
('PROD-TSHIRT-01', 'Premium Cotton T-Shirt', '100% organic cotton basic t-shirt in black', 19.99, 0.25, 100, FALSE),
('PROD-LAPTOP-05', 'Developer Workstation Pro', '32GB RAM, 1TB SSD high-performance laptop', 1499.00, 2.10, 10, FALSE),
('PROD-CHAIR-12', 'Ergonomic Office Chair', 'Fully adjustable lumbar support office chair', 299.99, 15.50, 20, FALSE),
('PROD-FROZEN-02', 'Organic Blueberries 1kg', 'IQF organic wild blueberries', 12.50, 1.05, 50, FALSE);

INSERT INTO inventory (product_id, location_id, quantity_on_hand, quantity_reserved, last_count_date) VALUES
(1, 1, 500, 20, '2023-10-01'),
(2, 3, 45, 5, '2023-10-02'),
(4, 4, 120, 0, '2023-10-03');

INSERT INTO orders (customer_id, employee_id, required_date, status, freight_cost) VALUES
(1, 1, '2023-11-15 17:00:00+00', 'Pending', 45.50),
(2, 1, '2023-11-20 17:00:00+00', 'Pending', 120.00);

INSERT INTO order_items (order_id, product_id, quantity_ordered, unit_price_sold, discount_applied) VALUES
(1, 1, 50, 18.00, 10.00),
(1, 3, 5, 299.99, 0.00),
(2, 2, 10, 1450.00, 3.27);

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM PUBLIC;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA public FROM PUBLIC;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO migration_readonly_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_readwrite_user;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO migration_readwrite_user;