DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location_city VARCHAR(50),
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_id INTEGER
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    job_title VARCHAR(50),
    is_full_time BOOLEAN
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    assigned_department_id INTEGER REFERENCES departments(department_id),
    status VARCHAR(20),
    description TEXT
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200),
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    completion_percentage INTEGER,
    complexity_score INTEGER,
    notes TEXT,
    is_critical BOOLEAN
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(100),
    allocation_hours_per_week INTEGER
);
CREATE ROLE manager_role;
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
INSERT INTO departments (department_id, department_name, location_city, budget_limit) VALUES (1, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (department_id, department_name, location_city, budget_limit) VALUES (2, 'HR', 'San Francisco', 150000.00);
INSERT INTO departments (department_id, department_name, location_city, budget_limit) VALUES (3, 'Marketing', 'Chicago', 300000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, salary, department_id) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 95000, 1);
INSERT INTO employees (employee_id, first_name, last_name, email, salary, department_id) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 80000, 1);
INSERT INTO employees (employee_id, first_name, last_name, email, salary, department_id) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 75000, 2);
INSERT INTO projects (project_id, project_name, start_date, assigned_department_id, status) VALUES (5001, 'Cloud Migration', '2023-01-01', 1, 'In Progress');
INSERT INTO projects (project_id, project_name, start_date, assigned_department_id, status) VALUES (5002, 'Office Renovation', '2023-02-15', 2, 'Pending');
INSERT INTO tasks (task_id, project_id, task_name, assigned_to, completion_percentage, is_critical) VALUES (9001, 5001, 'Server Setup', 101, 50, TRUE);
INSERT INTO tasks (task_id, project_id, task_name, assigned_to, completion_percentage, is_critical) VALUES (9002, 5001, 'Database Migration', 102, 20, TRUE);
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (1, 9001, 101, 'Waiting on hardware delivery');
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (2, 9002, 102, 'Schema migration started');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, allocation_hours_per_week) VALUES (1, 5001, 101, 'Lead Architect', 40);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, allocation_hours_per_week) VALUES (2, 5001, 102, 'Database Engineer', 40);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_manager_email VARCHAR(100);
ALTER TABLE tasks ADD COLUMN created_by_id INTEGER;
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(10);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN tier_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN access_level INTEGER DEFAULT 1;
ALTER TABLE employees ADD COLUMN department_head_id INTEGER;
ALTER TABLE projects ADD COLUMN budget_total NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN visibility_mode VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_building_id INTEGER;
ALTER TABLE projects ADD COLUMN project_region VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE tasks ADD COLUMN estimation_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN author_ip_address VARCHAR(45);
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN billing_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_virtual BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN capacity_limit INTEGER;
ALTER TABLE employees ADD COLUMN badge_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN home_country VARCHAR(50);
ALTER TABLE projects ADD COLUMN industry_sector VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE tasks ADD COLUMN quality_assurance_passed BOOLEAN;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(5, 2);
ALTER TABLE task_comments ADD COLUMN thread_depth INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_active_assignment BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN bonus_multiplier NUMERIC(3, 2);