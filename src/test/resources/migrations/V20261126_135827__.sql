DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS hr_admin;

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    department_code VARCHAR(10)
);

CREATE TABLE company_departments (
    department_code VARCHAR(10) PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location_city VARCHAR(100),
    office_number INTEGER,
    budget_allocation NUMERIC(15, 2)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    priority_level INTEGER,
    assigned_manager_id INTEGER REFERENCES employees(employee_id),
    status_flag VARCHAR(50)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description TEXT,
    assignment_date DATE DEFAULT CURRENT_DATE,
    hours_allocated INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    task_priority INTEGER,
    deadline DATE,
    assigned_to INTEGER REFERENCES employees(employee_id),
    completion_percentage INTEGER,
    notes TEXT
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER hr_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;

GRANT SELECT, INSERT, UPDATE ON employees TO hr_admin;
GRANT SELECT, INSERT, UPDATE ON company_departments TO hr_admin;

INSERT INTO company_departments (department_code, department_name, location_city, office_number, budget_allocation) VALUES ('ENG', 'Engineering', 'New York', 101, 500000.00);
INSERT INTO company_departments (department_code, department_name, location_city, office_number, budget_allocation) VALUES ('HR', 'Human Resources', 'London', 102, 150000.00);
INSERT INTO company_departments (department_code, department_name, location_city, office_number, budget_allocation) VALUES ('MKT', 'Marketing', 'Berlin', 103, 300000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, salary, is_active, department_code) VALUES ('Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000.00, TRUE, 'ENG');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, is_active, department_code) VALUES ('Bob', 'Johnson', 'bob@company.com', '2019-05-20', 70000.00, TRUE, 'HR');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, is_active, department_code) VALUES ('Charlie', 'Davis', 'charlie@company.com', '2021-03-10', 95000.00, TRUE, 'ENG');

INSERT INTO projects (project_name, start_date, end_date, priority_level, assigned_manager_id, status_flag) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 1, 1, 'IN_PROGRESS');
INSERT INTO projects (project_name, start_date, end_date, priority_level, assigned_manager_id, status_flag) VALUES ('New Website', '2023-06-01', '2024-06-01', 2, 3, 'PLANNED');

INSERT INTO project_members (project_id, employee_id, role_description, assignment_date, hours_allocated) VALUES (1, 1, 'Technical Lead', '2023-01-01', 40);
INSERT INTO project_members (project_id, employee_id, role_description, assignment_date, hours_allocated) VALUES (1, 3, 'Developer', '2023-01-05', 30);

INSERT INTO project_tasks (project_id, task_name, task_priority, deadline, assigned_to, completion_percentage, notes) VALUES (1, 'Refactor Database', 1, '2023-05-01', 1, 80, 'High urgency');
INSERT INTO project_tasks (project_id, task_name, task_priority, deadline, assigned_to, completion_percentage, notes) VALUES (1, 'Setup Server', 2, '2023-06-01', 3, 50, 'Requires access');
INSERT INTO project_tasks (project_id, task_name, task_priority, deadline, assigned_to, completion_percentage, notes) VALUES (2, 'Design Homepage', 1, '2023-07-01', 3, 10, 'Initial design phase');

ALTER TABLE employees ADD COLUMN department_id INTEGER;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_members ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE company_departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE project_members ADD COLUMN security_level INTEGER;
ALTER TABLE projects ADD COLUMN external_partner VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN severity_score INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN archive_status BOOLEAN DEFAULT FALSE;
ALTER TABLE company_departments ADD COLUMN region VARCHAR(50);
ALTER TABLE project_members ADD COLUMN clearance_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE company_departments ADD COLUMN sector VARCHAR(50);
ALTER TABLE project_members ADD COLUMN mentor_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE employees ADD COLUMN address_line1 TEXT;
ALTER TABLE projects ADD COLUMN project_lead_salary_grade INTEGER;