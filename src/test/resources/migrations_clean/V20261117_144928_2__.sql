DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget_code INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    department_id INT REFERENCES departments(department_id),
    hire_date DATE,
    salary INT,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INT,
    manager_id INT REFERENCES employees(employee_id)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role_description TEXT,
    hours_allocated INT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(200),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_complexity INT
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_user;

INSERT INTO departments (department_name, office_location, budget_code) VALUES ('Engineering', 'Floor 1', 101);
INSERT INTO departments (department_name, office_location, budget_code) VALUES ('Marketing', 'Floor 2', 102);
INSERT INTO departments (department_name, office_location, budget_code) VALUES ('Human Resources', 'Floor 3', 103);
INSERT INTO departments (department_name, office_location, budget_code) VALUES ('Sales', 'Floor 4', 104);
INSERT INTO departments (department_name, office_location, budget_code) VALUES ('Support', 'Floor 5', 105);

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2020-01-10', 80000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Bob', 'Johnson', 'bob@company.com', 1, '2021-05-15', 75000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, '2019-03-20', 60000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Diana', 'Prince', 'diana@company.com', 3, '2022-07-01', 70000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Evan', 'Wright', 'evan@company.com', 4, '2023-01-10', 65000);

INSERT INTO projects (project_name, start_date, end_date, priority_level, manager_id) VALUES ('Alpha', '2023-01-01', '2023-12-31', 1, 1);
INSERT INTO projects (project_name, start_date, end_date, priority_level, manager_id) VALUES ('Beta', '2023-02-01', '2023-11-30', 2, 2);
INSERT INTO projects (project_name, start_date, end_date, priority_level, manager_id) VALUES ('Gamma', '2023-03-01', '2023-10-31', 3, 1);

INSERT INTO project_tasks (project_id, task_name, due_date, is_completed, estimated_complexity) VALUES (1, 'Database Design', '2023-04-01', TRUE, 5);
INSERT INTO project_tasks (project_id, task_name, due_date, is_completed, estimated_complexity) VALUES (1, 'API Integration', '2023-05-01', FALSE, 8);
INSERT INTO project_tasks (project_id, task_name, due_date, is_completed, estimated_complexity) VALUES (2, 'Frontend Mockups', '2023-06-01', FALSE, 3);
INSERT INTO project_tasks (project_id, task_name, due_date, is_completed, estimated_complexity) VALUES (3, 'Security Audit', '2023-07-01', FALSE, 9);
INSERT INTO project_tasks (project_id, task_name, due_date, is_completed, estimated_complexity) VALUES (2, 'Auth System', '2023-08-01', FALSE, 7);

INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (1, 1, 'Lead Architect', 100);
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (1, 2, 'Backend Dev', 150);
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (2, 3, 'Designer', 120);
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (3, 2, 'Security Consultant', 50);
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (2, 1, 'Technical Lead', 80);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN status VARCHAR(20) DEFAULT 'planned';
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(10) DEFAULT 'medium';
ALTER TABLE projects ADD COLUMN budget INT;
ALTER TABLE project_assignments ADD COLUMN assigned_date DATE DEFAULT CURRENT_DATE;
ALTER TABLE departments ADD COLUMN region_id INT;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependency_id INT;
ALTER TABLE project_assignments ADD COLUMN skill_level INT;
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_score INT;
ALTER TABLE project_tasks ADD COLUMN progress_percentage INT;
ALTER TABLE project_assignments ADD COLUMN project_manager_approval BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(100);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE project_assignments ADD COLUMN efficiency_score INT;
ALTER TABLE departments ADD COLUMN head_of_department_id INT;
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(10);
ALTER TABLE departments ADD COLUMN site_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(50);