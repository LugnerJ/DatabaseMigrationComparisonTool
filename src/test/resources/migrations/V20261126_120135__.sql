DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(255),
    department_code VARCHAR(10) UNIQUE,
    headcount INTEGER DEFAULT 0
);
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    department_id INTEGER REFERENCES departments(department_id),
    is_admin BOOLEAN DEFAULT FALSE,
    last_login TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    phone_number VARCHAR(20),
    job_title VARCHAR(100),
    status VARCHAR(20)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    description TEXT,
    priority INTEGER DEFAULT 1,
    department_id INTEGER REFERENCES departments(department_id),
    created_by INTEGER REFERENCES users(user_id),
    version_number INTEGER DEFAULT 1,
    is_public BOOLEAN DEFAULT FALSE,
    target_market VARCHAR(100),
    tags TEXT
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    weekly_hours INTEGER,
    access_level VARCHAR(20)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    due_date DATE,
    priority VARCHAR(20),
    progress INTEGER DEFAULT 0,
    is_completed BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    estimated_hours NUMERIC(5, 2),
    actual_hours NUMERIC(5, 2),
    category VARCHAR(50),
    milestone_id INTEGER
);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;
INSERT INTO departments (name, location, budget, department_code) VALUES ('Engineering', 'New York', 500000.00, 'ENG');
INSERT INTO departments (name, location, budget, department_code) VALUES ('Sales', 'London', 250000.00, 'SLS');
INSERT INTO users (username, email, first_name, last_name, department_id, is_admin) VALUES ('admin_user', 'admin@company.com', 'System', 'Admin', 1, TRUE);
INSERT INTO users (username, email, first_name, last_name, department_id, is_admin) VALUES ('john_doe', 'john@company.com', 'John', 'Doe', 1, FALSE);
INSERT INTO projects (project_name, status, budget, department_id, created_by) VALUES ('Cloud Migration', 'Active', 100000.00, 1, 1);
INSERT INTO projects (project_name, status, budget, department_id, created_by) VALUES ('Q4 Sales Drive', 'Planned', 50000.00, 2, 1);
INSERT INTO project_members (project_id, user_id, role, access_level) VALUES (1, 2, 'Lead Developer', 'Full');
INSERT INTO project_tasks (project_id, assigned_to, task_name, due_date, priority) VALUES (1, 2, 'Setup Infrastructure', '2023-12-31', 'High');
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE users ADD COLUMN profile_picture_url TEXT;
ALTER TABLE users ADD COLUMN preferences_theme VARCHAR(20);
ALTER TABLE users ADD COLUMN mailing_address TEXT;
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE users ADD COLUMN hire_date DATE;
ALTER TABLE users ADD COLUMN termination_date DATE;
ALTER TABLE users ADD COLUMN internal_rank INTEGER;
ALTER TABLE users ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN kpi_goal NUMERIC(10, 2);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(10);
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN;
ALTER TABLE projects ADD COLUMN client_contact_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_contact_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_logo_path TEXT;
ALTER TABLE projects ADD COLUMN archieved_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN data_classification VARCHAR(50);
ALTER TABLE projects ADD COLUMN server_cluster_id INTEGER;
ALTER TABLE projects ADD COLUMN audit_trail_log TEXT;
ALTER TABLE project_tasks ADD COLUMN subtask_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN verification_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN feedback_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN reviewer_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_graph_data TEXT;
ALTER TABLE project_tasks ADD COLUMN automated_test_result BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN git_commit_hash VARCHAR(40);