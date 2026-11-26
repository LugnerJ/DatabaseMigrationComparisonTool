DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS user_projects;
DROP TABLE IF EXISTS project_details;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS user_accounts;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS service_app_admin;
DROP USER IF EXISTS data_analyst_user;

CREATE USER service_app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_location VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_accounts (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    account_status VARCHAR(50),
    last_login TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users_profiles (
    profile_id INTEGER PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES user_accounts(user_id),
    full_name VARCHAR(255),
    birth_date DATE,
    address_line1 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    phone_number VARCHAR(50),
    hobbies TEXT,
    bio TEXT
);

CREATE TABLE project_details (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    estimated_cost NUMERIC(15, 2),
    is_confidential BOOLEAN DEFAULT FALSE,
    project_type VARCHAR(100),
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE user_projects (
    assignment_id INTEGER PRIMARY KEY,
    user_id INTEGER REFERENCES user_accounts(user_id),
    project_id INTEGER REFERENCES project_details(project_id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES project_details(project_id),
    task_name VARCHAR(255),
    priority_level INTEGER,
    status VARCHAR(50),
    due_date TIMESTAMP,
    assigned_user_id INTEGER REFERENCES user_accounts(user_id)
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst_user;

INSERT INTO departments (dept_id, dept_name, dept_location, budget_allocation) VALUES (1, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_id, dept_name, dept_location, budget_allocation) VALUES (2, 'Marketing', 'San Francisco', 250000.00);
INSERT INTO departments (dept_id, dept_name, dept_location, budget_allocation) VALUES (3, 'HR', 'Chicago', 150000.00);
INSERT INTO departments (dept_id, dept_name, dept_location, budget_allocation) VALUES (4, 'Sales', 'Austin', 300000.00);
INSERT INTO departments (dept_id, dept_name, dept_location, budget_allocation) VALUES (5, 'Research', 'Boston', 600000.00);

INSERT INTO user_accounts (user_id, username, email, account_status) VALUES (101, 'alice_eng', 'alice@example.com', 'ACTIVE');
INSERT INTO user_accounts (user_id, username, email, account_status) VALUES (102, 'bob_mkt', 'bob@example.com', 'ACTIVE');
INSERT INTO user_accounts (user_id, username, email, account_status) VALUES (103, 'charlie_hr', 'charlie@example.com', 'ACTIVE');

INSERT INTO users_profiles (profile_id, user_id, full_name, city) VALUES (1, 101, 'Alice Smith', 'New York');
INSERT INTO users_profiles (profile_id, user_id, full_name, city) VALUES (2, 102, 'Bob Johnson', 'San Francisco');
INSERT INTO users_profiles (profile_id, user_id, full_name, city) VALUES (3, 103, 'Charlie Brown', 'Chicago');

INSERT INTO project_details (project_id, project_name, start_date, end_date, estimated_cost, dept_id) VALUES (5001, 'Cloud Migration', '2023-01-01', '2023-12-31', 100000.00, 1);
INSERT INTO project_details (project_id, project_name, start_date, end_date, estimated_cost, dept_id) VALUES (5002, 'Q4 Ad Campaign', '2023-09-01', '2023-11-30', 75000.00, 2);

INSERT INTO user_projects (assignment_id, user_id, project_id, role_description) VALUES (9001, 101, 5001, 'Lead Architect');
INSERT INTO user_projects (assignment_id, user_id, project_id, role_description) VALUES (9002, 102, 5002, 'Marketing Analyst');

INSERT INTO project_tasks (task_id, project_id, task_name, priority_level, status, assigned_user_id) VALUES (10001, 5001, 'Server Setup', 1, 'IN_PROGRESS', 101);
INSERT INTO project_tasks (task_id, project_id, task_name, priority_level, status, assigned_user_id) VALUES (10002, 5001, 'Database Refactor', 2, 'PENDING', 101);
INSERT INTO project_tasks (task_id, project_id, task_name, priority_level, status, assigned_user_id) VALUES (10003, 5002, 'Design Graphics', 1, 'COMPLETED', 102);

ALTER TABLE user_accounts ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE user_accounts ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE user_accounts ADD COLUMN temporary_token VARCHAR(255);
ALTER TABLE user_accounts ADD COLUMN password_hash VARCHAR(255);
ALTER TABLE user_accounts ADD COLUMN security_question VARCHAR(255);
ALTER TABLE user_accounts ADD COLUMN security_answer VARCHAR(255);
ALTER TABLE user_accounts ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE user_accounts ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE user_accounts ADD COLUMN is_premium BOOLEAN DEFAULT FALSE;
ALTER TABLE user_accounts ADD COLUMN profile_picture_url VARCHAR(500);

ALTER TABLE project_details ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE project_details ADD COLUMN project_lead_id INTEGER;
ALTER TABLE project_details ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE project_details ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE project_details ADD COLUMN technical_debt_index INTEGER;
ALTER TABLE project_details ADD COLUMN project_tags TEXT;
ALTER TABLE project_details ADD COLUMN compliance_level VARCHAR(20);
ALTER TABLE project_details ADD COLUMN audit_trail_id INTEGER;
ALTER TABLE project_details ADD COLUMN risk_score INTEGER;
ALTER TABLE project_details ADD COLUMN documentation_link VARCHAR(500);