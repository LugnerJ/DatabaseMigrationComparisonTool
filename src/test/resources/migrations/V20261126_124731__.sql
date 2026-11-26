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
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    manager_id INTEGER REFERENCES employees(employee_id),
    location VARCHAR(100),
    budget NUMERIC(15, 2)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(20)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE
);

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO employees (first_name, last_name, email, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 75000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 85000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Alice', 'Johnson', 'alice.j@corp.com', 92000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Bob', 'Brown', 'bob.brown@corp.com', 68000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Charlie', 'Davis', 'charlie.d@corp.com', 72000.00);

INSERT INTO departments (dept_name, manager_id, location, budget) VALUES ('Engineering', 3, 'Building A', 500000.00);
INSERT INTO departments (dept_name, manager_id, location, budget) VALUES ('Marketing', 2, 'Building B', 300000.00);
INSERT INTO departments (dept_name, manager_id, location, budget) VALUES ('Human Resources', 1, 'Building C', 150000.00);

INSERT INTO projects (project_name, start_date, dept_id, status) VALUES ('Cloud Migration', '2023-01-01', 1, 'Active');
INSERT INTO projects (project_name, start_date, dept_id, status) VALUES ('Q1 Campaign', '2023-02-01', 2, 'Planned');
INSERT INTO projects (project_name, start_date, dept_id, status) VALUES ('Employee Portal', '2023-03-01', 3, 'Active');

INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (1, 'Architectural Review', 1, '2023-06-01');
INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (1, 'Database Schema Update', 2, '2023-06-15');
INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (2, 'Social Media Setup', 1, '2023-07-01');
INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (3, 'UI Wireframing', 2, '2023-08-01');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 3;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE project_members ADD COLUMN project_role_level INTEGER DEFAULT 1;
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE departments ADD COLUMN head_count_limit INTEGER;
ALTER TABLE project_tasks ADD COLUMN assigned_to INTEGER REFERENCES employees(employee_id);

INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Dave', 'Wilson', 'dave.w@corp.com', 65000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Eve', 'Miller', 'eve.m@corp.com', 78000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Frank', 'Moore', 'frank.m@corp.com', 71000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Grace', 'Taylor', 'grace.t@corp.com', 82000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Heidi', 'Anderson', 'heidi.a@corp.com', 95000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Ivan', 'Thomas', 'ivan.t@corp.com', 58000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Judy', 'Jackson', 'judy.j@corp.com', 62000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Kevin', 'White', 'kevin.w@corp.com', 74000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Laura', 'Harris', 'laura.h@corp.com', 77000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Mike', 'Martin', 'mike.m@corp.com', 69000.00);