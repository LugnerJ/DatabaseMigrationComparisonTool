DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user_read;
DROP USER IF EXISTS app_user_write;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    manager_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    status VARCHAR(20),
    priority INTEGER,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    description TEXT
);

CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_write WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON TABLE departments TO app_user_read;
GRANT SELECT ON TABLE users TO app_user_read;
GRANT SELECT ON TABLE projects TO app_user_read;
GRANT SELECT ON TABLE project_members TO app_user_read;
GRANT SELECT ON TABLE project_tasks TO app_user_read;

GRANT SELECT, INSERT, UPDATE ON TABLE departments TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON TABLE users TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON TABLE projects TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON TABLE project_members TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON TABLE project_tasks TO app_user_write;

INSERT INTO departments (dept_id, dept_name, dept_code) VALUES (1, 'Engineering', 'ENG');
INSERT INTO departments (dept_id, dept_name, dept_code) VALUES (2, 'Human Resources', 'HR');
INSERT INTO departments (dept_id, dept_name, dept_code) VALUES (3, 'Finance', 'FIN');
INSERT INTO departments (dept_id, dept_name, dept_code) VALUES (4, 'Marketing', 'MKT');
INSERT INTO departments (dept_id, dept_name, dept_code) VALUES (5, 'Operations', 'OPS');

INSERT INTO users (user_id, username, email, dept_id) VALUES (101, 'alice_eng', 'alice@company.com', 1);
INSERT INTO users (user_id, username, email, dept_id) VALUES (102, 'bob_hr', 'bob@company.com', 2);
INSERT INTO users (user_id, username, email, dept_id) VALUES (103, 'charlie_fin', 'charlie@company.com', 3);
INSERT INTO users (user_id, username, email, dept_id) VALUES (104, 'dave_mkt', 'dave@company.com', 4);
INSERT INTO users (user_id, username, email, dept_id) VALUES (105, 'eve_ops', 'eve@company.com', 5);

INSERT INTO projects (project_id, project_name, start_date, end_date, budget, manager_id) VALUES (501, 'Migration Alpha', '2023-01-01', '2023-12-31', 500000.00, 101);
INSERT INTO projects (project_id, project_name, start_date, end_date, budget, manager_id) VALUES (502, 'System Refresh', '2023-06-01', '2024-06-01', 250000.00, 105);
INSERT INTO projects (project_id, project_name, start_date, end_date, budget, manager_id) VALUES (503, 'Global Expansion', '2024-01-01', '2025-01-01', 1000000.00, 104);

INSERT INTO project_members (member_id, project_id, user_id, role) VALUES (1, 501, 101, 'Lead');
INSERT INTO project_members (member_id, project_id, user_id, role) VALUES (2, 501, 103, 'Financial Auditor');
INSERT INTO project_members (member_id, project_id, user_id, role) VALUES (3, 502, 105, 'Lead');
INSERT INTO project_members (member_id, project_id, user_id, role) VALUES (4, 503, 104, 'Manager');

INSERT INTO project_tasks (task_id, project_id, task_name, status, priority, assigned_to, due_date, description) VALUES (1001, 501, 'Setup DB', 'Completed', 1, 101, '2023-02-01', 'Initial setup of infrastructure');
INSERT INTO project_tasks (task_id, project_id, task_name, status, priority, assigned_to, due_date, description) VALUES (1002, 501, 'Data Migration', 'In Progress', 2, 101, '2023-05-01', 'Migrating legacy records');
INSERT INTO project_tasks (task_id, project_id, task_name, status, priority, assigned_to, due_date, description) VALUES (1003, 502, 'Security Audit', 'Pending', 1, 105, '2023-07-01', 'Comprehensive system review');
INSERT INTO project_tasks (task_id, project_id, task_name, status, priority, assigned_to, due_date, description) VALUES (1004, 503, 'Market Research', 'Pending', 3, 104, '2024-02-01', 'Researching Asian markets');
INSERT INTO project_tasks (task_id, project_id, task_name, status, priority, assigned_to, due_date, description) VALUES (1005, 503, 'Legal Review', 'Pending', 2, 104, '2024-03-01', 'Consulting legal team');

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_members ADD COLUMN joined_at TIMESTAMP;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN office_location VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE project_members ADD COLUMN termination_date TIMESTAMP;
ALTER TABLE users ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN technical_debt_level INTEGER;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_members ADD COLUMN supervisor_id INTEGER REFERENCES users(user_id);
ALTER TABLE users ADD COLUMN social_security_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN architecture_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN qa_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN working_hours_per_week INTEGER;
ALTER TABLE users ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_sponsor_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN has_parking_access BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN dependencies TEXT;
ALTER TABLE project_members ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE users ADD COLUMN birth_date DATE;
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE departments ADD COLUMN is_remote_enabled BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN tag_list TEXT;
ALTER TABLE project_members ADD COLUMN skill_set TEXT;
ALTER TABLE users ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN business_unit_head VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN milestone_marker BOOLEAN;
ALTER TABLE project_members ADD COLUMN performance_rating INTEGER;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(50);
ALTER TABLE departments ADD COLUMN fiscal_year_start INTEGER;
ALTER TABLE project_tasks ADD COLUMN error_count INTEGER;
ALTER TABLE project_members ADD COLUMN appraisal_date DATE;
ALTER TABLE users ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(50);
ALTER TABLE departments ADD COLUMN mailing_address TEXT;
ALTER TABLE project_tasks ADD COLUMN last_updated_by INTEGER;
ALTER TABLE project_members ADD COLUMN salary_grade INTEGER;
ALTER TABLE users ADD COLUMN hire_date DATE;
ALTER TABLE projects ADD COLUMN owner_group VARCHAR(100);
ALTER TABLE departments ADD COLUMN head_count_quota INTEGER;
ALTER TABLE project_tasks ADD COLUMN internal_visibility BOOLEAN;
ALTER TABLE project_members ADD COLUMN vacation_days_accrued INTEGER;