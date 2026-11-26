DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS admin_user;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE team_members (
    member_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    role_title VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(50)
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    due_date TIMESTAMP WITH TIME ZONE,
    assigned_to INTEGER REFERENCES employees(emp_id)
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    commenter_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT,
    comment_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    hours_allocated INTEGER,
    assignment_role VARCHAR(50)
);
CREATE ROLE admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO admin_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
INSERT INTO departments (dept_id, name, location, budget) VALUES (1, 'Engineering', 'New York', 500000);
INSERT INTO departments (dept_id, name, location, budget) VALUES (2, 'Human Resources', 'London', 200000);
INSERT INTO departments (dept_id, name, location, budget) VALUES (3, 'Finance', 'Tokyo', 300000);
INSERT INTO departments (dept_id, name, location, budget) VALUES (4, 'Marketing', 'Berlin', 150000);
INSERT INTO departments (dept_id, name, location, budget) VALUES (5, 'Operations', 'San Francisco', 400000);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary) VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 1, 95000);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary) VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2019-03-22', 2, 75000);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', '2021-06-10', 1, 105000);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary) VALUES (104, 'Diana', 'Prince', 'diana@company.com', '2018-11-05', 3, 120000);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary) VALUES (105, 'Edward', 'Norton', 'edward@company.com', '2022-02-14', 4, 80000);
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, status) VALUES (1001, 'Migration A', '2023-01-01', '2023-12-31', 101, 'In Progress');
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, status) VALUES (1002, 'Security Audit', '2023-05-01', '2023-08-01', 103, 'Planning');
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, status) VALUES (1003, 'Budget Review', '2023-06-01', '2023-07-01', 104, 'Completed');
INSERT INTO tasks (task_id, project_id, task_description, priority, due_date, assigned_to) VALUES (5001, 1001, 'Update schemas', 1, '2023-06-30', 101);
INSERT INTO tasks (task_id, project_id, task_description, priority, due_date, assigned_to) VALUES (5002, 1001, 'Verify data', 2, '2023-07-15', 103);
INSERT INTO tasks (task_id, project_id, task_description, priority, due_date, assigned_to) VALUES (5003, 1002, 'Pentest system', 1, '2023-07-20', 103);
INSERT INTO tasks (task_id, project_id, task_description, priority, due_date, assigned_to) VALUES (5004, 1003, 'Annual Report', 3, '2023-06-25', 104);
INSERT INTO task_comments (comment_id, task_id, commenter_id, comment_text) VALUES (9001, 5001, 101, 'Started migration.');
INSERT INTO task_comments (comment_id, task_id, commenter_id, comment_text) VALUES (9002, 5001, 103, 'Needs further review.');
INSERT INTO task_comments (comment_id, task_id, commenter_id, comment_text) VALUES (9003, 5004, 104, 'Looks good.');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE team_members ADD COLUMN availability_status VARCHAR(20);
ALTER TABLE employees ALTER COLUMN salary TYPE INTEGER;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Open';
ALTER TABLE tasks ALTER COLUMN priority SET DEFAULT 5;
ALTER TABLE departments ALTER COLUMN name TYPE VARCHAR(300);
ALTER TABLE task_comments ALTER COLUMN comment_date SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN entry_log_id SERIAL;
ALTER TABLE team_members ADD COLUMN rank_level INTEGER;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_description TEXT;
ALTER TABLE departments ADD COLUMN sector_type VARCHAR(50);
ALTER TABLE tasks ADD COLUMN created_by_user VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN visible_to_public BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE team_members ADD COLUMN supervisor_id INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(200);
ALTER TABLE projects ADD COLUMN total_budget NUMERIC(18, 2);
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE tasks ADD COLUMN archived_status BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE project_assignments ADD COLUMN access_rights VARCHAR(20);
ALTER TABLE team_members ADD COLUMN certifications TEXT;
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN phase_id INTEGER;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN time_zone_offset VARCHAR(10);
ALTER TABLE team_members ADD COLUMN bio TEXT;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ADD COLUMN audit_trail_ref VARCHAR(50);
ALTER TABLE tasks ADD COLUMN tag_list TEXT;
ALTER TABLE task_comments ADD COLUMN platform_source VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN contract_id INTEGER;
ALTER TABLE team_members ADD COLUMN office_building_id INTEGER;
ALTER TABLE employees ADD COLUMN primary_language VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_rating VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_email_contact VARCHAR(255);
ALTER TABLE tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(5, 2);
ALTER TABLE project_assignments ADD COLUMN assignment_type VARCHAR(30);
ALTER TABLE team_members ADD COLUMN remote_access_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN security_clearance_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE departments ADD COLUMN facility_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN resource_group_id INTEGER;
ALTER TABLE team_members ADD COLUMN work_from_home_percentage INTEGER;
ALTER TABLE employees ADD COLUMN passport_info VARCHAR(100);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE departments ADD COLUMN environmental_impact_score INTEGER;
ALTER TABLE tasks ADD COLUMN verification_status VARCHAR(30);
ALTER TABLE task_comments ADD COLUMN edit_history TEXT;
ALTER TABLE project_assignments ADD COLUMN allocation_date DATE;
ALTER TABLE team_members ADD COLUMN desk_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN dietary_preferences TEXT;
ALTER TABLE projects ADD COLUMN stakeholder_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(100);
ALTER TABLE tasks ADD COLUMN review_count INTEGER;
ALTER TABLE task_comments ADD COLUMN mention_list TEXT;
ALTER TABLE project_assignments ADD COLUMN workload_factor NUMERIC(3, 2);
ALTER TABLE team_members ADD COLUMN preferred_lunch_time TIME;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE departments ADD COLUMN branch_number INTEGER;
ALTER TABLE tasks ADD COLUMN reminder_setting BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(1024);
ALTER TABLE project_assignments ADD COLUMN project_role_code VARCHAR(10);
ALTER TABLE team_members ADD COLUMN emergency_contact_name VARCHAR(200);
ALTER TABLE employees ADD COLUMN hobby_list TEXT;
ALTER TABLE projects ADD COLUMN industry_category VARCHAR(100);
ALTER TABLE departments ADD COLUMN energy_consumption_kwh NUMERIC(10, 2);
ALTER TABLE tasks ADD COLUMN sequence_order INTEGER;
ALTER TABLE task_comments ADD COLUMN reply_to_comment_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN utilization_rate NUMERIC(5, 2);
ALTER TABLE team_members ADD COLUMN favorite_color VARCHAR(20);
ALTER TABLE employees ADD COLUMN status_update_note TEXT;
ALTER TABLE projects ADD COLUMN quality_standard_ref VARCHAR(100);
ALTER TABLE departments ADD COLUMN maintenance_schedule_date DATE;
ALTER TABLE tasks ADD COLUMN dependency_graph_id INTEGER;
ALTER TABLE task_comments ADD COLUMN approval_signature VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN billing_rate NUMERIC(10, 2);
ALTER TABLE team_members ADD COLUMN locker_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN last_promotion_date DATE;
ALTER TABLE projects ADD COLUMN project_theme_color VARCHAR(10);
ALTER TABLE departments ADD COLUMN visitor_capacity INTEGER;
ALTER TABLE tasks ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN moderation_flags_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN contract_expiry_date DATE;
ALTER TABLE team_members ADD COLUMN parking_spot_number VARCHAR(10);