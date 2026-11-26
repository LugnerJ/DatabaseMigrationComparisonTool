DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS guest_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    priority_level INTEGER
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_assigned VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    status VARCHAR(50),
    complexity_score INTEGER,
    notes TEXT
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE guest_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, INSERT ON project_tasks TO developer_role;

GRANT SELECT ON projects TO guest_user;
GRANT SELECT ON project_tasks TO guest_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Building B', 150000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building C', 250000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, job_title) 
VALUES ('Alice', 'Smith', 'alice.smith@example.com', '2020-01-15', 1, 95000, 'Senior Developer');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, job_title) 
VALUES ('Bob', 'Johnson', 'bob.johnson@example.com', '2021-03-22', 1, 85000, 'Developer');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, job_title) 
VALUES ('Charlie', 'Davis', 'charlie.davis@example.com', '2019-06-10', 2, 70000, 'HR Specialist');

INSERT INTO projects (project_name, description, start_date, end_date, department_id, priority_level) 
VALUES ('Database Migration', 'Migrating legacy data', '2023-01-01', '2023-12-31', 1, 1);
INSERT INTO projects (project_name, description, start_date, end_date, department_id, priority_level) 
VALUES ('Employee Portal', 'New internal HR tool', '2023-05-01', '2023-11-30', 2, 2);

INSERT INTO project_members (project_id, employee_id, role_assigned) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role_assigned) VALUES (1, 2, 'Contributor');
INSERT INTO project_members (project_id, employee_id, role_assigned) VALUES (2, 3, 'Project Manager');

INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, status, complexity_score, notes) 
VALUES (1, 'Setup Schema', 1, '2023-02-01', 'Completed', 5, 'Base schema creation');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, status, complexity_score, notes) 
VALUES (1, 'Index Optimization', 2, '2023-03-01', 'In Progress', 8, 'Performance tuning');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, status, complexity_score, notes) 
VALUES (2, 'Design UI', 3, '2023-06-01', 'Pending', 3, 'Mockups needed');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);

UPDATE employees SET middle_name = 'Jane' WHERE first_name = 'Alice';
UPDATE projects SET category = 'IT' WHERE project_name = 'Database Migration';
UPDATE projects SET category = 'HR' WHERE project_name = 'Employee Portal';
UPDATE project_tasks SET priority_label = 'High' WHERE complexity_score > 7;
UPDATE project_tasks SET priority_label = 'Low' WHERE complexity_score < 4;

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    table_name VARCHAR(50),
    executed_by VARCHAR(50),
    executed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO audit_log (action_type, table_name, executed_by) VALUES ('INIT', 'ALL', 'SYSTEM');

CREATE TABLE project_budgets (
    budget_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    allocated_amount NUMERIC(12, 2),
    spent_amount NUMERIC(12, 2),
    fiscal_year INTEGER
);

INSERT INTO project_budgets (project_id, allocated_amount, spent_amount, fiscal_year) 
VALUES (1, 100000, 45000, 2023);

ALTER TABLE projects ADD COLUMN project_manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER REFERENCES departments(department_id);

CREATE TABLE system_settings (
    setting_key VARCHAR(100) PRIMARY KEY,
    setting_value VARCHAR(255),
    updated_by VARCHAR(100)
);

INSERT INTO system_settings (setting_key, setting_value, updated_by) VALUES ('maintenance_mode', 'false', 'admin');
INSERT INTO system_settings (setting_key, setting_value, updated_by) VALUES ('max_connections', '100', 'admin');
INSERT INTO system_settings (setting_key, setting_value, updated_by) VALUES ('default_timezone', 'UTC', 'admin');