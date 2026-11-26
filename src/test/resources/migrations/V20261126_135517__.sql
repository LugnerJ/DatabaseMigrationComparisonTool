DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS configuration_settings;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id),
    priority INTEGER DEFAULT 1,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    assigned_to INTEGER REFERENCES employees(employee_id),
    complexity_score INTEGER,
    estimated_hours NUMERIC(10, 2)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    performed_by VARCHAR(100),
    performed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE TABLE configuration_settings (
    config_key VARCHAR(100) PRIMARY KEY,
    config_value TEXT,
    updated_by VARCHAR(100),
    last_modified TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_manager_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Building C', 150000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Building D', 300000.00);
INSERT INTO departments (name, location, budget) VALUES ('Research', 'Building E', 750000.00);

INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Alice', 'Smith', 'alice.smith@example.com', 85000, 1);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Bob', 'Johnson', 'bob.johnson@example.com', 95000, 1);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Charlie', 'Davis', 'charlie.davis@example.com', 70000, 2);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Diana', 'Evans', 'diana.evans@example.com', 65000, 3);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Edward', 'Miller', 'edward.miller@example.com', 80000, 4);

INSERT INTO projects (title, description, manager_id, status) VALUES ('Cloud Migration', 'Moving infra to cloud', 1, 'In Progress');
INSERT INTO projects (title, description, manager_id, status) VALUES ('Brand Refresh', 'Update marketing assets', 3, 'Planned');
INSERT INTO projects (title, description, manager_id, status) VALUES ('Talent Acquisition', 'Hiring project', 4, 'Active');

INSERT INTO project_tasks (project_id, title, complexity_score, estimated_hours) VALUES (1, 'Setup VPC', 5, 20.0);
INSERT INTO project_tasks (project_id, title, complexity_score, estimated_hours) VALUES (1, 'Database Schema Migration', 8, 40.0);
INSERT INTO project_tasks (project_id, title, complexity_score, estimated_hours) VALUES (1, 'Final Deployment', 10, 15.0);
INSERT INTO project_tasks (project_id, title, complexity_score, estimated_hours) VALUES (2, 'Logo Design', 7, 30.0);
INSERT INTO project_tasks (project_id, title, complexity_score, estimated_hours) VALUES (3, 'Job Board Posting', 3, 5.0);

INSERT INTO audit_logs (table_name, action_type, performed_by, details) VALUES ('projects', 'INSERT', 'admin', 'Created Cloud Migration project');
INSERT INTO audit_logs (table_name, action_type, performed_by, details) VALUES ('employees', 'UPDATE', 'admin', 'Updated Alice salary');

INSERT INTO configuration_settings (config_key, config_value, updated_by) VALUES ('app.version', '1.0.4', 'admin');
INSERT INTO configuration_settings (config_key, config_value, updated_by) VALUES ('app.mode', 'production', 'admin');
INSERT INTO configuration_settings (config_key, config_value, updated_by) VALUES ('db.timeout', '300', 'admin');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN budget_allocated NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);

UPDATE employees SET middle_name = 'Ann' WHERE first_name = 'Alice';
UPDATE employees SET phone_number = '555-0101' WHERE first_name = 'Alice';
UPDATE departments SET internal_code = 'ENG-01' WHERE name = 'Engineering';
UPDATE departments SET internal_code = 'MKT-01' WHERE name = 'Marketing';
UPDATE projects SET budget_allocated = 100000.00 WHERE title = 'Cloud Migration';
UPDATE projects SET budget_allocated = 50000.00 WHERE title = 'Brand Refresh';
UPDATE project_tasks SET priority_level = 'HIGH' WHERE complexity_score > 7;
UPDATE project_tasks SET priority_level = 'LOW' WHERE complexity_score <= 7;