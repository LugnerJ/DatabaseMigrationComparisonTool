DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS shipment_items;
DROP TABLE IF EXISTS shipments;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;

CREATE TABLE categories (
    category_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    category_id INT REFERENCES categories(category_id),
    product_name VARCHAR(150) NOT NULL,
    sku VARCHAR(50) UNIQUE NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    units_in_stock INT NOT NULL DEFAULT 0,
    discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    metadata JSON,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2) NOT NULL,
    manager_id INT REFERENCES employees(employee_id),
    department VARCHAR(100),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    company_name VARCHAR(150) NOT NULL,
    contact_name VARCHAR(100),
    contact_title VARCHAR(50),
    address VARCHAR(250),
    city VARCHAR(100),
    region VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100) NOT NULL,
    phone VARCHAR(50),
    fax VARCHAR(50),
    credit_limit NUMERIC(12, 2) DEFAULT 10000.00,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    employee_id INT REFERENCES employees(employee_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    required_date TIMESTAMP WITH TIME ZONE,
    shipped_date TIMESTAMP WITH TIME ZONE,
    freight NUMERIC(10, 2) DEFAULT 0.00,
    ship_name VARCHAR(150),
    ship_address VARCHAR(250),
    ship_city VARCHAR(100),
    ship_region VARCHAR(100),
    ship_postal_code VARCHAR(20),
    ship_country VARCHAR(100),
    order_status VARCHAR(50) NOT NULL DEFAULT 'PENDING',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE shipments (
    shipment_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    shipper_name VARCHAR(100) NOT NULL,
    tracking_number VARCHAR(100) UNIQUE,
    dispatch_date TIMESTAMP WITH TIME ZONE,
    estimated_arrival TIMESTAMP WITH TIME ZONE,
    actual_arrival TIMESTAMP WITH TIME ZONE,
    shipping_cost NUMERIC(10, 2) NOT NULL DEFAULT 0.00,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE shipment_items (
    shipment_item_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    shipment_id INT REFERENCES shipments(shipment_id),
    product_id INT REFERENCES products(product_id),
    quantity INT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_log (
    audit_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation VARCHAR(20) NOT NULL,
    record_id INT NOT NULL,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_values JSON,
    new_values JSON
);

INSERT INTO categories (category_name, description) VALUES 
('Electronics', 'Devices, gadgets, and electronic components'),
('Books', 'Physical and electronic books, manuals, and literature'),
('Clothing', 'Apparel, garments, and fashion items'),
('Home & Kitchen', 'Appliances, furniture, and household goods'),
('Sports', 'Sporting goods, fitness equipment, and outdoor gear');

INSERT INTO products (category_id, product_name, sku, unit_price, units_in_stock, discontinued, metadata) VALUES 
(1, 'Smartphone X', 'ELEC-SMX-001', 799.99, 150, FALSE, '{"brand": "TechCorp", "warranty_years": 2}'),
(1, 'Wireless Earbuds', 'ELEC-WEB-002', 129.99, 300, FALSE, '{"brand": "SoundWave", "noise_cancellation": true}'),
(2, 'PostgreSQL 16 Internals', 'BOOK-PG16-001', 59.99, 75, FALSE, '{"author": "Database Expert", "pages": 450}'),
(3, 'Cotton Hoodie', 'CLTH-HD-001', 45.50, 200, FALSE, '{"size": "L", "color": "Navy Blue"}'),
(4, 'Smart Coffee Maker', 'HOME-SCM-001', 149.99, 50, FALSE, '{"connectivity": "Wi-Fi", "capacity_cups": 12}');

INSERT INTO employees (first_name, last_name, email, hire_date, salary, manager_id, department) VALUES 
('Alice', 'Smith', 'alice.smith@enterprise.com', '2018-03-15', 85000.00, NULL, 'Management'),
('Bob', 'Johnson', 'bob.johnson@enterprise.com', '2019-06-01', 65000.00, 1, 'Sales'),
('Charlie', 'Brown', 'charlie.brown@enterprise.com', '2020-01-15', 62000.00, 1, 'Logistics'),
('Diana', 'Prince', 'diana.prince@enterprise.com', '2021-09-10', 72000.00, 1, 'Marketing');

INSERT INTO customers (company_name, contact_name, contact_title, address, city, region, postal_code, country, phone, fax, credit_limit) VALUES 
('Acme Corporation', 'John Doe', 'Purchasing Manager', '123 Main St', 'Metropolis', 'NY', '10001', 'USA', '555-0100', '555-0101', 25000.00),
('Globex Corporation', 'Jane Smith', 'Operations Director', '456 Elm St', 'Gotham', 'NJ', '07001', 'USA', '555-0200', '555-0201', 50000.00),
('Soylent Corp', 'Charlton Heston', 'General Manager', '789 Oak Rd', 'Star City', 'CA', '90001', 'USA', '555-0300', '555-0301', 15000.00);

INSERT INTO orders (customer_id, employee_id, required_date, shipped_date, freight, ship_name, ship_address, ship_city, ship_region, ship_postal_code, ship_country, order_status) VALUES 
(1, 2, '2023-10-15', '2023-10-12', 25.50, 'Acme Corporation', '123 Main St', 'Metropolis', 'NY', '10001', 'USA', 'COMPLETED'),
(2, 2, '2023-10-20', '2023-10-18', 45.00, 'Globex Corporation', '456 Elm St', 'Gotham', 'NJ', '07001', 'USA', 'COMPLETED'),
(3, 3, '2023-11-01', NULL, 15.00, 'Soylent Corp', '789 Oak Rd', 'Star City', 'CA', '90001', 'USA', 'PROCESSING');

INSERT INTO shipments (order_id, shipper_name, tracking_number, dispatch_date, estimated_arrival, actual_arrival, shipping_cost) VALUES 
(1, 'FastShip Logistics', 'TRK987654321', '2023-10-12', '2023-10-15', '2023-10-14', 25.50),
(2, 'Global Express', 'TRK123456789', '2023-10-18', '2023-10-21', '2023-10-20', 45.00);

INSERT INTO shipment_items (shipment_id, product_id, quantity) VALUES 
(1, 1, 2),
(1, 2, 5),
(2, 3, 10),
(2, 4, 3);

INSERT INTO audit_log (table_name, operation, record_id, new_values) VALUES 
('categories', 'INSERT', 1, '{"category_name": "Electronics"}'),
('products', 'INSERT', 1, '{"product_name": "Smartphone X", "sku": "ELEC-SMX-001"}')