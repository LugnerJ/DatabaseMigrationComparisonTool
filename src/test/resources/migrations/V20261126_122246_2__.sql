DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user;

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary INTEGER,
    hire_date DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    title VARCHAR(255),
    priority INTEGER,
    status VARCHAR(50)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_role;
GRANT manager_role TO app_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Building C', 100000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Building D', 300000.00);
INSERT INTO departments (name, location, budget) VALUES ('Support', 'Building E', 150000.00);

INSERT INTO employees (dept_id, first_name, last_name, email, salary, hire_date) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 95000, '2020-01-15');
INSERT INTO employees (dept_id, first_name, last_name, email, salary, hire_date) VALUES (1, 'Bob', 'Jones', 'bob@company.com', 85000, '2021-03-22');
INSERT INTO employees (dept_id, first_name, last_name, email, salary, hire_date) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', 75000, '2022-05-10');
INSERT INTO employees (dept_id, first_name, last_name, email, salary, hire_date) VALUES (3, 'Diana', 'Prince', 'diana@company.com', 80000, '2019-11-02');
INSERT INTO employees (dept_id, first_name, last_name, email, salary, hire_date) VALUES (4, 'Edward', 'Norton', 'ed@company.com', 70000, '2023-02-14');

INSERT INTO projects (title, description, start_date, end_date, manager_id, is_active) VALUES ('Cloud Migration', 'Migrate on-prem servers to cloud', '2024-01-01', '2024-12-31', 1, TRUE);
INSERT INTO projects (title, description, start_date, end_date, manager_id, is_active) VALUES ('Q1 Campaign', 'Launch new marketing campaign', '2024-01-01', '2024-03-31', 3, TRUE);
INSERT INTO projects (title, description, start_date, end_date, manager_id, is_active) VALUES ('Hiring Drive', 'Recruit new developers', '2024-02-01', '2024-06-01', 4, TRUE);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Setup VPC', 1, 'In Progress');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 2, 'Database migration', 2, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (2, 3, 'Create visuals', 1, 'Completed');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (3, 4, 'Draft job descriptions', 2, 'Pending');

INSERT INTO project_assignments (project_id, emp_id, role_name) VALUES (1, 1, 'Lead');
INSERT INTO project_assignments (project_id, emp_id, role_name) VALUES (1, 2, 'Support');
INSERT INTO project_assignments (project_id, emp_id, role_name) VALUES (2, 3, 'Manager');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN grade INTEGER;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN estimated_hours INTEGER;
ALTER TABLE projects ADD COLUMN actual_hours INTEGER;
ALTER TABLE projects ADD COLUMN cost_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN estimated_days INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_days INTEGER;
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE project_tasks ADD COLUMN blockers TEXT;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN start_assignment DATE;
ALTER TABLE project_assignments ADD COLUMN end_assignment DATE;
ALTER TABLE project_assignments ADD COLUMN reporting_line_id INTEGER;

UPDATE employees SET grade = 1 WHERE salary > 90000;
UPDATE employees SET grade = 2 WHERE salary BETWEEN 75000 AND 90000;
UPDATE employees SET grade = 3 WHERE salary < 75000;

UPDATE projects SET priority_level = 1 WHERE is_active = TRUE;
UPDATE projects SET priority_level = 2 WHERE is_active = FALSE;

UPDATE project_tasks SET due_date = CURRENT_DATE + INTERVAL '7 days' WHERE status = 'Pending';
UPDATE project_tasks SET due_date = CURRENT_DATE - INTERVAL '1 days' WHERE status = 'Completed';

UPDATE project_assignments SET allocation_percentage = 100 WHERE role_name = 'Lead';
UPDATE project_assignments SET allocation_percentage = 50 WHERE role_name != 'Lead';

ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE departments ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_cost_center BOOLEAN;
ALTER TABLE departments ADD COLUMN active_status BOOLEAN;
ALTER TABLE departments ADD COLUMN fiscal_year_start INTEGER;
ALTER TABLE departments ADD COLUMN fiscal_year_end INTEGER;
ALTER TABLE departments ADD COLUMN regional_office_id INTEGER;
ALTER TABLE departments ADD COLUMN category VARCHAR(50);