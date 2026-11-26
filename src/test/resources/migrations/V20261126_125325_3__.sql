DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2) DEFAULT 0,
    is_active BOOLEAN DEFAULT TRUE,
    internal_code INTEGER DEFAULT 0,
    notes TEXT
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) UNIQUE NOT NULL,
    manager_id INTEGER REFERENCES employees(employee_id),
    location_city VARCHAR(100),
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    priority_level INTEGER DEFAULT 1,
    status VARCHAR(50) DEFAULT 'planned',
    total_estimated_hours INTEGER
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    assigned_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    deadline DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_cost NUMERIC(10, 2),
    actual_cost NUMERIC(10, 2),
    priority INTEGER,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO employees (first_name, last_name, email, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 75000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 85000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Bob', 'Johnson', 'bob.j@corp.com', 60000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Alice', 'Brown', 'alice.b@corp.com', 95000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Charlie', 'Davis', 'charlie.d@corp.com', 55000.00);

INSERT INTO departments (department_name, location_city, budget_limit) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (department_name, location_city, budget_limit) VALUES ('Sales', 'Chicago', 300000.00);
INSERT INTO departments (department_name, location_city, budget_limit) VALUES ('HR', 'San Francisco', 200000.00);

INSERT INTO projects (project_name, department_id, priority_level, total_estimated_hours) VALUES ('Cloud Migration', 1, 1, 1200);
INSERT INTO projects (project_name, department_id, priority_level, total_estimated_hours) VALUES ('CRM Update', 2, 2, 800);
INSERT INTO projects (project_name, department_id, priority_level, total_estimated_hours) VALUES ('Employee Portal', 3, 3, 400);

INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_cost) VALUES (1, 'Database Schema Design', 1, 5000.00);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_cost) VALUES (1, 'Load Balancer Setup', 2, 3000.00);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_cost) VALUES (2, 'CRM Integration', 3, 2000.00);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_cost) VALUES (3, 'Auth Implementation', 4, 4500.00);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_cost) VALUES (3, 'UI Testing', 5, 1000.00);

INSERT INTO project_members (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (1, 2, 'Senior Developer');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (2, 3, 'Sales Liaison');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (3, 4, 'Project Lead');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (3, 5, 'QA Engineer');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN department_id INTEGER REFERENCES departments(department_id);
ALTER TABLE employees ADD COLUMN access_level INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN internal_code_prefix CHAR(3);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN audit_trail TEXT;
ALTER TABLE project_tasks ADD COLUMN priority_rank INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER REFERENCES employees(employee_id);

INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Extra', 'User1', 'ex1@corp.com', 40000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Extra', 'User2', 'ex2@corp.com', 42000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Extra', 'User3', 'ex3@corp.com', 44000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Extra', 'User4', 'ex4@corp.com', 46000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Extra', 'User5', 'ex5@corp.com', 48000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Extra', 'User6', 'ex6@corp.com', 50000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Extra', 'User7', 'ex7@corp.com', 52000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Extra', 'User8', 'ex8@corp.com', 54000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Extra', 'User9', 'ex9@corp.com', 56000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Extra', 'User10', 'ex10@corp.com', 58000.00);

UPDATE employees SET middle_name = 'Middle' WHERE employee_id <= 5;
UPDATE departments SET internal_code_prefix = 'ENG' WHERE department_id = 1;
UPDATE departments SET internal_code_prefix = 'SAL' WHERE department_id = 2;
UPDATE departments SET internal_code_prefix = 'HUM' WHERE department_id = 3;

UPDATE projects SET version_number = 2 WHERE project_id = 1;
UPDATE project_tasks SET priority_rank = 1 WHERE task_id = 1;

ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'in-progress';
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE project_tasks ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE project_members ALTER COLUMN assigned_date SET DEFAULT CURRENT_DATE;

INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_cost) VALUES (1, 'Legacy Cleanup', 1, 500.00);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_cost) VALUES (1, 'Data Backup', 2, 200.00);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_cost) VALUES (2, 'User Training', 3, 800.00);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_cost) VALUES (2, 'Documentation', 4, 100.00);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_cost) VALUES (3, 'Testing phase', 5, 400.00);

SELECT count(*) FROM employees;
SELECT count(*) FROM projects;
SELECT count(*) FROM project_tasks;
SELECT sum(salary) FROM employees;
SELECT avg(salary) FROM employees;
SELECT max(budget_limit) FROM departments;
SELECT min(total_estimated_hours) FROM projects;
SELECT count(*) FROM project_members;