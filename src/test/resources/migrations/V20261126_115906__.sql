DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS intern_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10)
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority_level INTEGER,
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_description VARCHAR(100)
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER intern_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_role;

GRANT SELECT ON projects TO developer_role;
GRANT SELECT ON project_tasks TO developer_role;
GRANT SELECT ON project_assignments TO developer_role;

GRANT SELECT ON projects TO intern_user;

INSERT INTO departments (dept_id, dept_name, location_code) VALUES (1, 'Engineering', 'NY-01');
INSERT INTO departments (dept_id, dept_name, location_code) VALUES (2, 'Design', 'SF-02');
INSERT INTO departments (dept_id, dept_name, location_code) VALUES (3, 'HR', 'LA-03');

INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 95000, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 85000, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 75000, 2);

INSERT INTO projects (project_id, project_name, start_date, budget, manager_id) VALUES (5001, 'Cloud Migration', '2023-01-01', 500000, 101);
INSERT INTO projects (project_id, project_name, start_date, budget, manager_id) VALUES (5002, 'UI Revamp', '2023-06-01', 250000, 103);

INSERT INTO project_tasks (task_id, project_id, task_description, priority_level, estimated_hours) VALUES (10001, 5001, 'Setup VPC', 1, 40);
INSERT INTO project_tasks (task_id, project_id, task_description, priority_level, estimated_hours) VALUES (10002, 5001, 'Database Sharding', 2, 120);
INSERT INTO project_tasks (task_id, project_id, task_description, priority_level, estimated_hours) VALUES (10003, 5002, 'Figma Prototypes', 3, 80);

INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_description) VALUES (9001, 101, 5001, 'Lead Architect');
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_description) VALUES (9002, 102, 5001, 'Backend Developer');
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_description) VALUES (9003, 103, 5002, 'Lead Designer');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN status VARCHAR(20) DEFAULT 'active';
ALTER TABLE projects ADD COLUMN status VARCHAR(20) DEFAULT 'planned';
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT false;
ALTER TABLE departments ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN floor_level INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_assignments ADD COLUMN assignment_date DATE DEFAULT CURRENT_DATE;
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN budget_code VARCHAR(15);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE projects ADD COLUMN visibility VARCHAR(20) DEFAULT 'private';
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN approved_by INTEGER;
ALTER TABLE projects ADD COLUMN priority_score INTEGER;
ALTER TABLE employees ADD COLUMN bonus_percentage NUMERIC(5,2);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT true;