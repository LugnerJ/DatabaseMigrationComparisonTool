DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS companies;
DROP USER IF EXISTS hr_admin;
DROP USER IF EXISTS project_manager;

CREATE TABLE companies (
    company_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    industry VARCHAR(100),
    registration_date DATE DEFAULT CURRENT_DATE,
    revenue_bracket INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    company_id INTEGER REFERENCES companies(company_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary_level INTEGER
);

CREATE TABLE employee_profiles (
    profile_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    bio TEXT,
    skills TEXT[],
    years_experience INTEGER,
    preferred_language VARCHAR(50)
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100),
    manager_id INTEGER REFERENCES employees(employee_id),
    budget NUMERIC(15, 2),
    location_code VARCHAR(10)
);

CREATE TABLE department_employees (
    mapping_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    assignment_start DATE,
    role_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    allocation_percentage INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    priority_level INTEGER
);

CREATE USER hr_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON companies TO hr_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO hr_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_profiles TO hr_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO hr_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON department_employees TO hr_admin;

GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

ALTER TABLE companies ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE companies ADD COLUMN office_address TEXT;
ALTER TABLE companies ADD COLUMN sector_code INTEGER;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(200);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employee_profiles ADD COLUMN internal_rank INTEGER;
ALTER TABLE employee_profiles ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN clearance_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(100);
ALTER TABLE departments ADD COLUMN building_number INTEGER;
ALTER TABLE department_employees ADD COLUMN office_desk_id VARCHAR(50);
ALTER TABLE department_employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE department_employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_rating INTEGER;
ALTER TABLE project_members ADD COLUMN assigned_role VARCHAR(100);
ALTER TABLE project_members ADD COLUMN security_clearance_code VARCHAR(20);
ALTER TABLE project_members ADD COLUMN performance_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN assignee_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;

INSERT INTO companies (name, industry) VALUES ('Global Tech', 'Software');
INSERT INTO employees (first_name, last_name, email) VALUES ('Jane', 'Doe', 'jane.doe@global.com');
INSERT INTO departments (dept_name) VALUES ('Engineering');
INSERT INTO projects (project_name, status) VALUES ('Alpha', 'Active');
INSERT INTO project_tasks (task_name, priority_level) VALUES ('Refactor DB', 1);

UPDATE companies SET revenue_bracket = 5 WHERE name = 'Global Tech';
UPDATE employees SET salary_level = 10 WHERE email = 'jane.doe@global.com';
UPDATE departments SET budget = 50000.00 WHERE dept_name = 'Engineering';
UPDATE projects SET status = 'Completed' WHERE project_name = 'Alpha';
UPDATE project_tasks SET is_completed = TRUE WHERE task_name = 'Refactor DB';

DELETE FROM project_tasks WHERE complexity_score IS NULL;
DELETE FROM project_members WHERE performance_rating < 1;
DELETE FROM department_employees WHERE clearance_level < 0;
DELETE FROM employee_profiles WHERE years_experience < 0;
DELETE FROM employees WHERE first_name = 'Ghost';
DELETE FROM companies WHERE name = 'Dummy Corp';