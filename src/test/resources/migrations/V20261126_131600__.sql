DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS work_logs;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_assets;
DROP USER IF EXISTS admin_user;
DROP USER IF EXISTS analyst_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    floor_number INTEGER,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    description TEXT,
    department_id INTEGER REFERENCES departments(id)
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    hire_date DATE,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(id)
);
CREATE TABLE employee_tasks (
    task_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    task_name VARCHAR(200),
    status VARCHAR(50),
    due_date TIMESTAMP
);
CREATE TABLE work_logs (
    log_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES employee_tasks(task_id),
    hours_worked NUMERIC(5, 2),
    log_date DATE,
    note TEXT
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_name VARCHAR(100)
);
CREATE TABLE company_assets (
    asset_id SERIAL PRIMARY KEY,
    asset_tag VARCHAR(50) UNIQUE,
    asset_type VARCHAR(50),
    purchase_date DATE,
    value_amount INTEGER,
    assigned_to_employee_id INTEGER REFERENCES employees(id)
);
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO admin_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
INSERT INTO departments (department_name, floor_number, budget) VALUES ('Engineering', 2, 500000.00);
INSERT INTO departments (department_name, floor_number, budget) VALUES ('HR', 1, 150000.00);
INSERT INTO projects (project_title, start_date, end_date, priority_level, department_id) VALUES ('Database Migration', '2023-01-01', '2023-12-31', 1, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('John', 'Doe', 'john.doe@corp.com', '2022-05-15', 85000, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2021-09-10', 92000, 1);
INSERT INTO employee_tasks (employee_id, task_name, status, due_date) VALUES (1, 'Optimize Queries', 'In Progress', '2023-10-01');
INSERT INTO employee_tasks (employee_id, task_name, status, due_date) VALUES (2, 'Security Audit', 'Pending', '2023-11-15');
INSERT INTO work_logs (task_id, hours_worked, log_date, note) VALUES (1, 4.5, '2023-09-20', 'Index creation');
INSERT INTO work_logs (task_id, hours_worked, log_date, note) VALUES (1, 3.0, '2023-09-21', 'Query refactoring');
INSERT INTO work_logs (task_id, hours_worked, log_date, note) VALUES (2, 2.0, '2023-09-22', 'Documenting access rights');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 2, 'Systems Analyst');
INSERT INTO company_assets (asset_tag, asset_type, purchase_date, value_amount, assigned_to_employee_id) VALUES ('LAP-001', 'Laptop', '2023-01-10', 1200, 1);
INSERT INTO company_assets (asset_tag, asset_type, purchase_date, value_amount, assigned_to_employee_id) VALUES ('LAP-002', 'Laptop', '2023-02-15', 1500, 2);
INSERT INTO company_assets (asset_tag, asset_type, purchase_date, value_amount) VALUES ('MON-001', 'Monitor', '2023-03-01', 300);
INSERT INTO company_assets (asset_tag, asset_type, purchase_date, value_amount) VALUES ('MON-002', 'Monitor', '2023-03-01', 300);
INSERT INTO company_assets (asset_tag, asset_type, purchase_date, value_amount) VALUES ('OFF-CHAIR', 'Chair', '2023-04-10', 250);
INSERT INTO company_assets (asset_tag, asset_type, purchase_date, value_amount) VALUES ('PRT-001', 'Printer', '2023-05-20', 800);
INSERT INTO company_assets (asset_tag, asset_type, purchase_date, value_amount) VALUES ('KBD-001', 'Keyboard', '2023-06-01', 100);
INSERT INTO company_assets (asset_tag, asset_type, purchase_date, value_amount) VALUES ('MOU-001', 'Mouse', '2023-06-01', 50);
INSERT INTO company_assets (asset_tag, asset_type, purchase_date, value_amount) VALUES ('HD-001', 'Hard Drive', '2023-07-15', 150);
INSERT INTO company_assets (asset_tag, asset_type, purchase_date, value_amount) VALUES ('TAB-001', 'Tablet', '2023-08-01', 600);
INSERT INTO company_assets (asset_tag, asset_type, purchase_date, value_amount) VALUES ('TAB-002', 'Tablet', '2023-08-01', 600);
INSERT INTO company_assets (asset_tag, asset_type, purchase_date, value_amount) VALUES ('TAB-003', 'Tablet', '2023-08-01', 600);
INSERT INTO company_assets (asset_tag, asset_type, purchase_date, value_amount) VALUES ('CAB-001', 'Cable', '2023-09-01', 20);
INSERT INTO company_assets (asset_tag, asset_type, purchase_date, value_amount) VALUES ('CAB-002', 'Cable', '2023-09-01', 20);
INSERT INTO company_assets (asset_tag, asset_type, purchase_date, value_amount) VALUES ('CAB-003', 'Cable', '2023-09-01', 20);
INSERT INTO company_assets (asset_tag, asset_type, purchase_date, value_amount) VALUES ('CAB-004', 'Cable', '2023-09-01', 20);
INSERT INTO company_assets (asset_tag, asset_type, purchase_date, value_amount) VALUES ('CAB-005', 'Cable', '2023-09-01', 20);
INSERT INTO company_assets (asset_tag, asset_type, purchase_date, value_amount) VALUES ('CAB-006', 'Cable', '2023-09-01', 20);
INSERT INTO company_assets (asset_tag, asset_type, purchase_date, value_amount) VALUES ('CAB-007', 'Cable', '2023-09-01', 20);
INSERT INTO company_assets (asset_tag, asset_type, purchase_date, value_amount) VALUES ('CAB-008', 'Cable', '2023-09-01', 20);
INSERT INTO company_assets (asset_tag, asset_type, purchase_date, value_amount) VALUES ('CAB-009', 'Cable', '2023-09-01', 20);
INSERT INTO company_assets (asset_tag, asset_type, purchase_date, value_amount) VALUES ('CAB-010', 'Cable', '2023-09-01', 20);
INSERT INTO company_assets (asset_tag, asset_type, purchase_date, value_amount) VALUES ('USB-001', 'Hub', '2023-09-10', 50);
INSERT INTO company_assets (asset_tag, asset_type, purchase_date, value_amount) VALUES ('USB-002', 'Hub', '2023-09-10', 50);
INSERT INTO company_assets (asset_tag, asset_type, purchase_date, value_amount) VALUES ('USB-003', 'Hub', '2023-09-10', 50);
INSERT INTO company_assets (asset_tag, asset_type, purchase_date, value_amount) VALUES ('USB-004', 'Hub', '2023-09-10', 50);
INSERT INTO company_assets (asset_tag, asset_type, purchase_date, value_amount) VALUES ('USB-005', 'Hub', '2023-09-10', 50);
INSERT INTO company_assets (asset_tag, asset_type, purchase_date, value_amount) VALUES ('USB-006', 'Hub', '2023-09-10', 50);
INSERT INTO company_assets (asset_tag, asset_type, purchase_date, value_amount) VALUES ('USB-007', 'Hub', '2023-09-10', 50);
INSERT INTO company_assets (asset_tag, asset_type, purchase_date, value_amount) VALUES ('USB-008', 'Hub', '2023-09-10', 50);
INSERT INTO company_assets (asset_tag, asset_type, purchase_date, value_amount) VALUES ('USB-009', 'Hub', '2023-09-10', 50);
INSERT INTO company_assets (asset_tag, asset_type, purchase_date, value_amount) VALUES ('USB-010', 'Hub', '2023-09-10', 50);
INSERT INTO company_assets (asset_tag, asset_type, purchase_date, value_amount) VALUES ('CAM-001', 'Camera', '2023-09-15', 200);
INSERT INTO company_assets (asset_tag, asset_type, purchase_date, value_amount) VALUES ('MIC-001', 'Mic', '2023-09-15', 100);
INSERT INTO company_assets (asset_tag, asset_type, purchase_date, value_amount) VALUES ('SPK-001', 'Speaker', '2023-09-15', 150);
INSERT INTO company_assets (asset_tag, asset_type, purchase_date, value_amount) VALUES ('LTG-001', 'Light', '2023-09-15', 80);
INSERT INTO company_assets (asset_tag, asset_type, purchase_date, value_amount) VALUES ('STND-001', 'Stand', '2023-09-15', 40);
INSERT INTO company_assets (asset_tag, asset_type, purchase_date, value_amount) VALUES ('STND-002', 'Stand', '2023-09-15', 40);
INSERT INTO company_assets (asset_tag, asset_type, purchase_date, value_amount) VALUES ('STND-003', 'Stand', '2023-09-15', 40);
INSERT INTO company_assets (asset_tag, asset_type, purchase_date, value_amount) VALUES ('STND-004', 'Stand', '2023-09-15', 40);
INSERT INTO company_assets (asset_tag, asset_type, purchase_date, value_amount) VALUES ('STND-005', 'Stand', '2023-09-15', 40);
INSERT INTO company_assets (asset_tag, asset_type, purchase_date, value_amount) VALUES ('STND-006', 'Stand', '2023-09-15', 40);
INSERT INTO company_assets (asset_tag, asset_type, purchase_date, value_amount) VALUES ('BAG-001', 'Bag', '2023-09-20', 50);
INSERT INTO company_assets (asset_tag, asset_type, purchase_date, value_amount) VALUES ('BAG-002', 'Bag', '2023-09-20', 50);
INSERT INTO company_assets (asset_tag, asset_type, purchase_date, value_amount) VALUES ('BAG-003', 'Bag', '2023-09-20', 50);
INSERT INTO company_assets (asset_tag, asset_type, purchase_date, value_amount) VALUES ('BAG-004', 'Bag', '2023-09-20', 50);
INSERT INTO company_assets (asset_tag, asset_type, purchase_date, value_amount) VALUES ('BAG-005', 'Bag', '2023-09-20', 50);
INSERT INTO company_assets (asset_tag, asset_type, purchase_date, value_amount) VALUES ('BAG-006', 'Bag', '2023-09-20', 50);
INSERT INTO company_assets (asset_tag, asset_type, purchase_date, value_amount) VALUES ('BAG-007', 'Bag', '2023-09-20', 50);
INSERT INTO company_assets (asset_tag, asset_type, purchase_date, value_amount) VALUES ('BAG-008', 'Bag', '2023-09-20', 50);
INSERT INTO company_assets (asset_tag, asset_type, purchase_date, value_amount) VALUES ('BAG-009', 'Bag', '2023-09-20', 50);
INSERT INTO company_assets (asset_tag, asset_type, purchase_date, value_amount) VALUES ('BAG-010', 'Bag', '2023-09-20', 50);
INSERT INTO company_assets (asset_tag, asset_type, purchase_date, value_amount) VALUES ('PAD-001', 'Pad', '2023-09-25', 10);
INSERT INTO company_assets (asset_tag, asset_type, purchase_date, value_amount) VALUES ('PAD-002', 'Pad', '2023-09-25', 10);
INSERT INTO company_assets (asset_tag, asset_type, purchase_date, value_amount) VALUES ('PAD-003', 'Pad', '2023-09-25', 10);
INSERT INTO company_assets (asset_tag, asset_type, purchase_date, value_amount) VALUES ('PAD-004', 'Pad', '2023-09-25', 10);
INSERT INTO company_assets (asset_tag, asset_type, purchase_date, value_amount) VALUES ('PAD-005', 'Pad', '2023-09-25', 10);
INSERT INTO company_assets (asset_tag, asset_type, purchase_date, value_amount) VALUES ('PAD-006', 'Pad', '2023-09-25', 10);
INSERT INTO company_assets (asset_tag, asset_type, purchase_date, value_amount) VALUES ('PAD-007', 'Pad', '2023-09-25', 10);
INSERT INTO company_assets (asset_tag, asset_type, purchase_date, value_amount) VALUES ('PAD-008', 'Pad', '2023-09-25', 10);
INSERT INTO company_assets (asset_tag, asset_type, purchase_date, value_amount) VALUES ('PAD-009', 'Pad', '2023-09-25', 10);
INSERT INTO company_assets (asset_tag, asset_type, purchase_date, value_amount) VALUES ('PAD-010', 'Pad', '2023-09-25', 10);
INSERT INTO company_assets (asset_tag, asset_type, purchase_date, value_amount) VALUES ('PEN-001', 'Pen', '2023-09-25', 5);
INSERT INTO company_assets (asset_tag, asset_type, purchase_date, value_amount) VALUES ('PEN-002', 'Pen', '2023-09-25', 5);
INSERT INTO company_assets (asset_tag, asset_type, purchase_date, value_amount) VALUES ('PEN-003', 'Pen', '2023-09-25', 5);
INSERT INTO company_assets (asset_tag, asset_type, purchase_date, value_amount) VALUES ('PEN-004', 'Pen', '2023-09-25', 5);
INSERT INTO company_assets (asset_tag, asset_type, purchase_date, value_amount) VALUES ('PEN-005', 'Pen', '2023-09-25', 5);
INSERT INTO company_assets (asset_tag, asset_type, purchase_date, value_amount) VALUES ('PEN-006', 'Pen', '2023-09-25', 5);
INSERT INTO company_assets (asset_tag, asset_type, purchase_date, value_amount) VALUES ('PEN-007', 'Pen', '2023-09-25', 5);
INSERT INTO company_assets (asset_tag, asset_type, purchase_date, value_amount) VALUES ('PEN-008', 'Pen', '2023-09-25', 5);
INSERT INTO company_assets (asset_tag, asset_type, purchase_date, value_amount) VALUES ('PEN-009', 'Pen', '2023-09-25', 5);
INSERT INTO company_assets (asset_tag, asset_type, purchase_date, value_amount) VALUES ('PEN-010', 'Pen', '2023-09-25', 5);
INSERT INTO company_assets (asset_tag, asset_type, purchase_date, value_amount) VALUES ('BOT-001', 'Bottle', '2023-09-25', 15);
INSERT INTO company_assets (asset_tag, asset_type, purchase_date, value_amount) VALUES ('BOT-002', 'Bottle', '2023-09-25', 15);
INSERT INTO company_assets (asset_tag, asset_type, purchase_date, value_amount) VALUES ('BOT-003', 'Bottle', '2023-09-25', 15);
INSERT INTO company_assets (asset_tag, asset_type, purchase_date, value_amount) VALUES ('BOT-004', 'Bottle', '2023-09-25', 15);
INSERT INTO company_assets (asset_tag, asset_type, purchase_date, value_amount) VALUES ('BOT-005', 'Bottle', '2023-09-25', 15);
INSERT INTO company_assets (asset_tag, asset_type, purchase_date, value_amount) VALUES ('BOT-006', 'Bottle', '2023-09-25', 15);
INSERT INTO company_assets (asset_tag, asset_type, purchase_date, value_amount) VALUES ('BOT-007', 'Bottle', '2023-09-25', 15);
INSERT INTO company_assets (asset_tag, asset_type, purchase_date, value_amount) VALUES ('BOT-008', 'Bottle', '2023-09-25', 15);
INSERT INTO company_assets (asset_tag, asset_type, purchase_date, value_amount) VALUES ('BOT-009', 'Bottle', '2023-09-25', 15);
INSERT INTO company_assets (asset_tag, asset_type, purchase_date, value_amount) VALUES ('BOT-010', 'Bottle', '2023-09-25', 15);
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 50000;
ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 3;
ALTER TABLE work_logs ALTER COLUMN hours_worked SET DEFAULT 1.0;
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;