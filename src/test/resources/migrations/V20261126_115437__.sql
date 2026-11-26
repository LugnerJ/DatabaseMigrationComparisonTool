DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_salaries;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS admin_user;
DROP USER IF EXISTS reader_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    status VARCHAR(20) DEFAULT 'active'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    progress_percentage INTEGER DEFAULT 0
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    action_type VARCHAR(10),
    executed_by VARCHAR(50),
    executed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_salaries (
    salary_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    base_salary NUMERIC(12, 2),
    bonus NUMERIC(12, 2),
    effective_date DATE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(100),
    hours_allocated INTEGER
);

CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reader_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON TABLE departments TO admin_user;
GRANT ALL PRIVILEGES ON TABLE employees TO admin_user;
GRANT ALL PRIVILEGES ON TABLE projects TO admin_user;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO admin_user;
GRANT ALL PRIVILEGES ON TABLE audit_logs TO admin_user;
GRANT ALL PRIVILEGES ON TABLE employee_salaries TO admin_user;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO admin_user;

GRANT SELECT ON TABLE departments TO reader_user;
GRANT SELECT ON TABLE employees TO reader_user;
GRANT SELECT ON TABLE projects TO reader_user;
GRANT SELECT ON TABLE project_tasks TO reader_user;
GRANT SELECT ON TABLE project_assignments TO reader_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('HR', 100000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 300000.00, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Research', 400000.00, 'Building E');

INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('John', 'Doe', 'john@example.com', 1, '2020-01-15');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Jane', 'Smith', 'jane@example.com', 1, '2021-03-22');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Alice', 'Brown', 'alice@example.com', 2, '2019-11-05');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Bob', 'Wilson', 'bob@example.com', 3, '2022-07-10');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Charlie', 'Davis', 'charlie@example.com', 4, '2023-02-01');

INSERT INTO projects (name, start_date, end_date, priority, manager_id) VALUES ('Alpha', '2024-01-01', '2024-12-31', 1, 1);
INSERT INTO projects (name, start_date, end_date, priority, manager_id) VALUES ('Beta', '2024-02-01', '2024-06-30', 2, 2);
INSERT INTO projects (name, start_date, end_date, priority, manager_id) VALUES ('Gamma', '2024-03-01', '2024-09-30', 3, 3);
INSERT INTO projects (name, start_date, end_date, priority, manager_id) VALUES ('Delta', '2024-04-01', '2024-10-31', 1, 4);
INSERT INTO projects (name, start_date, end_date, priority, manager_id) VALUES ('Epsilon', '2024-05-01', '2025-01-31', 2, 5);

INSERT INTO project_tasks (project_id, title, description, assigned_to, progress_percentage) VALUES (1, 'Design', 'Initial layout', 1, 50);
INSERT INTO project_tasks (project_id, title, description, assigned_to, progress_percentage) VALUES (1, 'Coding', 'Database schema', 2, 20);
INSERT INTO project_tasks (project_id, title, description, assigned_to, progress_percentage) VALUES (2, 'Research', 'Market analysis', 3, 80);
INSERT INTO project_tasks (project_id, title, description, assigned_to, progress_percentage) VALUES (3, 'Strategy', 'Client outreach', 4, 10);
INSERT INTO project_tasks (project_id, title, description, assigned_to, progress_percentage) VALUES (4, 'Deployment', 'Server setup', 5, 0);

INSERT INTO employee_salaries (employee_id, base_salary, bonus, effective_date) VALUES (1, 90000.00, 5000.00, '2024-01-01');
INSERT INTO employee_salaries (employee_id, base_salary, bonus, effective_date) VALUES (2, 85000.00, 4000.00, '2024-01-01');
INSERT INTO employee_salaries (employee_id, base_salary, bonus, effective_date) VALUES (3, 70000.00, 2000.00, '2024-01-01');
INSERT INTO employee_salaries (employee_id, base_salary, bonus, effective_date) VALUES (4, 75000.00, 3000.00, '2024-01-01');
INSERT INTO employee_salaries (employee_id, base_salary, bonus, effective_date) VALUES (5, 65000.00, 1000.00, '2024-01-01');

INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (1, 1, 'Lead', 40);
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (1, 2, 'Developer', 35);
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (2, 3, 'Coordinator', 20);
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (3, 4, 'Analyst', 25);
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (4, 5, 'Sales Lead', 30);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN active_flag BOOLEAN DEFAULT TRUE;

ALTER TABLE projects ADD COLUMN status VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN objective TEXT;

ALTER TABLE departments ADD COLUMN division_head VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN region_office VARCHAR(50);

ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN effort_estimate INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN quality_score INTEGER;

ALTER TABLE audit_logs ADD COLUMN metadata_details TEXT;
ALTER TABLE audit_logs ADD COLUMN host_ip VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN affected_row_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);