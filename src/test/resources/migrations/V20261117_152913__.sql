DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS app_user_read;
DROP USER IF EXISTS app_user_write;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    salary NUMERIC(12, 2) DEFAULT 0.00,
    hire_date DATE DEFAULT CURRENT_DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    owner_emp_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50) DEFAULT 'Contributor'
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER DEFAULT 1,
    status VARCHAR(20) DEFAULT 'Pending',
    assigned_to_emp_id INTEGER REFERENCES employees(emp_id),
    due_date DATE
);

CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_write WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_read;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user_write;

INSERT INTO departments (dept_id, dept_name, dept_code) VALUES (1, 'Engineering', 'ENG');
INSERT INTO departments (dept_id, dept_name, dept_code) VALUES (2, 'Human Resources', 'HR');
INSERT INTO departments (dept_id, dept_name, dept_code) VALUES (3, 'Finance', 'FIN');
INSERT INTO departments (dept_id, dept_name, dept_code) VALUES (4, 'Marketing', 'MKT');
INSERT INTO departments (dept_id, dept_name, dept_code) VALUES (5, 'Operations', 'OPS');

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 1);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id) VALUES (2, 'Bob', 'Jones', 'bob@company.com', 1);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id) VALUES (3, 'Charlie', 'Brown', 'charlie@company.com', 2);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id) VALUES (4, 'David', 'Davis', 'david@company.com', 3);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id) VALUES (5, 'Eve', 'Evans', 'eve@company.com', 4);

INSERT INTO projects (project_id, project_name, start_date, owner_emp_id) VALUES (101, 'Migration V1', '2023-01-01', 1);
INSERT INTO projects (project_id, project_name, start_date, owner_emp_id) VALUES (102, 'Cloud Transition', '2023-06-01', 2);
INSERT INTO projects (project_id, project_name, start_date, owner_emp_id) VALUES (103, 'Global Expansion', '2024-01-01', 5);

INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to_emp_id) VALUES (1, 101, 'Setup DB Schema', 1);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to_emp_id) VALUES (2, 101, 'Write Migrations', 2);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to_emp_id) VALUES (3, 102, 'Define Cloud Infra', 2);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to_emp_id) VALUES (4, 103, 'Market Analysis', 5);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE departments ADD COLUMN budget_allocated NUMERIC(15,2);
ALTER TABLE departments ADD COLUMN head_of_dept INTEGER;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20) DEFAULT 'Normal';
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN block_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN created_by_emp_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_members ADD COLUMN joined_date DATE DEFAULT CURRENT_DATE;
ALTER TABLE project_members ADD COLUMN assigned_manager_id INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN building_id INTEGER;
ALTER TABLE employees ADD COLUMN linkedin_profile VARCHAR(500);
ALTER TABLE employees ADD COLUMN slack_handle VARCHAR(50);
ALTER TABLE employees ADD COLUMN pto_balance INTEGER DEFAULT 20;
ALTER TABLE employees ADD COLUMN language_preference VARCHAR(20) DEFAULT 'EN';
ALTER TABLE employees ADD COLUMN time_zone VARCHAR(50) DEFAULT 'UTC';
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3) DEFAULT 'USD';
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN tag_list VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN testing_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN access_level INTEGER DEFAULT 1;
ALTER TABLE project_members ADD COLUMN is_primary_contact BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN internal_notes TEXT;
ALTER TABLE project_members ADD COLUMN notification_preference VARCHAR(50) DEFAULT 'Email';
ALTER TABLE project_members ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE departments ADD COLUMN manager_bonus_percent NUMERIC(5,2);
ALTER TABLE departments ADD COLUMN office_address TEXT;
ALTER TABLE employees ADD COLUMN badge_number INTEGER;
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER;
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN has_parking_permit BOOLEAN DEFAULT FALSE;