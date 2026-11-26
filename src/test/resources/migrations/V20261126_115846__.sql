DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS developer_user;

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    base_salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    department_code VARCHAR(10)
);

CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100),
    location_city VARCHAR(100),
    manager_id INTEGER
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_title VARCHAR(100)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP
);

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON company_departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_user;

GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_user;

INSERT INTO company_departments (department_name, location_city) VALUES ('Engineering', 'Berlin');
INSERT INTO company_departments (department_name, location_city) VALUES ('Product', 'Munich');
INSERT INTO company_departments (department_name, location_city) VALUES ('Sales', 'Hamburg');
INSERT INTO company_departments (department_name, location_city) VALUES ('HR', 'Frankfurt');
INSERT INTO company_departments (department_name, location_city) VALUES ('Marketing', 'Cologne');

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, base_salary, department_code) 
VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-10', 85000, 'ENG');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, base_salary, department_code) 
VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-03-15', 72000, 'PROD');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, base_salary, department_code) 
VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', '2019-11-20', 68000, 'SALES');

INSERT INTO projects (project_name, budget, start_date, status) VALUES ('Migration A', 50000, '2023-01-01', 'ACTIVE');
INSERT INTO projects (project_name, budget, start_date, status) VALUES ('Cloud Infra', 120000, '2023-02-01', 'ACTIVE');
INSERT INTO projects (project_name, budget, start_date, status) VALUES ('UI Refresh', 30000, '2023-03-01', 'PENDING');

INSERT INTO project_tasks (project_id, task_description, priority, assigned_to, due_date) 
VALUES (1, 'Setup Database', 1, 101, '2023-06-01 12:00:00');
INSERT INTO project_tasks (project_id, task_description, priority, assigned_to, due_date) 
VALUES (1, 'Create Schema', 1, 101, '2023-06-05 12:00:00');
INSERT INTO project_tasks (project_id, task_description, priority, assigned_to, due_date) 
VALUES (2, 'Deploy Cluster', 2, 102, '2023-07-01 12:00:00');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER;
ALTER TABLE company_departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE project_members ADD COLUMN joined_at TIMESTAMP;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN budget_center_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN labels VARCHAR(255);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE project_members ADD COLUMN is_primary BOOLEAN;
ALTER TABLE company_departments ADD COLUMN is_remote BOOLEAN;
ALTER TABLE employees ADD COLUMN address_street VARCHAR(255);
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN status_code VARCHAR(10);
ALTER TABLE company_departments ADD COLUMN internal_mail_alias VARCHAR(100);
ALTER TABLE employees ADD COLUMN gender VARCHAR(20);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_members ADD COLUMN vacation_status BOOLEAN;
ALTER TABLE company_departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN archived BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE company_departments ADD COLUMN opening_hours VARCHAR(100);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE project_members ADD COLUMN access_level INTEGER;