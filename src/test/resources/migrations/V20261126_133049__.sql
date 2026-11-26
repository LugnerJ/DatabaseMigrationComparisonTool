DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS department_staff;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS organization_metadata;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS staff_role;
DROP ROLE IF EXISTS read_only_role;
DROP ROLE IF EXISTS app_user;

CREATE TABLE organization_metadata (
    id SERIAL PRIMARY KEY,
    key_name VARCHAR(255) NOT NULL,
    key_value TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    version_number INTEGER DEFAULT 1
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(255),
    budget_code VARCHAR(50),
    head_of_department VARCHAR(100),
    contact_email VARCHAR(255),
    created_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE department_staff (
    staff_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    job_title VARCHAR(100),
    salary_grade INTEGER,
    hire_date DATE,
    employee_status VARCHAR(50)
);

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    staff_id INTEGER REFERENCES department_staff(staff_id),
    username VARCHAR(50) UNIQUE NOT NULL,
    email_address VARCHAR(255) UNIQUE NOT NULL,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0,
    account_locked BOOLEAN DEFAULT FALSE,
    theme_preference VARCHAR(20) DEFAULT 'light'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    assigned_dept_id INTEGER REFERENCES departments(dept_id),
    project_description TEXT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200) NOT NULL,
    assigned_to_user_id INTEGER REFERENCES user_profiles(user_id),
    status VARCHAR(50),
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours NUMERIC(10, 2)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    staff_id INTEGER REFERENCES department_staff(staff_id),
    role_assignment VARCHAR(100),
    assigned_on TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE staff_role;
CREATE ROLE read_only_role;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_only_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO staff_role;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO manager_role;

GRANT staff_role TO app_user;

INSERT INTO departments (dept_name, office_location, budget_code) VALUES ('Engineering', 'Building A', 'ENG-001');
INSERT INTO departments (dept_name, office_location, budget_code) VALUES ('Marketing', 'Building B', 'MKT-001');
INSERT INTO departments (dept_name, office_location, budget_code) VALUES ('Human Resources', 'Building C', 'HR-001');
INSERT INTO departments (dept_name, office_location, budget_code) VALUES ('Sales', 'Building D', 'SLS-001');
INSERT INTO departments (dept_name, office_location, budget_code) VALUES ('Finance', 'Building E', 'FIN-001');

INSERT INTO department_staff (dept_id, first_name, last_name, job_title) VALUES (1, 'John', 'Doe', 'Senior Developer');
INSERT INTO department_staff (dept_id, first_name, last_name, job_title) VALUES (1, 'Jane', 'Smith', 'DevOps Engineer');
INSERT INTO department_staff (dept_id, first_name, last_name, job_title) VALUES (2, 'Alice', 'Johnson', 'Manager');
INSERT INTO department_staff (dept_id, first_name, last_name, job_title) VALUES (3, 'Bob', 'Williams', 'Recruiter');
INSERT INTO department_staff (dept_id, first_name, last_name, job_title) VALUES (4, 'Charlie', 'Brown', 'Sales Rep');

INSERT INTO user_profiles (staff_id, username, email_address) VALUES (1, 'jdoe', 'jdoe@example.com');
INSERT INTO user_profiles (staff_id, username, email_address) VALUES (2, 'jsmith', 'jsmith@example.com');
INSERT INTO user_profiles (staff_id, username, email_address) VALUES (3, 'ajohnson', 'ajohnson@example.com');

INSERT INTO projects (project_name, assigned_dept_id, priority_level) VALUES ('System Migration', 1, 1);
INSERT INTO projects (project_name, assigned_dept_id, priority_level) VALUES ('Q3 Marketing Campaign', 2, 2);
INSERT INTO projects (project_name, assigned_dept_id, priority_level) VALUES ('Hiring Drive', 3, 3);

INSERT INTO project_tasks (project_id, task_name, assigned_to_user_id, status) VALUES (1, 'Database Schema Setup', 1, 'In Progress');
INSERT INTO project_tasks (project_id, task_name, assigned_to_user_id, status) VALUES (1, 'Performance Tuning', 2, 'Pending');
INSERT INTO project_tasks (project_id, task_name, assigned_to_user_id, status) VALUES (2, 'Email Templates', 3, 'Completed');

INSERT INTO project_assignments (project_id, staff_id, role_assignment) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, staff_id, role_assignment) VALUES (1, 2, 'Database Admin');
INSERT INTO project_assignments (project_id, staff_id, role_assignment) VALUES (2, 3, 'Project Coordinator');

ALTER TABLE department_staff ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;
ALTER TABLE projects ADD COLUMN project_budget NUMERIC(15, 2);
ALTER TABLE user_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE organization_metadata ADD COLUMN category VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN is_primary_contact BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE department_staff ADD COLUMN social_security_hash VARCHAR(255);
ALTER TABLE department_staff ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_phase VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE organization_metadata ADD COLUMN owner_id INTEGER;
ALTER TABLE departments ADD COLUMN building_floor INTEGER;
ALTER TABLE projects ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE department_staff ADD COLUMN skills_summary TEXT;
ALTER TABLE project_assignments ADD COLUMN hours_allocated NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;