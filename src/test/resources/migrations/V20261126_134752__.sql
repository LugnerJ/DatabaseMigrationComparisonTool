DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employee_assignments;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    location_city VARCHAR(100),
    budget_code INTEGER,
    active_status BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email_address VARCHAR(255) UNIQUE,
    salary_level INTEGER,
    hire_date DATE,
    department_ref INTEGER REFERENCES departments(department_id),
    is_manager BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    task_description TEXT,
    priority_rating INTEGER,
    estimated_hours NUMERIC(10, 2),
    deadline_date DATE,
    assigned_to_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE employee_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(employee_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    assignment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    completion_percentage INTEGER
);

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_assignments TO manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT, UPDATE(completion_percentage) ON employee_assignments TO developer_user;

INSERT INTO departments (department_name, location_city, budget_code) VALUES ('Engineering', 'Berlin', 1001);
INSERT INTO departments (department_name, location_city, budget_code) VALUES ('Operations', 'Munich', 1002);
INSERT INTO departments (department_name, location_city, budget_code) VALUES ('Marketing', 'Hamburg', 1003);
INSERT INTO departments (department_name, location_city, budget_code) VALUES ('Finance', 'Frankfurt', 1004);
INSERT INTO departments (department_name, location_city, budget_code) VALUES ('Human Resources', 'Cologne', 1005);

INSERT INTO employees (first_name, last_name, email_address, salary_level, hire_date, department_ref, is_manager) VALUES ('Alice', 'Smith', 'alice@company.com', 5, '2020-01-15', 1, TRUE);
INSERT INTO employees (first_name, last_name, email_address, salary_level, hire_date, department_ref, is_manager) VALUES ('Bob', 'Jones', 'bob@company.com', 3, '2021-03-22', 1, FALSE);
INSERT INTO employees (first_name, last_name, email_address, salary_level, hire_date, department_ref, is_manager) VALUES ('Charlie', 'Brown', 'charlie@company.com', 4, '2019-11-02', 2, TRUE);
INSERT INTO employees (first_name, last_name, email_address, salary_level, hire_date, department_ref, is_manager) VALUES ('Diana', 'Prince', 'diana@company.com', 2, '2022-07-19', 3, FALSE);

INSERT INTO project_tasks (task_description, priority_rating, estimated_hours, deadline_date, assigned_to_id) VALUES ('Database Migration', 1, 40.5, '2024-12-31', 2);
INSERT INTO project_tasks (task_description, priority_rating, estimated_hours, deadline_date, assigned_to_id) VALUES ('API Documentation', 2, 20.0, '2024-11-15', 2);
INSERT INTO project_tasks (task_description, priority_rating, estimated_hours, deadline_date, assigned_to_id) VALUES ('Security Audit', 1, 60.0, '2024-10-01', 1);

INSERT INTO employee_assignments (emp_id, task_id, completion_percentage) VALUES (2, 1, 50);
INSERT INTO employee_assignments (emp_id, task_id, completion_percentage) VALUES (2, 2, 0);
INSERT INTO employee_assignments (emp_id, task_id, completion_percentage) VALUES (1, 3, 25);

ALTER TABLE employees ADD COLUMN active_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN internal_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;

INSERT INTO departments (department_name, location_city, budget_code, internal_code) VALUES ('Cloud Infra', 'Remote', 9999, 'INF-001');
INSERT INTO departments (department_name, location_city, budget_code, internal_code) VALUES ('Data Science', 'Berlin', 8888, 'DAT-001');
INSERT INTO departments (department_name, location_city, budget_code, internal_code) VALUES ('QA Testing', 'Berlin', 7777, 'QAT-001');

INSERT INTO employees (first_name, last_name, email_address, salary_level, hire_date, department_ref, is_manager, internal_notes) VALUES ('Eve', 'Adams', 'eve@company.com', 4, '2023-01-01', 6, TRUE, 'Lead Cloud Architect');
INSERT INTO employees (first_name, last_name, email_address, salary_level, hire_date, department_ref, is_manager, internal_notes) VALUES ('Frank', 'Castle', 'frank@company.com', 3, '2023-02-15', 7, FALSE, 'Data Engineer');

UPDATE project_tasks SET phase_name = 'Initiation' WHERE priority_rating = 1;
UPDATE project_tasks SET phase_name = 'Planning' WHERE priority_rating = 2;
UPDATE project_tasks SET is_billable = FALSE WHERE estimated_hours < 25;

ALTER TABLE employee_assignments ADD COLUMN remarks TEXT;
ALTER TABLE employees ADD COLUMN last_login_date TIMESTAMP;
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);

INSERT INTO project_tasks (task_description, priority_rating, estimated_hours, deadline_date, assigned_to_id, phase_name) VALUES ('Weekly Sprint Sync', 3, 2.0, '2024-12-01', 5, 'Ongoing');
INSERT INTO project_tasks (task_description, priority_rating, estimated_hours, deadline_date, assigned_to_id, phase_name) VALUES ('Database Backup Verification', 1, 5.0, '2024-12-05', 5, 'Execution');

ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN seniority_years INTEGER;
ALTER TABLE project_tasks ADD COLUMN cost_center_id INTEGER;

UPDATE employees SET seniority_years = 2 WHERE salary_level > 3;
UPDATE employees SET seniority_years = 1 WHERE salary_level <= 3;

GRANT ALL PRIVILEGES ON TABLE departments TO manager_user;
GRANT ALL PRIVILEGES ON TABLE employees TO manager_user;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO manager_user;
GRANT ALL PRIVILEGES ON TABLE employee_assignments TO manager_user;