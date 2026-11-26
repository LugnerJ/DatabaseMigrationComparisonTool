DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS user_audit_logs;
DROP TABLE IF EXISTS company_metadata;
DROP TABLE IF EXISTS inventory_items;
DROP TABLE IF EXISTS warehouse_locations;
DROP TABLE IF EXISTS suppliers;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    dept_code VARCHAR(10) UNIQUE,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    dept_id INTEGER REFERENCES departments(dept_id),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    manager_id INTEGER REFERENCES employees(emp_id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(emp_id),
    priority INTEGER,
    deadline TIMESTAMP
);

CREATE TABLE user_audit_logs (
    log_id SERIAL PRIMARY KEY,
    username VARCHAR(50),
    action_type VARCHAR(50),
    execution_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    affected_table VARCHAR(50)
);

CREATE TABLE company_metadata (
    meta_key VARCHAR(50) PRIMARY KEY,
    meta_value VARCHAR(255)
);

CREATE TABLE suppliers (
    supplier_id INTEGER PRIMARY KEY,
    supplier_name VARCHAR(100),
    contact_name VARCHAR(100),
    rating INTEGER
);

CREATE TABLE warehouse_locations (
    location_id INTEGER PRIMARY KEY,
    zone_name VARCHAR(20),
    aisle INTEGER,
    shelf INTEGER
);

CREATE TABLE inventory_items (
    item_id INTEGER PRIMARY KEY,
    item_name VARCHAR(100),
    supplier_id INTEGER REFERENCES suppliers(supplier_id),
    location_id INTEGER REFERENCES warehouse_locations(location_id),
    quantity INTEGER,
    reorder_level INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON inventory_items TO analyst_user;

GRANT SELECT, INSERT ON project_tasks TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT ON project_members TO developer_user;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate INTEGER;
ALTER TABLE inventory_items ADD COLUMN category VARCHAR(50);
ALTER TABLE inventory_items ADD COLUMN added_by VARCHAR(50);
ALTER TABLE suppliers ADD COLUMN country VARCHAR(50);
ALTER TABLE departments ADD COLUMN building_name VARCHAR(50);
ALTER TABLE user_audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE warehouse_locations ADD COLUMN temperature_control BOOLEAN;

INSERT INTO departments VALUES (1, 'Engineering', 'ENG', 500000, CURRENT_TIMESTAMP, 'Alpha');
INSERT INTO departments VALUES (2, 'Human Resources', 'HR', 100000, CURRENT_TIMESTAMP, 'Beta');
INSERT INTO departments VALUES (3, 'Finance', 'FIN', 250000, CURRENT_TIMESTAMP, 'Gamma');

INSERT INTO employees VALUES (101, 'John', 'Doe', 1, 'john.doe@corp.com', '2020-01-01', 80000, TRUE, '555-0101', '101A');
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 1, 'jane.smith@corp.com', '2021-05-15', 85000, TRUE, '555-0102', '102A');

INSERT INTO projects VALUES (5001, 'Cloud Migration', 101, '2023-01-01', '2023-12-31', 'In Progress', 'Migrating legacy systems', 50000);
INSERT INTO projects VALUES (5002, 'Security Audit', 102, '2023-06-01', '2023-09-01', 'Planned', 'Quarterly security review', 20000);

INSERT INTO warehouse_locations VALUES (10, 'Cold Storage', 1, 1, TRUE);
INSERT INTO warehouse_locations VALUES (11, 'General', 2, 5, FALSE);

INSERT INTO suppliers VALUES (900, 'Global Parts', 'Alice', 5, 'USA');
INSERT INTO suppliers VALUES (901, 'Tech Hub', 'Bob', 4, 'Germany');

INSERT INTO inventory_items VALUES (7001, 'Server Rack', 900, 11, 5, 2, 'Hardware', 'Admin');
INSERT INTO inventory_items VALUES (7002, 'Cooling Unit', 901, 10, 2, 1, 'Infrastructure', 'Admin');

INSERT INTO user_audit_logs (username, action_type, affected_table, ip_address) VALUES ('admin', 'LOGIN', 'auth', '127.0.0.1');
INSERT INTO user_audit_logs (username, action_type, affected_table, ip_address) VALUES ('admin', 'CREATE', 'projects', '127.0.0.1');

INSERT INTO company_metadata VALUES ('company_name', 'Global Tech Solutions');
INSERT INTO company_metadata VALUES ('fiscal_year_start', '01-01');

UPDATE employees SET salary = salary + 5000 WHERE dept_id = 1;
UPDATE projects SET status = 'Completed' WHERE status = 'Planned' AND end_date < '2024-01-01';
UPDATE inventory_items SET quantity = quantity - 1 WHERE item_id = 7001;
UPDATE departments SET budget = budget + 10000 WHERE dept_name = 'Engineering';
UPDATE suppliers SET rating = rating + 1 WHERE country = 'USA';
UPDATE warehouse_locations SET zone_name = 'Advanced Cold' WHERE location_id = 10;
UPDATE company_metadata SET meta_value = 'Tech Solutions Inc' WHERE meta_key = 'company_name';
UPDATE project_tasks SET priority = 1 WHERE task_name LIKE '%Urgent%';
UPDATE employees SET is_active = FALSE WHERE email LIKE '%@oldcorp.com';
UPDATE project_members SET role = 'Lead' WHERE role = 'Senior Developer';