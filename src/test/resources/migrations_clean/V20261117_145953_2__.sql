DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS department_stats;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget_code VARCHAR(50),
    established_date DATE,
    internal_rating SMALLINT
);

CREATE TABLE department_stats (
    stat_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    fiscal_year INTEGER,
    total_revenue NUMERIC(15, 2),
    headcount INTEGER,
    last_updated TIMESTAMP
);

CREATE TABLE user_profiles (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    bio TEXT
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    project_type VARCHAR(100)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role_name VARCHAR(50),
    assigned_date DATE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    priority INTEGER,
    deadline TIMESTAMP,
    status VARCHAR(50)
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO app_admin;
GRANT SELECT, INSERT, UPDATE ON department_stats TO app_admin;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO app_admin;
GRANT SELECT, INSERT, UPDATE ON projects TO app_admin;
GRANT SELECT, INSERT, UPDATE ON project_members TO app_admin;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_admin;

GRANT SELECT ON departments TO app_user;
GRANT SELECT ON department_stats TO app_user;
GRANT SELECT ON projects TO app_user;
GRANT SELECT ON project_tasks TO app_user;

INSERT INTO departments (dept_id, name, budget_code, established_date, internal_rating) VALUES (1, 'Engineering', 'ENG-001', '2010-01-01', 5);
INSERT INTO departments (dept_id, name, budget_code, established_date, internal_rating) VALUES (2, 'Marketing', 'MKT-002', '2012-05-15', 4);
INSERT INTO departments (dept_id, name, budget_code, established_date, internal_rating) VALUES (3, 'HR', 'HR-003', '2015-08-20', 3);

INSERT INTO department_stats (stat_id, dept_id, fiscal_year, total_revenue, headcount, last_updated) VALUES (1, 1, 2023, 500000.00, 50, CURRENT_TIMESTAMP);
INSERT INTO department_stats (stat_id, dept_id, fiscal_year, total_revenue, headcount, last_updated) VALUES (2, 2, 2023, 200000.00, 20, CURRENT_TIMESTAMP);
INSERT INTO department_stats (stat_id, dept_id, fiscal_year, total_revenue, headcount, last_updated) VALUES (3, 3, 2023, 50000.00, 10, CURRENT_TIMESTAMP);

INSERT INTO user_profiles (user_id, username, email, is_active, bio) VALUES (1, 'alice_dev', 'alice@company.com', TRUE, 'Senior Engineer');
INSERT INTO user_profiles (user_id, username, email, is_active, bio) VALUES (2, 'bob_mkt', 'bob@company.com', TRUE, 'Marketing Lead');
INSERT INTO user_profiles (user_id, username, email, is_active, bio) VALUES (3, 'charlie_hr', 'charlie@company.com', TRUE, 'HR Manager');

INSERT INTO projects (project_id, dept_id, project_name, start_date, end_date, project_type) VALUES (1, 1, 'Core Migration', '2024-01-01', '2024-12-31', 'Infrastructure');
INSERT INTO projects (project_id, dept_id, project_name, start_date, end_date, project_type) VALUES (2, 2, 'Brand Refresh', '2024-02-01', '2024-06-01', 'Advertising');

INSERT INTO project_members (member_id, project_id, user_id, role_name, assigned_date) VALUES (1, 1, 1, 'Lead', '2024-01-05');
INSERT INTO project_members (member_id, project_id, user_id, role_name, assigned_date) VALUES (2, 2, 2, 'Director', '2024-02-10');

INSERT INTO project_tasks (task_id, project_id, task_name, priority, deadline, status) VALUES (1, 1, 'Setup DB', 1, '2024-02-01 10:00:00', 'Done');
INSERT INTO project_tasks (task_id, project_id, task_name, priority, deadline, status) VALUES (2, 1, 'Refactor API', 2, '2024-05-01 12:00:00', 'In Progress');
INSERT INTO project_tasks (task_id, project_id, task_name, priority, deadline, status) VALUES (3, 2, 'Design Logo', 1, '2024-03-01 09:00:00', 'Pending');

ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN office_location VARCHAR(100);
ALTER TABLE departments ADD COLUMN status VARCHAR(20);
ALTER TABLE projects ADD COLUMN complexity_level INTEGER;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN employee_id VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN department_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN assigned_to INTEGER;
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE department_stats ADD COLUMN quarterly_bonus_pool NUMERIC(15, 2);
ALTER TABLE department_stats ADD COLUMN attrition_rate NUMERIC(5, 2);
ALTER TABLE department_stats ADD COLUMN remote_work_percentage NUMERIC(5, 2);
ALTER TABLE department_stats ADD COLUMN training_budget NUMERIC(15, 2);
ALTER TABLE department_stats ADD COLUMN office_sq_footage INTEGER;
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_approved_amount NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE project_members ADD COLUMN hours_per_week INTEGER;
ALTER TABLE project_members ADD COLUMN vacation_approval_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN certification_level VARCHAR(20);
ALTER TABLE project_members ADD COLUMN clearance_level INTEGER;
ALTER TABLE project_members ADD COLUMN internal_rank INTEGER;
ALTER TABLE user_profiles ADD COLUMN home_address TEXT;
ALTER TABLE user_profiles ADD COLUMN office_desk_number VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN language_preference VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN timezone VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN access_level_id INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN is_remote_first BOOLEAN;
ALTER TABLE departments ADD COLUMN project_management_methodology VARCHAR(50);