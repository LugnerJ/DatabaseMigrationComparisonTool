DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS logs;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    login_count INT DEFAULT 0
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    user_id INT UNIQUE REFERENCES users(user_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    hire_date DATE,
    salary NUMERIC(12, 2),
    job_title VARCHAR(100)
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) UNIQUE NOT NULL,
    location VARCHAR(100),
    manager_id INT REFERENCES employees(employee_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    dept_id INT REFERENCES departments(dept_id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE project_members (
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to INT REFERENCES employees(employee_id),
    priority INT,
    due_date DATE
);

CREATE TABLE logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    event_desc TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER guest_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO admin_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO guest_user;

INSERT INTO users (username, email) VALUES ('admin', 'admin@corp.com');
INSERT INTO users (username, email) VALUES ('john_doe', 'john@corp.com');
INSERT INTO employees (user_id, first_name, last_name, salary) VALUES (1, 'System', 'Admin', 90000.00);
INSERT INTO employees (user_id, first_name, last_name, salary) VALUES (2, 'John', 'Doe', 60000.00);
INSERT INTO departments (dept_name, location) VALUES ('Engineering', 'Building A');
INSERT INTO departments (dept_name, location) VALUES ('HR', 'Building B');
INSERT INTO projects (project_name, dept_id, budget) VALUES ('Migration Alpha', 1, 500000.00);
INSERT INTO projects (project_name, dept_id, budget) VALUES ('Compliance Review', 2, 100000.00);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Data Cleanse', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Schema Design', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Policy Update', 2);
INSERT INTO logs (event_type, event_desc) VALUES ('SYSTEM', 'Database initialized successfully');
INSERT INTO logs (event_type, event_desc) VALUES ('USER_ADD', 'Admin and Guest accounts created');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN department_id INT REFERENCES departments(dept_id);
ALTER TABLE users ADD COLUMN password_hash TEXT;
ALTER TABLE projects ADD COLUMN progress_pct INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN contact_person VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE project_tasks ADD COLUMN actual_hours INT;
ALTER TABLE project_tasks ADD COLUMN completion_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE logs ADD COLUMN user_triggered VARCHAR(50);
ALTER TABLE logs ADD COLUMN severity_level INT;
ALTER TABLE logs ADD COLUMN module_name VARCHAR(50);
ALTER TABLE logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE logs ADD COLUMN stack_trace TEXT;
ALTER TABLE logs ADD COLUMN affected_table VARCHAR(50);
ALTER TABLE logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE logs ADD COLUMN request_method VARCHAR(10);
ALTER TABLE logs ADD COLUMN request_path VARCHAR(255);
ALTER TABLE logs ADD COLUMN http_status INT;
ALTER TABLE logs ADD COLUMN latency_ms INT;
ALTER TABLE logs ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN mfa_secret TEXT;
ALTER TABLE users ADD COLUMN recovery_email VARCHAR(100);
ALTER TABLE users ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE users ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE employees ADD COLUMN education_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(100);
ALTER TABLE employees ADD COLUMN years_of_experience INT;
ALTER TABLE employees ADD COLUMN office_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN workspace_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE employees ADD COLUMN bio TEXT;
ALTER TABLE employees ADD COLUMN social_links TEXT;
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE projects ADD COLUMN tools_used TEXT;
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(255);
ALTER TABLE projects ADD COLUMN meeting_cadence VARCHAR(50);
ALTER TABLE projects ADD COLUMN stakeholder_emails TEXT;
ALTER TABLE projects ADD COLUMN milestone_count INT;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN budget_allocation NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN parent_dept_id INT REFERENCES departments(dept_id);
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN fiscal_year_start DATE;
ALTER TABLE departments ADD COLUMN mission_statement TEXT;
ALTER TABLE departments ADD COLUMN capacity_limit INT;
ALTER TABLE departments ADD COLUMN is_active_dept BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN hours_allocated_per_week INT;
ALTER TABLE project_members ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN vacation_notice_date DATE;
ALTER TABLE project_members ADD COLUMN evaluation_score INT;
ALTER TABLE project_members ADD COLUMN project_notes TEXT;
ALTER TABLE project_members ADD COLUMN exit_interview_date DATE;
ALTER TABLE project_members ADD COLUMN previous_role VARCHAR(50);
ALTER TABLE project_members ADD COLUMN is_remote BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN reporting_manager_id INT;
ALTER TABLE project_members ADD COLUMN hardware_assigned TEXT;
ALTER TABLE project_members ADD COLUMN software_access_list TEXT;
ALTER TABLE project_members ADD COLUMN entry_security_clearance VARCHAR(50);
ALTER TABLE project_members ADD COLUMN parking_spot_id VARCHAR(20);
ALTER TABLE project_members ADD COLUMN cafeteria_access_level INT;
ALTER TABLE project_members ADD COLUMN locker_number VARCHAR(20);
ALTER TABLE project_members ADD COLUMN building_access_code VARCHAR(20);
ALTER TABLE project_members ADD COLUMN emergency_contact_number VARCHAR(20);
ALTER TABLE project_members ADD COLUMN medical_restrictions TEXT;
ALTER TABLE project_members ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE project_members ADD COLUMN dietary_preferences VARCHAR(100);
ALTER TABLE project_members ADD COLUMN t_shirt_size VARCHAR(5);
ALTER TABLE project_members ADD COLUMN start_working_date DATE;
ALTER TABLE project_members ADD COLUMN end_working_date DATE;
ALTER TABLE project_members ADD COLUMN daily_standup_time TIME;
ALTER TABLE project_members ADD COLUMN peer_review_count INT DEFAULT 0;
ALTER TABLE project_members ADD COLUMN peer_rating_avg NUMERIC(3, 2);
ALTER TABLE project_members ADD COLUMN award_count INT DEFAULT 0;
ALTER TABLE project_members ADD COLUMN project_status_snapshot VARCHAR(50);
ALTER TABLE project_members ADD COLUMN last_activity_timestamp TIMESTAMP;