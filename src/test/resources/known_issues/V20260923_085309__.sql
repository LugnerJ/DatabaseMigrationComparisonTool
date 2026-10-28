DROP VIEW IF EXISTS project_summary_view;
DROP VIEW IF EXISTS inventory_status_view;
DROP VIEW IF EXISTS employee_performance_view;

DROP TABLE IF EXISTS purchase_order_details;
DROP TABLE IF EXISTS purchase_orders;
DROP TABLE IF EXISTS inventory_items;
DROP TABLE IF EXISTS suppliers;
DROP TABLE IF EXISTS warehouses;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;

CREATE FUNCTION inline_cleanup() RETURNS void AS $$
BEGIN
    IF EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'erp_admin') THEN
        REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM erp_admin;
        REVOKE ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public FROM erp_admin;
        REVOKE ALL PRIVILEGES ON SCHEMA public FROM erp_admin;
        DROP USER erp_admin;
    END IF;
    IF EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'erp_read_only') THEN
        REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM erp_read_only;
        REVOKE ALL PRIVILEGES ON SCHEMA public FROM erp_read_only;
        DROP USER erp_read_only;
    END IF;
    IF EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'erp_analyst') THEN
        REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM erp_analyst;
        REVOKE ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public FROM erp_analyst;
        REVOKE ALL PRIVILEGES ON SCHEMA public FROM erp_analyst;
        DROP USER erp_analyst;
    END IF;
END;
$$ LANGUAGE plpgsql;

SELECT inline_cleanup();
DROP FUNCTION inline_cleanup();

CREATE USER erp_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER erp_read_only WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER erp_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL UNIQUE,
    budget NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
    description TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    middle_name VARCHAR(100),
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2) NOT NULL,
    dept_id INT REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE,
    performance_score INT DEFAULT 3
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    budget NUMERIC(15, 2) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    lead_emp_id INT REFERENCES employees(emp_id),
    status VARCHAR(50) DEFAULT 'PLANNING'
);

CREATE TABLE project_assignments (
    project_id INT REFERENCES projects(project_id),
    emp_id INT REFERENCES employees(emp_id),
    hours_allocated INT NOT NULL DEFAULT 40,
    role VARCHAR(100) NOT NULL,
    assigned_date DATE DEFAULT CURRENT_DATE,
    PRIMARY KEY (project_id, emp_id)
);

CREATE TABLE warehouses (
    warehouse_id SERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL UNIQUE,
    location VARCHAR(255) NOT NULL,
    capacity INT NOT NULL,
    is_refrigerated BOOLEAN DEFAULT FALSE
);

CREATE TABLE inventory_items (
    item_id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    sku VARCHAR(50) NOT NULL UNIQUE,
    unit_price NUMERIC(10, 2) NOT NULL,
    quantity_in_stock INT NOT NULL DEFAULT 0,
    warehouse_id INT REFERENCES warehouses(warehouse_id)
);

CREATE TABLE suppliers (
    supplier_id SERIAL PRIMARY KEY,
    company_name VARCHAR(200) NOT NULL,
    contact_name VARCHAR(150),
    phone VARCHAR(50),
    email VARCHAR(255) UNIQUE,
    rating INT DEFAULT 5
);

CREATE TABLE purchase_orders (
    order_id SERIAL PRIMARY KEY,
    supplier_id INT REFERENCES suppliers(supplier_id),
    order_date DATE NOT NULL DEFAULT CURRENT_DATE,
    total_amount NUMERIC(15, 2) DEFAULT 0.00,
    status VARCHAR(50) NOT NULL DEFAULT 'PENDING'
);

CREATE TABLE purchase_order_details (
    detail_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES purchase_orders(order_id),
    item_id INT REFERENCES inventory_items(item_id),
    quantity INT NOT NULL,
    unit_cost NUMERIC(10, 2) NOT NULL
);

CREATE TABLE audit_logs (
    log_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    action VARCHAR(50) NOT NULL,
    executed_by VARCHAR(100) DEFAULT CURRENT_USER,
    executed_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    payload JSONB
);

