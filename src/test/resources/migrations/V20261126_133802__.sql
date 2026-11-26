DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS organizations;
DROP USER IF EXISTS data_manager;
DROP USER IF EXISTS analyst_user;
CREATE USER data_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE organizations (
    org_id INTEGER PRIMARY KEY,
    org_name VARCHAR(255) NOT NULL,
    hq_location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(org_id),
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE
);
CREATE TABLE employee_profiles (
    profile_id INTEGER PRIMARY KEY,
    emp_id INTEGER UNIQUE REFERENCES employees(emp_id),
    bio TEXT,
    years_experience INTEGER,
    certification_level VARCHAR(50)
);
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(org_id),
    dept_name VARCHAR(100),
    budget NUMERIC(15, 2)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    project_title VARCHAR(255),
    start_date DATE,
    end_date DATE
);
CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_assigned VARCHAR(100)
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority_level INTEGER,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    hours_allocated NUMERIC(10, 2)
);
GRANT SELECT, INSERT, UPDATE ON organizations TO data_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO data_manager;
GRANT SELECT, INSERT, UPDATE ON employee_profiles TO data_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO data_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO data_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO data_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO data_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO data_manager;
GRANT SELECT ON organizations TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON employee_profiles TO analyst_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_members TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN office_phone VARCHAR(50);
ALTER TABLE employees ADD COLUMN status_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN status_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN priority_score INTEGER;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE projects ADD COLUMN total_cost NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN regional_head VARCHAR(255);
ALTER TABLE departments ADD COLUMN fiscal_year_start INTEGER;
ALTER TABLE departments ADD COLUMN headcount_limit INTEGER;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE departments ADD COLUMN office_code VARCHAR(10);
ALTER TABLE organizations ADD COLUMN registration_number VARCHAR(100);
ALTER TABLE organizations ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE organizations ADD COLUMN sector VARCHAR(100);
ALTER TABLE organizations ADD COLUMN total_employees_count INTEGER;
ALTER TABLE organizations ADD COLUMN annual_revenue NUMERIC(20, 2);
INSERT INTO organizations (org_id, org_name, hq_location) VALUES (1, 'Global Tech', 'New York');
INSERT INTO employees (emp_id, org_id, full_name, email) VALUES (1, 1, 'John Smith', 'john@global.com');
INSERT INTO departments (dept_id, org_id, dept_name) VALUES (1, 1, 'Engineering');
INSERT INTO projects (project_id, dept_id, project_title) VALUES (1, 1, 'Infrastructure Upgrade');
INSERT INTO project_tasks (task_id, project_id, task_description) VALUES (1, 1, 'Server migration');
INSERT INTO project_assignments (assignment_id, task_id, emp_id) VALUES (1, 1, 1);
INSERT INTO organizations (org_id, org_name, hq_location) VALUES (2, 'Bio Systems', 'Boston');
INSERT INTO employees (emp_id, org_id, full_name, email) VALUES (2, 2, 'Jane Doe', 'jane@bio.com');
INSERT INTO departments (dept_id, org_id, dept_name) VALUES (2, 2, 'Research');
INSERT INTO projects (project_id, dept_id, project_title) VALUES (2, 2, 'Clinical Study');
INSERT INTO project_tasks (task_id, project_id, task_description) VALUES (2, 2, 'Data Collection');
INSERT INTO project_assignments (assignment_id, task_id, emp_id) VALUES (2, 2, 2);
INSERT INTO organizations (org_id, org_name, hq_location) VALUES (3, 'Retail Hub', 'Chicago');
INSERT INTO employees (emp_id, org_id, full_name, email) VALUES (3, 3, 'Bob Brown', 'bob@retail.com');
INSERT INTO departments (dept_id, org_id, dept_name) VALUES (3, 3, 'Logistics');
INSERT INTO projects (project_id, dept_id, project_title) VALUES (3, 3, 'Supply Chain');
INSERT INTO project_tasks (task_id, project_id, task_description) VALUES (3, 3, 'Warehouse Setup');
INSERT INTO project_assignments (assignment_id, task_id, emp_id) VALUES (3, 3, 3);