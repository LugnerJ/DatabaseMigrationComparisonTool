DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS company_offices;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS app_user;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE company_offices (
    office_id INT PRIMARY KEY,
    office_name VARCHAR(100),
    city VARCHAR(100),
    country VARCHAR(100),
    square_footage INT,
    capacity INT
);

CREATE TABLE company_departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100),
    office_id INT REFERENCES company_offices(office_id),
    head_of_department_id INT REFERENCES employees(employee_id),
    budget NUMERIC(20, 2),
    established_date DATE
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    priority INT,
    description TEXT,
    department_id INT REFERENCES company_departments(department_id),
    status VARCHAR(50)
);

CREATE TABLE project_members (
    assignment_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role VARCHAR(100),
    joined_date DATE,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assignee_id INT REFERENCES employees(employee_id),
    task_name VARCHAR(255),
    due_date DATE,
    estimated_hours INT,
    actual_hours INT,
    completion_percentage INT,
    priority_level INT
);

INSERT INTO company_offices VALUES (1, 'Headquarters', 'New York', 'USA', 50000, 200);
INSERT INTO employees VALUES (1, 'Alice', 'Smith', 'alice.smith@example.com', '2020-01-01', 85000.00, TRUE, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO company_departments VALUES (1, 'Engineering', 1, 1, 1000000.00, '2015-05-20');
INSERT INTO projects VALUES (1, 'Migration Project', '2023-01-01', '2024-01-01', 1, 'Database upgrade', 1, 'In Progress');
INSERT INTO project_members VALUES (1, 1, 1, 'Lead Architect', '2023-01-02', TRUE);
INSERT INTO project_tasks VALUES (1, 1, 1, 'Setup Database', '2023-02-01', 40, 35, 100, 1);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN home_address VARCHAR(500);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN gender CHAR(1);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(100);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE employees ADD COLUMN reports_to_id INT;
ALTER TABLE projects ADD COLUMN version_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN access_level INT;
ALTER TABLE projects ADD COLUMN budget_approved_by INT;
ALTER TABLE projects ADD COLUMN audit_trail_log TEXT;
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN blockers TEXT;
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN resolution_date DATE;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user;
GRANT INSERT, UPDATE, DELETE ON employees, projects, project_tasks TO app_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;

CREATE VIEW active_employees AS SELECT * FROM employees WHERE is_active = TRUE;
CREATE VIEW high_priority_tasks AS SELECT * FROM project_tasks WHERE priority_level = 1;
CREATE VIEW department_stats AS SELECT department_name, budget FROM company_departments;
CREATE VIEW project_overviews AS SELECT p.project_name, d.department_name FROM projects p JOIN company_departments d ON p.department_id = d.department_id;
CREATE VIEW employee_roster AS SELECT first_name, last_name, job_title FROM employees;
CREATE VIEW office_locations AS SELECT office_name, city, country FROM company_offices;
CREATE VIEW task_assignments AS SELECT task_name, assignee_id FROM project_tasks;
CREATE VIEW pending_projects AS SELECT project_name FROM projects WHERE status = 'Pending';
CREATE VIEW annual_budgets AS SELECT department_name, budget FROM company_departments;
CREATE VIEW leadership_list AS SELECT first_name, last_name FROM employees WHERE job_title LIKE '%Manager%';