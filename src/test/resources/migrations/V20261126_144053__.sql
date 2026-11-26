DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS audit_service;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    status VARCHAR(20) DEFAULT 'planned',
    priority_level INTEGER
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_name VARCHAR(50),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_description TEXT,
    deadline TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    record_id INTEGER,
    action_type VARCHAR(20),
    performed_by VARCHAR(50),
    execution_time TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER audit_service WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON TABLE departments TO application_user;
GRANT SELECT, INSERT, UPDATE ON TABLE employees TO application_user;
GRANT SELECT, INSERT, UPDATE ON TABLE projects TO application_user;
GRANT SELECT, INSERT, UPDATE ON TABLE project_members TO application_user;
GRANT SELECT, INSERT, UPDATE ON TABLE project_tasks TO application_user;

GRANT SELECT ON TABLE audit_logs TO audit_service;
GRANT INSERT ON TABLE audit_logs TO application_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 200000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 100000.00, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Finance', 300000.00, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Operations', 400000.00, 'Building E');

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('John', 'Doe', 'john.doe@example.com', 1, '2020-01-15', 95000, 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 1, '2021-03-22', 88000, 'Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Alice', 'Brown', 'alice.brown@example.com', 2, '2019-11-05', 75000, 'Marketing Specialist');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Bob', 'White', 'bob.white@example.com', 3, '2022-06-10', 65000, 'HR Coordinator');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Charlie', 'Davis', 'charlie.davis@example.com', 4, '2020-08-14', 92000, 'Accountant');

INSERT INTO projects (project_name, start_date, end_date, manager_id, status, priority_level) VALUES ('System Migration', '2023-01-01', '2023-12-31', 1, 'active', 1);
INSERT INTO projects (project_name, start_date, end_date, manager_id, status, priority_level) VALUES ('Market Expansion', '2023-02-01', '2023-11-30', 3, 'active', 2);
INSERT INTO projects (project_name, start_date, end_date, manager_id, status, priority_level) VALUES ('Annual Audit', '2023-09-01', '2023-10-31', 5, 'planned', 3);

INSERT INTO project_tasks (project_id, task_description, deadline, estimated_hours) VALUES (1, 'Database Schema Design', '2023-02-15', 40);
INSERT INTO project_tasks (project_id, task_description, deadline, estimated_hours) VALUES (1, 'API Development', '2023-05-20', 120);
INSERT INTO project_tasks (project_id, task_description, deadline, estimated_hours) VALUES (2, 'Campaign Strategy', '2023-03-10', 80);
INSERT INTO project_tasks (project_id, task_description, deadline, estimated_hours) VALUES (3, 'Review Ledgers', '2023-09-15', 20);

INSERT INTO audit_logs (table_name, record_id, action_type, performed_by) VALUES ('employees', 1, 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, record_id, action_type, performed_by) VALUES ('projects', 1, 'INSERT', 'admin');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(10);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;