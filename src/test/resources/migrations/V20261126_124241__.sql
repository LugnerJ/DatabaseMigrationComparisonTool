DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10) NOT NULL,
    budget_limit NUMERIC(15, 2) DEFAULT 0.00
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    salary INTEGER NOT NULL,
    hire_date DATE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    status_code VARCHAR(20) DEFAULT 'PLANNING'
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_assigned VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    description TEXT,
    priority_level INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP
);

INSERT INTO departments (dept_name, location_code, budget_limit) VALUES ('Engineering', 'NYC-01', 500000.00);
INSERT INTO departments (dept_name, location_code, budget_limit) VALUES ('Marketing', 'LAX-02', 250000.00);
INSERT INTO departments (dept_name, location_code, budget_limit) VALUES ('Human Resources', 'CHI-03', 100000.00);
INSERT INTO departments (dept_name, location_code, budget_limit) VALUES ('Finance', 'NYC-02', 300000.00);
INSERT INTO departments (dept_name, location_code, budget_limit) VALUES ('Operations', 'SF-01', 450000.00);

INSERT INTO employees (first_name, last_name, email, salary, hire_date, dept_id) VALUES ('Alice', 'Smith', 'alice.smith@corp.com', 95000, '2020-01-15', 1);
INSERT INTO employees (first_name, last_name, email, salary, hire_date, dept_id) VALUES ('Bob', 'Jones', 'bob.jones@corp.com', 85000, '2021-03-22', 1);
INSERT INTO employees (first_name, last_name, email, salary, hire_date, dept_id) VALUES ('Charlie', 'Brown', 'charlie.brown@corp.com', 75000, '2022-06-10', 2);
INSERT INTO employees (first_name, last_name, email, salary, hire_date, dept_id) VALUES ('Diana', 'Prince', 'diana.p@corp.com', 110000, '2019-11-05', 4);
INSERT INTO employees (first_name, last_name, email, salary, hire_date, dept_id) VALUES ('Edward', 'Norton', 'ed.norton@corp.com', 65000, '2023-01-20', 5);

INSERT INTO projects (project_name, start_date, manager_id, status_code) VALUES ('Cloud Migration', '2024-01-01', 1, 'ACTIVE');
INSERT INTO projects (project_name, start_date, manager_id, status_code) VALUES ('Brand Refresh', '2024-02-01', 3, 'PLANNING');
INSERT INTO projects (project_name, start_date, manager_id, status_code) VALUES ('Q1 Audit', '2024-03-01', 4, 'ACTIVE');

INSERT INTO project_tasks (project_id, task_title, description, priority_level, assigned_to) VALUES (1, 'Setup VPC', 'Configure network infrastructure', 1, 2);
INSERT INTO project_tasks (project_id, task_title, description, priority_level, assigned_to) VALUES (1, 'Migrate DB', 'Move production data to cloud', 2, 1);
INSERT INTO project_tasks (project_id, task_title, description, priority_level, assigned_to) VALUES (2, 'Design Logo', 'Create new company logo assets', 3, 3);

CREATE ROLE manager_role;
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_role;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT, INSERT ON project_tasks TO developer_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;

UPDATE employees SET middle_name = 'Ann' WHERE first_name = 'Alice';
UPDATE employees SET middle_name = 'Lee' WHERE first_name = 'Bob';
UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 2;
UPDATE projects SET internal_code = 'PROJ-001' WHERE project_id = 1;
UPDATE projects SET internal_code = 'PROJ-002' WHERE project_id = 2;

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    action_type VARCHAR(10),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    user_identity VARCHAR(100)
);

INSERT INTO audit_log (table_name, action_type, user_identity) VALUES ('departments', 'INSERT', 'admin');
INSERT INTO audit_log (table_name, action_type, user_identity) VALUES ('employees', 'INSERT', 'admin');
INSERT INTO audit_log (table_name, action_type, user_identity) VALUES ('projects', 'INSERT', 'admin');
INSERT INTO audit_log (table_name, action_type, user_identity) VALUES ('project_tasks', 'INSERT', 'admin');
INSERT INTO audit_log (table_name, action_type, user_identity) VALUES ('project_members', 'INSERT', 'admin');

CREATE TABLE office_locations (
    location_id SERIAL PRIMARY KEY,
    city VARCHAR(100),
    country VARCHAR(100),
    floor_count INTEGER
);

INSERT INTO office_locations (city, country, floor_count) VALUES ('New York', 'USA', 12);
INSERT INTO office_locations (city, country, floor_count) VALUES ('Los Angeles', 'USA', 8);
INSERT INTO office_locations (city, country, floor_count) VALUES ('Chicago', 'USA', 15);
INSERT INTO office_locations (city, country, floor_count) VALUES ('San Francisco', 'USA', 10);
INSERT INTO office_locations (city, country, floor_count) VALUES ('London', 'UK', 20);

CREATE TABLE system_config (
    config_key VARCHAR(50) PRIMARY KEY,
    config_value VARCHAR(255)
);

INSERT INTO system_config (config_key, config_value) VALUES ('env', 'production');
INSERT INTO system_config (config_key, config_value) VALUES ('version', '1.0.0');
INSERT INTO system_config (config_key, config_value) VALUES ('debug', 'false');
INSERT INTO system_config (config_key, config_value) VALUES ('timeout', '30');
INSERT INTO system_config (config_key, config_value) VALUES ('retry_limit', '3');