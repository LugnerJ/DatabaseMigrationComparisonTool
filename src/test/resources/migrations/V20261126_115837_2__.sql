DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS organizations;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS office_locations;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE office_locations (
    location_id INTEGER PRIMARY KEY,
    city_name VARCHAR(100) NOT NULL,
    country_code CHAR(2) NOT NULL,
    floor_count INTEGER DEFAULT 1,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    location_id INTEGER REFERENCES office_locations(location_id)
);

CREATE TABLE employee_profiles (
    profile_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    bio TEXT,
    linkedin_url VARCHAR(255),
    remote_work_allowed BOOLEAN DEFAULT FALSE
);

CREATE TABLE organizations (
    org_id INTEGER PRIMARY KEY,
    org_name VARCHAR(150) NOT NULL,
    industry_type VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(org_id),
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_title VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    task_description TEXT,
    status_code VARCHAR(20),
    estimated_hours INTEGER
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO manager_user;
GRANT SELECT ON TABLE employees TO developer_user;
GRANT SELECT, INSERT, UPDATE ON TABLE project_tasks TO developer_user;

INSERT INTO office_locations (location_id, city_name, country_code, floor_count) VALUES (1, 'New York', 'US', 10);
INSERT INTO office_locations (location_id, city_name, country_code, floor_count) VALUES (2, 'Berlin', 'DE', 5);
INSERT INTO office_locations (location_id, city_name, country_code, floor_count) VALUES (3, 'Tokyo', 'JP', 20);
INSERT INTO departments (dept_id, dept_name, budget) VALUES (101, 'Engineering', 5000000.00);
INSERT INTO departments (dept_id, dept_name, budget) VALUES (102, 'Sales', 2000000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, location_id) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 101, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, location_id) VALUES (2, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 101, 2);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, location_id) VALUES (3, 'Charlie', 'Brown', 'charlie@company.com', '2019-11-05', 102, 3);
INSERT INTO organizations (org_id, org_name, industry_type) VALUES (500, 'Global Tech', 'Software');
INSERT INTO projects (project_id, org_id, project_name, start_date, priority_level) VALUES (1001, 500, 'Cloud Migration', '2023-01-01', 1);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, status_code, estimated_hours) VALUES (9001, 1001, 1, 'Setup Database', 'IN_PROGRESS', 40);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, status_code, estimated_hours) VALUES (9002, 1001, 2, 'API Design', 'PENDING', 80);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE projects ADD COLUMN budget_total NUMERIC(15,2);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN audit_log_active BOOLEAN DEFAULT TRUE;
ALTER TABLE organizations ADD COLUMN registration_number VARCHAR(100);
ALTER TABLE organizations ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE organizations ADD COLUMN contact_email VARCHAR(150);
ALTER TABLE organizations ADD COLUMN website_url VARCHAR(255);
ALTER TABLE organizations ADD COLUMN foundation_date DATE;
ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN head_emp_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE departments ADD COLUMN office_address VARCHAR(255);
ALTER TABLE departments ADD COLUMN has_external_subsidiaries BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN fiscal_year_start INTEGER DEFAULT 1;
ALTER TABLE office_locations ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE office_locations ADD COLUMN latitude NUMERIC(9,6);
ALTER TABLE office_locations ADD COLUMN longitude NUMERIC(9,6);
ALTER TABLE office_locations ADD COLUMN timezone VARCHAR(50);
ALTER TABLE office_locations ADD COLUMN building_name VARCHAR(100);