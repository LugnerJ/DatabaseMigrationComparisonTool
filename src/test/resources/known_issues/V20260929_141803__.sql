DROP VIEW IF EXISTS active_orders_summary;
DROP VIEW IF EXISTS warehouse_stock_valuation;

DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS transactions;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS inventory_stocks;
DROP TABLE IF EXISTS inventory_warehouses;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS vendors;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users_registry;
DROP TABLE IF EXISTS tenants;

DROP USER IF EXISTS erp_admin_user;
DROP USER IF EXISTS erp_reporting_user;
DROP USER IF EXISTS erp_staff_user;

CREATE USER erp_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER erp_reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER erp_staff_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE tenants (
    tenant_id UUID PRIMARY KEY,
    tenant_name VARCHAR(255) NOT NULL,
    subdomain VARCHAR(100) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users_registry (
    user_id UUID PRIMARY KEY,
    tenant_id UUID NOT NULL,
    email VARCHAR(255) NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    user_metadata JSON,
    is_verified BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_users_tenant FOREIGN KEY (tenant_id) REFERENCES tenants(tenant_id) ON DELETE CASCADE,
    CONSTRAINT uq_tenant_email UNIQUE (tenant_id, email)
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    tenant_id UUID NOT NULL,
    department_name VARCHAR(150) NOT NULL,
    cost_center_code VARCHAR(50) NOT NULL,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    manager_id UUID,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_departments_tenant FOREIGN KEY (tenant_id) REFERENCES tenants(tenant_id) ON DELETE CASCADE
);

CREATE TABLE employees (
    employee_id UUID PRIMARY KEY,
    tenant_id UUID NOT NULL,
    user_id UUID UNIQUE,
    department_id INT NOT NULL,
    job_title VARCHAR(100) NOT NULL,
    salary NUMERIC(12, 2) NOT NULL,
    hire_date DATE NOT NULL,
    termination_date DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_employees_tenant FOREIGN KEY (tenant_id) REFERENCES tenants(tenant_id) ON DELETE CASCADE,
    CONSTRAINT fk_employees_user FOREIGN KEY (user_id) REFERENCES users_registry(user_id) ON DELETE CASCADE,
    CONSTRAINT fk_employees_department FOREIGN KEY (department_id) REFERENCES departments(department_id) ON DELETE CASCADE
);

CREATE TABLE vendors (
    vendor_id SERIAL PRIMARY KEY,
    tenant_id UUID NOT NULL,
    vendor_name VARCHAR(255) NOT NULL,
    contact_name VARCHAR(255),
    contact_email VARCHAR(255),
    contact_phone VARCHAR(50),
    tax_identifier VARCHAR(100),
    payment_terms_days INT DEFAULT 30,
    is_preferred BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_vendors_tenant FOREIGN KEY (tenant_id) REFERENCES tenants(tenant_id) ON DELETE CASCADE
);

CREATE TABLE products (
    product_id UUID PRIMARY KEY,
    tenant_id UUID NOT NULL,
    sku VARCHAR(100) NOT NULL,
    upc VARCHAR(100),
    product_name VARCHAR(255) NOT NULL,
    description TEXT,
    category VARCHAR(100),
    cost_price NUMERIC(12, 4) NOT NULL,
    retail_price NUMERIC(12, 4) NOT NULL,
    is_discontinued BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_products_tenant FOREIGN KEY (tenant_id) REFERENCES tenants(tenant_id) ON DELETE CASCADE,
    CONSTRAINT uq_tenant_sku UNIQUE (tenant_id, sku)
);

CREATE TABLE inventory_warehouses (
    warehouse_id SERIAL PRIMARY KEY,
    tenant_id UUID NOT NULL,
    warehouse_name VARCHAR(150) NOT NULL,
    location_address TEXT NOT NULL,
    capacity_cubic_meters NUMERIC(10, 2),
    manager_id UUID,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_warehouses_tenant FOREIGN KEY (tenant_id) REFERENCES tenants(tenant_id) ON DELETE CASCADE
);

CREATE TABLE inventory_stocks (
    stock_id BIGSERIAL PRIMARY KEY,
    tenant_id UUID NOT NULL,
    warehouse_id INT NOT NULL,
    product_id UUID NOT NULL,
    quantity_on_hand INT NOT NULL DEFAULT 0,
    quantity_reserved INT NOT NULL DEFAULT 0,
    reorder_point INT DEFAULT 10,
    last_counted_at TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_stocks_tenant FOREIGN KEY (tenant_id) REFERENCES tenants(tenant_id) ON DELETE CASCADE,
    CONSTRAINT fk_stocks_warehouse FOREIGN KEY (warehouse_id) REFERENCES inventory_warehouses(warehouse_id) ON DELETE CASCADE,
    CONSTRAINT fk_stocks_product FOREIGN KEY (product_id) REFERENCES products(product_id) ON DELETE CASCADE,
    CONSTRAINT uq_warehouse_product UNIQUE (warehouse_id, product_id)
);

CREATE TABLE orders (
    order_id UUID PRIMARY KEY,
    tenant_id UUID NOT NULL,
    customer_user_id UUID,
    employee_id UUID,
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) NOT NULL CHECK (status IN ('PENDING', 'PROCESSING', 'SHIPPED', 'DELIVERED', 'CANCELLED', 'REFUNDED')),
    total_amount NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
    tax_amount NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
    shipping_cost NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    shipping_address TEXT,
    billing_address TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_orders_tenant FOREIGN KEY (tenant_id) REFERENCES tenants(tenant_id) ON DELETE CASCADE,
    CONSTRAINT fk_orders_customer FOREIGN KEY (customer_user_id) REFERENCES users_registry(user_id) ON DELETE CASCADE,
    CONSTRAINT fk_orders_employee FOREIGN KEY (employee_id) REFERENCES employees(employee_id) ON DELETE CASCADE
);

