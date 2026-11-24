DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS configurations;
DROP TABLE IF EXISTS product_inventory;
DROP TABLE IF EXISTS vendors;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INT REFERENCES departments(id),
    salary INT,
    status VARCHAR(50)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INT REFERENCES employees(id)
);

CREATE TABLE project_members (
    project_id INT REFERENCES projects(id),
    employee_id INT REFERENCES employees(id),
    role VARCHAR(100),
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    task_name VARCHAR(255),
    priority INT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    target_table VARCHAR(100),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    actor_id INT
);

CREATE TABLE configurations (
    key_name VARCHAR(100) PRIMARY KEY,
    key_value TEXT,
    last_updated TIMESTAMP
);

CREATE TABLE vendors (
    vendor_id SERIAL PRIMARY KEY,
    vendor_name VARCHAR(255),
    contact_email VARCHAR(255),
    rating INT
);

CREATE TABLE product_inventory (
    item_id SERIAL PRIMARY KEY,
    item_name VARCHAR(255),
    stock_count INT,
    vendor_id INT REFERENCES vendors(vendor_id),
    warehouse_location VARCHAR(100)
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT ON departments TO manager_role;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (name, code) VALUES ('Sales', 'SLS');
INSERT INTO departments (name, code) VALUES ('HR', 'HRM');
INSERT INTO departments (name, code) VALUES ('Finance', 'FIN');

INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('John', 'Doe', 'jdoe@corp.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Jane', 'Smith', 'jsmith@corp.com', 1, 98000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Bob', 'Wilson', 'bwilson@corp.com', 2, 75000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Alice', 'Brown', 'abrown@corp.com', 3, 82000);

INSERT INTO projects (title, budget, start_date, manager_id) VALUES ('Alpha Phase', 500000.00, '2023-01-01', 1);
INSERT INTO projects (title, budget, start_date, manager_id) VALUES ('Beta Phase', 250000.00, '2023-06-01', 2);

INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Requirement Analysis', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'System Architecture', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Design Review', 2);

INSERT INTO vendors (vendor_name, contact_email, rating) VALUES ('Tech Supply', 'sales@techsupp.com', 5);
INSERT INTO vendors (vendor_name, contact_email, rating) VALUES ('Office Depot', 'orders@offdep.com', 4);

INSERT INTO product_inventory (item_name, stock_count, vendor_id, warehouse_location) VALUES ('Laptops', 50, 1, 'WH-A1');
INSERT INTO product_inventory (item_name, stock_count, vendor_id, warehouse_location) VALUES ('Monitors', 100, 1, 'WH-A2');

ALTER TABLE employees ADD COLUMN hire_date DATE;
ALTER TABLE projects ADD COLUMN priority_level INT;
ALTER TABLE departments ADD COLUMN budget_center_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN assignee_id INT;
ALTER TABLE vendors ADD COLUMN contract_expiry DATE;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 50000;
ALTER TABLE projects ALTER COLUMN budget SET DEFAULT 0;
ALTER TABLE product_inventory ALTER COLUMN stock_count SET DEFAULT 0;
ALTER TABLE departments ALTER COLUMN name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_name SET NOT NULL;
ALTER TABLE vendors ALTER COLUMN vendor_name SET NOT NULL;
ALTER TABLE project_members ALTER COLUMN role SET NOT NULL;

UPDATE employees SET salary = salary + 1000 WHERE dept_id = 1;
UPDATE projects SET priority_level = 1 WHERE budget > 300000;
UPDATE projects SET priority_level = 2 WHERE budget <= 300000;
UPDATE product_inventory SET warehouse_location = 'WH-B1' WHERE item_name = 'Monitors';
UPDATE vendors SET rating = 5 WHERE vendor_name = 'Office Depot';

DELETE FROM project_tasks WHERE task_name = 'Old Task';
DELETE FROM product_inventory WHERE stock_count < 0;
DELETE FROM employees WHERE email IS NULL;

-- End of migration script execution logic