CREATE VIEW employee_performance_view AS
SELECT
    e.emp_id,
    e.first_name || ' ' || COALESCE(e.middle_name || ' ', '') || e.last_name AS full_name,
    e.email,
    e.salary,
    d.name AS department_name,
    COALESCE(SUM(pa.hours_allocated), 0) AS total_project_hours,
    COUNT(pa.project_id) AS total_projects,
    CASE
        WHEN e.salary > 100000 THEN 'Tier 1'
        WHEN e.salary BETWEEN 60000 AND 100000 THEN 'Tier 2'
        ELSE 'Tier 3'
    END AS salary_tier,
    CASE
        WHEN COUNT(pa.project_id) = 0 THEN 'Bench'
        WHEN SUM(pa.hours_allocated) > 60 THEN 'Overutilized'
        WHEN SUM(pa.hours_allocated) BETWEEN 30 AND 60 THEN 'Optimal'
        ELSE 'Underutilized'
    END AS utilization_status,
    AVG(e.performance_score) OVER (PARTITION BY e.dept_id) as dept_avg_performance
FROM employees e
LEFT JOIN departments d ON e.dept_id = d.dept_id
LEFT JOIN project_assignments pa ON e.emp_id = pa.emp_id
GROUP BY e.emp_id, e.first_name, e.middle_name, e.last_name, e.email, e.salary, d.name, e.dept_id, e.performance_score;

CREATE VIEW inventory_status_view AS
SELECT
    i.item_id,
    i.sku,
    i.name AS item_name,
    i.quantity_in_stock,
    i.unit_price,
    (i.quantity_in_stock * i.unit_price) AS total_value,
    w.name AS warehouse_name,
    w.location AS warehouse_location,
    CASE
        WHEN i.quantity_in_stock = 0 THEN 'OUT OF STOCK'
        WHEN i.quantity_in_stock < 10 THEN 'CRITICAL LOW'
        WHEN i.quantity_in_stock < 50 THEN 'LOW STOCK'
        WHEN i.quantity_in_stock > (w.capacity * 0.1) THEN 'OVERSTOCKED'
        ELSE 'NORMAL'
    END AS stock_level_status,
    RANK() OVER (PARTITION BY i.warehouse_id ORDER BY (i.quantity_in_stock * i.unit_price) DESC) as value_rank_in_warehouse
FROM inventory_items i
INNER JOIN warehouses w ON i.warehouse_id = w.warehouse_id;

CREATE VIEW project_summary_view AS
SELECT
    p.project_id,
    p.name AS project_name,
    p.budget,
    p.start_date,
    p.end_date,
    p.status,
    e.first_name || ' ' || e.last_name AS lead_name,
    COUNT(pa.emp_id) AS team_size,
    COALESCE(SUM(pa.hours_allocated), 0) AS total_hours_allocated,
    (p.budget / NULLIF(COALESCE(SUM(pa.hours_allocated), 0), 0)) AS budget_per_hour,
    CASE
        WHEN p.end_date IS NULL THEN 'Ongoing'
        WHEN p.end_date < CURRENT_DATE THEN 'Completed'
        ELSE 'Scheduled'
    END AS timeframe_status
FROM projects p
LEFT JOIN employees e ON p.lead_emp_id = e.emp_id
LEFT JOIN project_assignments pa ON p.project_id = pa.project_id
GROUP BY p.project_id, p.name, p.budget, p.start_date, p.end_date, p.status, e.first_name, e.last_name;

INSERT INTO departments (name, budget, description) VALUES
('Engineering', 1250000.00, 'Software and systems engineering division'),
('Sales', 750000.00, 'Global sales and business development'),
('Logistics', 500000.00, 'Supply chain and warehousing management'),
('Human Resources', 300000.00, 'Talent acquisition and employee relations');

INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id, performance_score, middle_name) VALUES
('John', 'Doe', 'john.doe@company.com', '2021-03-15', 95000.00, 1, 4, 'William'),
('Jane', 'Smith', 'jane.smith@company.com', '2020-06-01', 115000.00, 1, 5, 'Elizabeth'),
('Alice', 'Johnson', 'alice.johnson@company.com', '2022-01-10', 65000.00, 2, 3, NULL),
('Bob', 'Brown', 'bob.brown@company.com', '2019-11-20', 80000.00, 3, 4, 'Arthur'),
('Charlie', 'Green', 'charlie.green@company.com', '2023-05-01', 55000.00, 4, 3, 'David');

INSERT INTO projects (name, budget, start_date, end_date, lead_emp_id, status) VALUES
('Project Alpha', 500000.00, '2023-01-01', '2023-12-31', 2, 'ACTIVE'),
('Project Beta', 300000.00, '2023-06-01', NULL, 1, 'ACTIVE'),
('Project Gamma', 150000.00, '2024-02-01', '2024-08-01', 3, 'PLANNING');

INSERT INTO project_assignments (project_id, emp_id, hours_allocated, role) VALUES
(1, 1, 20, 'Lead Architect'),
(1, 2, 40, 'Project Lead'),
(2, 1, 30, 'Developer'),
(2, 4, 10, 'Logistics Advisor'),
(3, 3, 40, 'Sales Rep');

INSERT INTO warehouses (name, location, capacity, is_refrigerated) VALUES
('Central Hub', '123 Logistics Way, Chicago, IL', 50000, FALSE),
('Cold Storage West', '456 Frost Ave, Denver, CO', 15000, TRUE),
('East Distribution', '789 Harbor Blvd, Newark, NJ', 35000, FALSE);

INSERT INTO inventory_items (name, sku, unit_price, quantity_in_stock, warehouse_id) VALUES
('Standard Widget', 'WID-STD-001', 12.50, 1200, 1),
('Premium Widget', 'WID-PRM-002', 25.00, 450, 1),
('Temperature Sensor', 'SEN-TMP-099', 45.00, 8, 2),
('Heated Storage Box', 'BOX-HTD-555', 150.00, 0, 2),
('Heavy Duty Pallet', 'PLT-HDY-888', 85.00, 3200, 3);

INSERT INTO suppliers (company_name, contact_name, phone, email, rating) VALUES
('Global Parts Corp', 'Mark Davis', '555-0199', 'parts@globalcorp.com', 4),
('Sensors R Us', 'Elena Rostova', '555-0288', 'contact@sensorsrus.com', 5),
('Logistics Solutions Inc', 'Tom Miller', '555-0377', 'info@logistics-solutions.com', 3);

INSERT INTO purchase_orders (supplier_id, order_date, total_amount, status) VALUES
(1, '2023-10-01', 12500.00, 'COMPLETED'),
(2, '2023-10-15', 3600.00, 'SHIPPED'),
(3, '2023-10-20', 8500.00, 'PENDING');

INSERT INTO purchase_order_details (order_id, item_id, quantity, unit_cost) VALUES
(1, 1, 1000, 12.50),
(2, 3, 80, 45.00),
(3, 5, 100, 85.00);

INSERT INTO audit_logs (table_name, action, payload) VALUES
('employees', 'INSERT', '{"emp_id": 1, "action": "Initial employee record created for John Doe"}'),
('inventory_items', 'UPDATE', '{"item_id": 3, "action": "Stock critical alert triggered for Temperature Sensor"}');

GRANT USAGE ON SCHEMA public TO erp_read_only;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO erp_read_only;

GRANT USAGE, CREATE ON SCHEMA public TO erp_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO erp_admin;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO erp_admin;

GRANT USAGE ON SCHEMA public TO erp_analyst;
GRANT SELECT ON TABLE inventory_status_view TO erp_analyst;
GRANT SELECT ON TABLE employee_performance_view TO erp_analyst;
GRANT SELECT, INSERT ON TABLE audit_logs TO erp_analyst;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE audit_logs_log_id_seq TO erp_analyst;