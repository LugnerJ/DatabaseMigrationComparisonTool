DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS companies;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS auditor_user;
CREATE TABLE companies (
    company_id INT PRIMARY KEY,
    name TEXT NOT NULL,
    founded_year INT,
    hq_city TEXT,
    tax_id TEXT UNIQUE
);
CREATE TABLE company_departments (
    department_id INT PRIMARY KEY,
    company_id INT REFERENCES companies(company_id),
    name TEXT NOT NULL,
    floor_number INT,
    head_of_department_id INT
);
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(15, 2),
    department_id INT REFERENCES company_departments(department_id)
);
CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    name TEXT NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INT REFERENCES employees(employee_id)
);
CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role TEXT
);
CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title TEXT NOT NULL,
    description TEXT,
    status TEXT,
    assigned_to_id INT REFERENCES employees(employee_id),
    due_date DATE
);
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON companies TO manager_user;
GRANT SELECT, INSERT, UPDATE ON company_departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT ON companies TO auditor_user;
GRANT SELECT ON company_departments TO auditor_user;
GRANT SELECT ON employees TO auditor_user;
GRANT SELECT ON projects TO auditor_user;
GRANT SELECT ON project_members TO auditor_user;
GRANT SELECT ON project_tasks TO auditor_user;
ALTER TABLE companies ADD COLUMN region TEXT;
ALTER TABLE companies ADD COLUMN sector TEXT;
ALTER TABLE companies ADD COLUMN total_employees INT;
ALTER TABLE companies ADD COLUMN website_url TEXT;
ALTER TABLE companies ADD COLUMN contact_email TEXT;
ALTER TABLE companies ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE companies ADD COLUMN country_code TEXT;
ALTER TABLE company_departments ADD COLUMN office_building TEXT;
ALTER TABLE company_departments ADD COLUMN room_count INT;
ALTER TABLE company_departments ADD COLUMN shift_pattern TEXT;
ALTER TABLE company_departments ADD COLUMN budget_allocation NUMERIC(15, 2);
ALTER TABLE company_departments ADD COLUMN performance_rating INT;
ALTER TABLE company_departments ADD COLUMN is_remote_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN phone_number TEXT;
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN job_title TEXT;
ALTER TABLE employees ADD COLUMN grade_level INT;
ALTER TABLE employees ADD COLUMN passport_number TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact TEXT;
ALTER TABLE projects ADD COLUMN priority_level INT;
ALTER TABLE projects ADD COLUMN project_type TEXT;
ALTER TABLE projects ADD COLUMN client_name TEXT;
ALTER TABLE projects ADD COLUMN complexity_score INT;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN risk_assessment_score INT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE project_tasks ADD COLUMN actual_hours INT;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INT;
ALTER TABLE project_tasks ADD COLUMN blocker_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN approval_date DATE;
INSERT INTO companies (company_id, name, founded_year, hq_city, tax_id) VALUES (1, 'Tech Solutions', 2010, 'San Francisco', 'TAX12345');
INSERT INTO company_departments (department_id, company_id, name, floor_number) VALUES (1, 1, 'Engineering', 2);
INSERT INTO employees (employee_id, first_name, last_name, email, salary, department_id) VALUES (1, 'John', 'Doe', 'john.doe@tech.com', 85000, 1);
INSERT INTO projects (project_id, name, budget, manager_id) VALUES (1, 'Cloud Migration', 500000, 1);
INSERT INTO project_members (member_id, project_id, employee_id, role) VALUES (1, 1, 1, 'Lead');
INSERT INTO project_tasks (task_id, project_id, title, status, assigned_to_id) VALUES (1, 1, 'Setup environment', 'In Progress', 1)