DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    manager_name VARCHAR(100)
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    salary INTEGER,
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(20) DEFAULT 'active'
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    total_budget INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50),
    joined_date DATE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200),
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    priority_score INTEGER,
    completion_percentage INTEGER
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE departments ADD COLUMN office_number INTEGER;
ALTER TABLE departments ADD COLUMN security_level INTEGER;
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address_line VARCHAR(200);
ALTER TABLE employees ADD COLUMN zip_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN country VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN contract_value INTEGER;
ALTER TABLE projects ADD COLUMN risk_assessment VARCHAR(500);
ALTER TABLE projects ADD COLUMN regulatory_body VARCHAR(100);
ALTER TABLE projects ADD COLUMN objective_summary TEXT;
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;

INSERT INTO departments (dept_id, dept_name, location, budget, manager_name, internal_code, region_id, office_number, security_level, is_remote) VALUES (1, 'Engineering', 'NYC', 5000000, 'Alice Smith', 'ENG-01', 10, 101, 3, FALSE);
INSERT INTO departments (dept_id, dept_name, location, budget, manager_name, internal_code, region_id, office_number, security_level, is_remote) VALUES (2, 'Marketing', 'SF', 2000000, 'Bob Jones', 'MKT-02', 20, 202, 2, TRUE);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, hire_date, dept_id, status, phone_number, address_line, zip_code, country, blood_type) VALUES (101, 'John', 'Doe', 'john.doe@corp.com', 90000, '2020-01-15', 1, 'active', '555-0101', '123 Pine St', '10001', 'USA', 'O+');
INSERT INTO employees (emp_id, first_name, last_name, email, salary, hire_date, dept_id, status, phone_number, address_line, zip_code, country, blood_type) VALUES (102, 'Jane', 'Roe', 'jane.roe@corp.com', 95000, '2019-03-22', 1, 'active', '555-0102', '456 Oak St', '94105', 'USA', 'A-');
INSERT INTO projects (project_id, project_name, start_date, end_date, priority, dept_id, total_budget, is_active, client_name, contract_value, risk_assessment, regulatory_body, objective_summary) VALUES (500, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 1, 1000000, TRUE, 'TechCorp', 1200000, 'Low risk', 'ISO', 'Move infra to cloud');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, priority_score, completion_percentage, description, estimated_hours, actual_hours, blocker_notes, dependency_task_id) VALUES (9001, 500, 'Setup VPC', 101, '2023-02-01', 10, 100, 'Configure base networking', 40, 35, 'None', NULL);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, priority_score, completion_percentage, description, estimated_hours, actual_hours, blocker_notes, dependency_task_id) VALUES (9002, 500, 'Database Migration', 102, '2023-03-01', 8, 50, 'Dump and restore data', 80, 40, 'Network latency', 9001);