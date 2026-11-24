DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS roles;
DROP ROLE IF EXISTS app_user;

CREATE TABLE roles (
    role_id INTEGER PRIMARY KEY,
    role_name VARCHAR(50) NOT NULL,
    priority_level INTEGER DEFAULT 0
);

CREATE TABLE users (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    user_password_hash VARCHAR(255) NOT NULL,
    active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100)
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    full_name VARCHAR(200) NOT NULL,
    hire_date DATE,
    salary NUMERIC(12, 2)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(250) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE
);

CREATE TABLE project_members (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_assigned VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;

INSERT INTO roles (role_id, role_name, priority_level) VALUES (1, 'Admin', 10);
INSERT INTO roles (role_id, role_name, priority_level) VALUES (2, 'Manager', 8);
INSERT INTO roles (role_id, role_name, priority_level) VALUES (3, 'Developer', 5);
INSERT INTO roles (role_id, role_name, priority_level) VALUES (4, 'Intern', 1);

INSERT INTO departments (dept_id, dept_name, location) VALUES (10, 'Engineering', 'Building A');
INSERT INTO departments (dept_id, dept_name, location) VALUES (20, 'Human Resources', 'Building B');
INSERT INTO departments (dept_id, dept_name, location) VALUES (30, 'Sales', 'Building C');

INSERT INTO projects (project_id, project_name, budget, start_date, end_date) VALUES (1, 'Cloud Migration', 500000.00, '2023-01-01', '2024-01-01');
INSERT INTO projects (project_id, project_name, budget, start_date, end_date) VALUES (2, 'Security Audit', 150000.00, '2023-06-01', '2023-12-01');

INSERT INTO employees (emp_id, dept_id, full_name, hire_date, salary) VALUES (1001, 10, 'Alice Smith', '2020-05-15', 85000.00);
INSERT INTO employees (emp_id, dept_id, full_name, hire_date, salary) VALUES (1002, 10, 'Bob Jones', '2021-03-10', 78000.00);
INSERT INTO employees (emp_id, dept_id, full_name, hire_date, salary) VALUES (1003, 20, 'Charlie Brown', '2019-11-20', 65000.00);

INSERT INTO project_tasks (task_id, project_id, task_description, deadline, is_completed) VALUES (1, 1, 'Architecture Design', '2023-03-01 17:00:00', TRUE);
INSERT INTO project_tasks (task_id, project_id, task_description, deadline, is_completed) VALUES (2, 1, 'Database Schema Setup', '2023-04-01 17:00:00', TRUE);
INSERT INTO project_tasks (task_id, project_id, task_description, deadline, is_completed) VALUES (3, 1, 'API Integration', '2023-09-01 17:00:00', FALSE);
INSERT INTO project_tasks (task_id, project_id, task_description, deadline, is_completed) VALUES (4, 2, 'Initial Assessment', '2023-07-01 12:00:00', TRUE);

ALTER TABLE employees ADD COLUMN email VARCHAR(255);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN department_id INTEGER;
ALTER TABLE roles ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority_rank INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_members ADD COLUMN assigned_date DATE;
ALTER TABLE projects ADD COLUMN priority VARCHAR(10);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE users ADD COLUMN temporary_access BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN password_reset_token VARCHAR(100);
ALTER TABLE roles ADD COLUMN read_only BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE project_members ADD COLUMN hours_allocated NUMERIC(5, 2);
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE users ADD COLUMN session_token VARCHAR(255);
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE roles ADD COLUMN system_role BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN compliance_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE project_members ADD COLUMN evaluation_score INTEGER;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE roles ADD COLUMN color_code VARCHAR(7);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE project_members ADD COLUMN comments TEXT;
ALTER TABLE departments ADD COLUMN head_count_limit INTEGER;
ALTER TABLE users ADD COLUMN email_notifications BOOLEAN DEFAULT TRUE;
ALTER TABLE roles ADD COLUMN icon_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN tags VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN reference_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN bank_account VARCHAR(30);
ALTER TABLE project_members ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(50);
ALTER TABLE users ADD COLUMN account_status VARCHAR(20);
ALTER TABLE roles ADD COLUMN audit_required BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN archive_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN work_status VARCHAR(20);
ALTER TABLE project_members ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN audit_contact VARCHAR(100);
ALTER TABLE users ADD COLUMN verification_code VARCHAR(10);
ALTER TABLE roles ADD COLUMN rank_index INTEGER;
ALTER TABLE projects ADD COLUMN visibility_mode VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN task_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN manager_id INTEGER;
ALTER TABLE project_members ADD COLUMN start_date DATE;
ALTER TABLE departments ADD COLUMN office_number VARCHAR(10);
ALTER TABLE users ADD COLUMN two_fa_secret VARCHAR(64);
ALTER TABLE roles ADD COLUMN session_timeout INTEGER;
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE project_tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE employees ADD COLUMN bonus_percentage NUMERIC(5, 2);
ALTER TABLE project_members ADD COLUMN weekly_capacity INTEGER;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE roles ADD COLUMN permission_mask VARCHAR(255);
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN complexity_level INTEGER;
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(15);
ALTER TABLE project_members ADD COLUMN leave_date DATE;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE users ADD COLUMN last_ip_address VARCHAR(45);
ALTER TABLE roles ADD COLUMN custom_theme_settings VARCHAR(500);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN tag_list VARCHAR(255);
ALTER TABLE employees ADD COLUMN medical_notes TEXT;
ALTER TABLE project_members ADD COLUMN access_rights VARCHAR(255);
ALTER TABLE departments ADD COLUMN facility_manager VARCHAR(100);
ALTER TABLE users ADD COLUMN password_expiry_date TIMESTAMP;
ALTER TABLE roles ADD COLUMN is_hidden BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE project_members ADD COLUMN performance_rating INTEGER;
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE roles ADD COLUMN is_deletable BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN feedback_notes TEXT;
ALTER TABLE employees ADD COLUMN education_level VARCHAR(50);
ALTER TABLE project_members ADD COLUMN notes TEXT;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE users ADD COLUMN sso_provider VARCHAR(50);
ALTER TABLE roles ADD COLUMN external_auth_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN phase VARCHAR(20)