CREATE TABLE order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    tenant_id UUID NOT NULL,
    order_id UUID NOT NULL,
    product_id UUID NOT NULL,
    quantity INT NOT NULL,
    unit_price NUMERIC(12, 4) NOT NULL,
    discount_amount NUMERIC(12, 4) NOT NULL DEFAULT 0.00,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_items_tenant FOREIGN KEY (tenant_id) REFERENCES tenants(tenant_id) ON DELETE CASCADE,
    CONSTRAINT fk_items_order FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE CASCADE,
    CONSTRAINT fk_items_product FOREIGN KEY (product_id) REFERENCES products(product_id) ON DELETE CASCADE
);

CREATE TABLE transactions (
    transaction_id UUID PRIMARY KEY,
    tenant_id UUID NOT NULL,
    order_id UUID,
    payment_gateway_ref VARCHAR(255),
    payment_method VARCHAR(50) NOT NULL,
    transaction_amount NUMERIC(15, 2) NOT NULL,
    transaction_status VARCHAR(50) NOT NULL,
    raw_response TEXT,
    processed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_transactions_tenant FOREIGN KEY (tenant_id) REFERENCES tenants(tenant_id) ON DELETE CASCADE,
    CONSTRAINT fk_transactions_order FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE CASCADE
);

CREATE TABLE audit_logs (
    log_id BIGSERIAL PRIMARY KEY,
    tenant_id UUID NOT NULL,
    actor_user_id UUID,
    action_performed VARCHAR(255) NOT NULL,
    target_table VARCHAR(100) NOT NULL,
    target_row_id VARCHAR(255),
    old_values JSON,
    new_values JSON,
    ip_address VARCHAR(45),
    logged_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_audit_tenant FOREIGN KEY (tenant_id) REFERENCES tenants(tenant_id) ON DELETE CASCADE,
    CONSTRAINT fk_audit_user FOREIGN KEY (actor_user_id) REFERENCES users_registry(user_id) ON DELETE CASCADE
);

CREATE INDEX idx_users_registry_tenant_email ON users_registry (tenant_id, email);
CREATE INDEX idx_employees_department_tenant ON employees (tenant_id, department_id);
CREATE INDEX idx_products_sku_tenant ON products (tenant_id, sku);
CREATE INDEX idx_stocks_warehouse_product ON inventory_stocks (tenant_id, warehouse_id, product_id);
CREATE INDEX idx_orders_customer_date ON orders (tenant_id, customer_user_id, order_date DESC);
CREATE INDEX idx_order_items_order_product ON order_items (tenant_id, order_id, product_id);

CREATE VIEW active_orders_summary AS
SELECT 
    o.order_id,
    t.tenant_name,
    o.status,
    o.total_amount,
    o.order_date,
    u.email AS customer_email,
    CONCAT(u.first_name, ' ', u.last_name) AS customer_name,
    COUNT(oi.order_item_id) AS total_items,
    SUM(oi.quantity) AS total_quantity_ordered,
    COALESCE(SUM(oi.quantity * oi.unit_price), 0.00) AS gross_item_revenue,
    COALESCE(SUM(oi.discount_amount), 0.00) AS total_discounts,
    (o.total_amount + o.tax_amount + o.shipping_cost) AS gross_billing_amount,
    CASE 
        WHEN o.total_amount > 1000 THEN 'HIGH_VALUE'
        WHEN o.total_amount > 250 THEN 'MID_VALUE'
        ELSE 'LOW_VALUE'
    END AS order_tier,
    RANK() OVER (PARTITION BY o.tenant_id ORDER BY o.total_amount DESC) AS tenant_order_rank
