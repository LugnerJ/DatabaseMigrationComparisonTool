DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_teams;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS app_user;
DROP ROLE IF EXISTS read_only_user;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE read_only_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL UNIQUE,
    location VARCHAR(255),
    budget NUMERIC(15, 2) DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    regional_head VARCHAR(100) DEFAULT 'Unknown',
    iso_certification_date DATE DEFAULT '1970-01-01',
    internal_audit_required BOOLEAN DEFAULT TRUE,
    contact_email VARCHAR(255),
    parent_dept_id INTEGER,
    is_remote_enabled BOOLEAN
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER DEFAULT 0,
    is_active BOOLEAN DEFAULT TRUE,
    phone_number VARCHAR(20) DEFAULT 'N/A',
    office_room VARCHAR(10) DEFAULT 'TBD',
    emergency_contact VARCHAR(255) DEFAULT 'None',
    middle_name VARCHAR(100),
    profile_picture_url VARCHAR(500),
    social_security_hash VARCHAR(64)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL UNIQUE,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'Pending',
    priority INTEGER,
    cost_center_code VARCHAR(50) DEFAULT '0000',
    client_reference VARCHAR(100) DEFAULT 'INTERNAL',
    project_manager_id INTEGER DEFAULT 0,
    architecture_type VARCHAR(50),
    cloud_provider VARCHAR(50),
    sla_level VARCHAR(20)
);
CREATE TABLE project_teams (
    team_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    team_lead_emp_id INTEGER DEFAULT 0,
    formation_date DATE DEFAULT CURRENT_DATE,
    focus_area VARCHAR(255) DEFAULT 'General',
    budget_limit NUMERIC(15, 2),
    meeting_frequency_days INTEGER,
    collaboration_tool VARCHAR(100)
);
CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    team_id INTEGER REFERENCES project_teams(team_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(100) DEFAULT 'Member'
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL UNIQUE,
    assigned_to INTEGER REFERENCES employees(emp_id),
    deadline DATE,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER DEFAULT 0,
    actual_hours INTEGER DEFAULT 0,
    complexity_level VARCHAR(20) DEFAULT 'Low',
    priority_weight INTEGER,
    dependency_task_id INTEGER,
    review_required BOOLEAN DEFAULT TRUE
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    hours_allocated INTEGER,
    notes TEXT,
    phase_id INTEGER DEFAULT 0,
    vendor_ref VARCHAR(255) DEFAULT 'Internal',
    compliance_flag BOOLEAN DEFAULT FALSE,
    start_time_override TIMESTAMP,
    end_time_override TIMESTAMP,
    milestone_marker BOOLEAN DEFAULT FALSE
);
INSERT INTO departments (dept_id, name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000);
INSERT INTO departments (dept_id, name, location, budget) VALUES (2, 'Marketing', 'Building B', 250000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 85000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 78000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, '2019-07-10', 70000);
INSERT INTO projects (project_id, name, description, start_date, status, priority) VALUES (1, 'Cloud Migration', 'Migrate on-prem servers to cloud', '2023-01-01', 'In Progress', 1);
INSERT INTO project_teams (team_id, name, dept_id) VALUES (10, 'DevOps Squad', 1);
INSERT INTO project_members (member_id, team_id, emp_id, role) VALUES (1, 10, 101, 'Lead Engineer');
INSERT INTO project_members (member_id, team_id, emp_id, role) VALUES (2, 10, 102, 'Infrastructure Analyst');
INSERT INTO project_tasks (task_id, project_id, title, assigned_to, deadline) VALUES (500, 1, 'Analyze Infrastructure', 101, '2023-05-01');
INSERT INTO project_tasks (task_id, project_id, title, assigned_to, deadline) VALUES (501, 1, 'Network Configuration', 102, '2023-06-01');
INSERT INTO project_assignments (assignment_id, task_id, emp_id, hours_allocated, notes) VALUES (1000, 500, 101, 40, 'Initial assessment phase');
INSERT INTO project_assignments (assignment_id, task_id, emp_id, hours_allocated, notes) VALUES (1001, 501, 102, 80, 'Core networking setup');
GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_only_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user;