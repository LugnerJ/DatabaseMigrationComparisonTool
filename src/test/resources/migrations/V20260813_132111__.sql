DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS staff_member;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    title VARCHAR(200) NOT NULL,
    priority INTEGER,
    deadline TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    content TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    assigned_on DATE DEFAULT CURRENT_DATE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER staff_member WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT ON task_comments TO project_manager;
GRANT SELECT, INSERT ON project_assignments TO project_manager;

GRANT SELECT ON departments TO staff_member;
GRANT SELECT ON employees TO staff_member;
GRANT SELECT ON projects TO staff_member;
GRANT SELECT, UPDATE ON tasks TO staff_member;
GRANT SELECT, INSERT ON task_comments TO staff_member;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Design', 'Building B', 250000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (3, 'Human Resources', 'Building C', 150000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (4, 'Marketing', 'Building D', 300000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (5, 'Operations', 'Building E', 400000.00, CURRENT_TIMESTAMP);

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@example.com', 1, '2020-01-10', 95000, TRUE);
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob@example.com', 1, '2021-03-15', 85000, TRUE);
INSERT INTO employees VALUES (103, 'Charlie', 'Brown', 'charlie@example.com', 2, '2019-11-20', 75000, TRUE);
INSERT INTO employees VALUES (104, 'Diana', 'Prince', 'diana@example.com', 4, '2022-05-01', 90000, TRUE);
INSERT INTO employees VALUES (105, 'Edward', 'Norton', 'edward@example.com', 5, '2018-08-12', 80000, TRUE);

INSERT INTO projects VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 101, 'active');
INSERT INTO projects VALUES (2, 'Rebranding', '2023-02-01', '2023-06-01', 104, 'active');
INSERT INTO projects VALUES (3, 'Security Audit', '2023-03-01', '2023-09-01', 101, 'planned');

INSERT INTO tasks VALUES (1, 1, 102, 'Setup AWS environment', 1, '2023-02-01 17:00:00+00', FALSE);
INSERT INTO tasks VALUES (2, 1, 102, 'Database migration', 1, '2023-04-01 17:00:00+00', FALSE);
INSERT INTO tasks VALUES (3, 2, 103, 'Logo design', 2, '2023-03-15 17:00:00+00', TRUE);

INSERT INTO project_assignments (project_id, emp_id, role_description) VALUES (1, 102, 'Lead Engineer');
INSERT INTO project_assignments (project_id, emp_id, role_description) VALUES (2, 103, 'Graphic Designer');
INSERT INTO project_assignments (project_id, emp_id, role_description) VALUES (3, 102, 'Security Consultant');

ALTER TABLE employees ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);

CREATE TABLE company_config (
    config_key VARCHAR(50) PRIMARY KEY,
    config_value VARCHAR(255)
);

INSERT INTO company_config VALUES ('tax_rate', '0.25');
INSERT INTO company_config VALUES ('currency', 'USD');
INSERT INTO company_config VALUES ('timezone', 'UTC');

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    performed_by VARCHAR(50),
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO audit_log (action_type, performed_by) VALUES ('INIT', 'SYSTEM');

CREATE TABLE department_stats (
    dept_id INTEGER PRIMARY KEY,
    avg_salary NUMERIC(15, 2),
    total_employees INTEGER
);

INSERT INTO department_stats 
SELECT dept_id, AVG(salary), COUNT(*) 
FROM employees 
GROUP BY dept_id;

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(100),
    due_date DATE
);

INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (1, 'Phase 1', '2023-06-01');
INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (2, 'Phase 1', '2023-04-01');

CREATE TABLE office_supplies (
    item_id SERIAL PRIMARY KEY,
    item_name VARCHAR(100),
    quantity INTEGER,
    last_restock DATE
);

INSERT INTO office_supplies (item_name, quantity, last_restock) VALUES ('Paper', 500, '2023-01-01');
INSERT INTO office_supplies (item_name, quantity, last_restock) VALUES ('Pens', 100, '2023-02-01');

CREATE TABLE hardware_assets (
    asset_id SERIAL PRIMARY KEY,
    asset_name VARCHAR(100),
    assigned_to INTEGER REFERENCES employees(emp_id),
    status VARCHAR(50)
);

INSERT INTO hardware_assets (asset_name, assigned_to, status) VALUES ('Laptop Pro', 101, 'Allocated');
INSERT INTO hardware_assets (asset_name, assigned_to, status) VALUES ('Monitor', 102, 'Allocated');

CREATE TABLE software_licenses (
    license_id SERIAL PRIMARY KEY,
    software_name VARCHAR(100),
    expiry_date DATE
);

INSERT INTO software_licenses (software_name, expiry_date) VALUES ('Office 365', '2025-01-01');
INSERT INTO software_licenses (software_name, expiry_date) VALUES ('Adobe CC', '2024-06-01');