FROM orders o
JOIN tenants t ON o.tenant_id = t.tenant_id
LEFT JOIN users_registry u ON o.customer_user_id = u.user_id
LEFT JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY o.order_id, t.tenant_id, t.tenant_name, o.status, o.total_amount, o.tax_amount, o.shipping_cost, o.order_date, u.email, u.first_name, u.last_name;

CREATE VIEW warehouse_stock_valuation AS
SELECT 
    w.warehouse_id,
    w.warehouse_name,
    t.tenant_name,
    COUNT(DISTINCT s.product_id) AS distinct_products_count,
    SUM(s.quantity_on_hand) AS total_items_in_stock,
    SUM(s.quantity_on_hand * p.cost_price) AS total_cost_valuation,
    SUM(s.quantity_on_hand * p.retail_price) AS total_retail_valuation,
    SUM(s.quantity_on_hand * p.retail_price) - SUM(s.quantity_on_hand * p.cost_price) AS potential_profit_valuation,
    CASE 
        WHEN SUM(s.quantity_on_hand) = 0 THEN 0.00
        ELSE (SUM(s.quantity_on_hand * p.retail_price) - SUM(s.quantity_on_hand * p.cost_price)) / NULLIF(SUM(s.quantity_on_hand * p.retail_price), 0) * 100
    END AS potential_margin_percentage,
    DENSE_RANK() OVER (PARTITION BY w.tenant_id ORDER BY COALESCE(SUM(s.quantity_on_hand * p.retail_price), 0) DESC) AS valuation_rank_within_tenant
FROM inventory_warehouses w
JOIN tenants t ON w.tenant_id = t.tenant_id
LEFT JOIN inventory_stocks s ON w.warehouse_id = s.warehouse_id
LEFT JOIN products p ON s.product_id = p.product_id
GROUP BY w.warehouse_id, w.warehouse_name, t.tenant_id, t.tenant_name;

INSERT INTO tenants (tenant_id, tenant_name, subdomain, is_active)
VALUES 
    ('a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d', 'Global Retail Corp', 'global-retail', true),
    ('f4e3d2c1-b0a9-8776-5432-10fedcba9876', 'Aero Space Logistics', 'aero-logistics', true);

INSERT INTO departments (tenant_id, department_name, cost_center_code, budget)
VALUES 
    ('a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d', 'Executive Management', 'CC-EXEC-01', 5000000.00),
    ('a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d', 'Sales and Operations', 'CC-SALES-02', 1200000.00),
    ('f4e3d2c1-b0a9-8776-5432-10fedcba9876', 'Flight Engineering', 'CC-ENG-42', 8500000.00);

INSERT INTO users_registry (user_id, tenant_id, email, password_hash, first_name, last_name, is_verified)
VALUES 
    ('11111111-2222-3333-4444-555555555555', 'a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d', 'admin.gr@globalretail.com', 'argon2_hashed_pw_1', 'Alice', 'Smith', true),
    ('22222222-3333-4444-5555-666666666666', 'a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d', 'customer1@gmail.com', 'bcrypt_hashed_pw_2', 'John', 'Doe', true),
    ('33333333-4444-5555-6666-777777777777', 'f4e3d2c1-b0a9-8776-5432-10fedcba9876', 'chief.engineer@aerospace.com', 'scrypt_hashed_pw_3', 'Robert', 'Goddard', true);

INSERT INTO employees (employee_id, tenant_id, user_id, department_id, job_title, salary, hire_date)
VALUES 
    ('99999999-8888-7777-6666-555555555555', 'a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d', '11111111-2222-3333-4444-555555555555', 
     (SELECT department_id FROM departments WHERE cost_center_code = 'CC-EXEC-01' LIMIT 1), 'Chief Executive Officer', 250000.00, '2020-01-15'),
    ('88888888-7777-6666-5555-444444444444', 'f4e3d2c1-b0a9-8776-5432-10fedcba9876', '33333333-4444-5555-6666-777777777777', 
     (SELECT department_id FROM departments WHERE cost_center_code = 'CC-ENG-42' LIMIT 1), 'Lead Aerospace Architect', 185000.00, '2018-06-01');

INSERT INTO products (product_id, tenant_id, sku, upc, product_name, description, category, cost_price, retail_price)
VALUES
    ('aaaaaaaa-bbbb-cccc-dddd-eeeeeeeeeeee', 'a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d', 'PROD-KIT-001', '012345678901', 'Super Toolkit Enterprise', 'Professional grade repair kit containing premium titanium alloy instruments.', 'Hardware', 75.50, 149.99),
    ('bbbbbbbb-cccc-dddd-eeee-ffffffffffff', 'a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d', 'PROD-CAB-002', '012345678902', 'Secure Server Cabinet Base', 'Sturdy enterprise-level structural cabinet with ventilation and smart locks.', 'Infrastructure', 240.00, 499.00),
    ('cccccccc-dddd-eeee-ffff-000000000000', 'f4e3d2c1-b0a9-8776-5432-10fedcba9876', 'PROD-PROP-50', '012345678903', 'Carbon Fiber Propeller Core', 'High aerodynamic efficiency carbon propulsion units for extreme operations.', 'Propulsion', 1250.00, 3100.00);

INSERT INTO inventory_warehouses (warehouse_id, tenant_id, warehouse_name, location_address, capacity_cubic_meters)
VALUES
    (101, 'a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d', 'Berlin Logistics Hub Alpha', 'Industriestrasse 12, 10115 Berlin, Germany', 50000.00),
    (102, 'f4e3d2c1-b0a9-8776-5432-10fedcba9876', 'Houston Launchpad Depot', 'Spaceport Boulevard 77, Houston TX, USA', 120000.00);

INSERT INTO inventory_stocks (tenant_id, warehouse_id, product_id, quantity_on_hand, quantity_reserved, reorder_point)
VALUES
    ('a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d', 101, 'aaaaaaaa-bbbb-cccc-dddd-eeeeeeeeeeee', 450, 25, 50),
    ('a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d', 101, 'bbbbbbbb-cccc-dddd-eeee-ffffffffffff', 80, 5, 10),
    ('f4e3d2c1-b0a9-8776-5432-10fedcba9876', 102, 'cccccccc-dddd-eeee-ffff-000000000000', 15, 2, 3);

INSERT INTO orders (order_id, tenant_id, customer_user_id, employee_id, order_date, status, total_amount, tax_amount, shipping_cost, shipping_address, billing_address)
VALUES
    ('90000000-0000-0000-0000-000000000009', 'a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d', '22222222-3333-4444-5555-666666666666', NULL, CURRENT_TIMESTAMP - INTERVAL '2 days', 'PROCESSING', 648.99, 123.30, 15.00, 'Customer Street 1, Berlin', 'Customer Street 1, Berlin');

INSERT INTO order_items (tenant_id, order_id, product_id, quantity, unit_price, discount_amount)
VALUES
    ('a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d', '90000000-0000-0000-0000-000000000009', 'aaaaaaaa-bbbb-cccc-dddd-eeeeeeeeeeee', 1, 149.99, 0.00),
    ('a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d', '90000000-0000-0000-0000-000000000009', 'bbbbbbbb-cccc-dddd-eeee-ffffffffffff', 1, 499.00, 0.00);

INSERT INTO transactions (transaction_id, tenant_id, order_id, payment_gateway_ref, payment_method, transaction_amount, transaction_status, raw_response)
VALUES
    ('70000000-0000-0000-0000-000000000007', 'a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d', '90000000-0000-0000-0000-000000000009', 'ch_3Mv89KL9s8f7a', 'CREDIT_CARD', 787.29, 'SUCCESS', '{"status":"approved","charge_id":"ch_3Mv89KL9s8f7a","card_brand":"Visa"}');

INSERT INTO audit_logs (tenant_id, actor_user_id, action_performed, target_table, target_row_id, old_values, new_values)
VALUES
    ('a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d', '11111111-2222-3333-4444-555555555555', 'CREATE_ORDER', 'orders', '90000000-0000-0000-0000-000000000009', '{}', '{"status":"PROCESSING","total":648.99}');

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO erp_admin_user;
GRANT SELECT, USAGE, UPDATE ON ALL SEQUENCES IN SCHEMA public TO erp_admin_user;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO erp_reporting_user;
REVOKE INSERT, UPDATE, DELETE ON audit_logs FROM erp_reporting_user;
REVOKE INSERT, UPDATE, DELETE ON transactions FROM erp_reporting_user;

GRANT SELECT, INSERT, UPDATE ON orders TO erp_staff_user;
GRANT SELECT, INSERT, UPDATE ON order_items TO erp_staff_user;
GRANT SELECT, INSERT, UPDATE ON inventory_stocks TO erp_staff_user;
GRANT SELECT ON products TO erp_staff_user;
GRANT SELECT ON tenants TO erp_staff_user;