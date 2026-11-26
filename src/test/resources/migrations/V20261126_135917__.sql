DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2),
    head_of_department VARCHAR(100),
    office_location VARCHAR(200)
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    department_id INTEGER REFERENCES departments(id)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER DEFAULT 0,
    manager_id INTEGER REFERENCES users(id),
    total_budget NUMERIC(15, 2),
    currency_code CHAR(3),
    client_name VARCHAR(255)
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role_in_project VARCHAR(50),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    hours_allocated INTEGER
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    completed_at TIMESTAMP WITH TIME ZONE,
    assignee_id INTEGER REFERENCES users(id),
    effort_hours INTEGER,
    is_urgent BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    user_id INTEGER REFERENCES users(id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_internal BOOLEAN DEFAULT FALSE,
    attachment_ref VARCHAR(255)
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id),
    project_id INTEGER REFERENCES projects(id),
    start_date DATE,
    end_date DATE,
    allocation_percentage INTEGER,
    department_id INTEGER REFERENCES departments(id)
);

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_app;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_app;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;

INSERT INTO departments (name, budget, head_of_department, office_location) VALUES ('Engineering', 500000.00, 'Alice Smith', 'Building A');
INSERT INTO departments (name, budget, head_of_department, office_location) VALUES ('Design', 250000.00, 'Bob Jones', 'Building B');
INSERT INTO departments (name, budget, head_of_department, office_location) VALUES ('HR', 100000.00, 'Charlie Brown', 'Building C');
INSERT INTO departments (name, budget, head_of_department, office_location) VALUES ('Marketing', 300000.00, 'Diana Prince', 'Building D');
INSERT INTO departments (name, budget, head_of_department, office_location) VALUES ('Finance', 400000.00, 'Edward Nigma', 'Building E');

INSERT INTO users (username, email, first_name, last_name, role, department_id) VALUES ('admin_user', 'admin@corp.com', 'Super', 'Admin', 'admin', 1);
INSERT INTO users (username, email, first_name, last_name, role, department_id) VALUES ('dev_user1', 'dev1@corp.com', 'John', 'Doe', 'developer', 1);
INSERT INTO users (username, email, first_name, last_name, role, department_id) VALUES ('dev_user2', 'dev2@corp.com', 'Jane', 'Smith', 'developer', 1);
INSERT INTO users (username, email, first_name, last_name, role, department_id) VALUES ('designer_user', 'des1@corp.com', 'Alice', 'White', 'designer', 2);
INSERT INTO users (username, email, first_name, last_name, role, department_id) VALUES ('hr_user', 'hr1@corp.com', 'Eve', 'Black', 'hr', 3);

INSERT INTO projects (title, description, start_date, end_date, status, manager_id, total_budget) VALUES ('Alpha Platform', 'Core system migration', '2023-01-01', '2024-01-01', 'active', 1, 100000.00);
INSERT INTO projects (title, description, start_date, end_date, status, manager_id, total_budget) VALUES ('Beta Mobile', 'Android and iOS app', '2023-06-01', '2024-06-01', 'planning', 1, 50000.00);

ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN version_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN phone_extension VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_cost NUMERIC(10, 2);
ALTER TABLE task_comments ADD COLUMN reaction_code INTEGER;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_members ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE project_members ADD COLUMN assigned_manager_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_role_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN remote_work BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE projects ADD COLUMN git_repository_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN iso_region_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN jira_ticket_id VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE project_members ADD COLUMN skill_tags TEXT[];
ALTER TABLE project_members ADD COLUMN annual_review_date DATE;
ALTER TABLE project_assignments ADD COLUMN internal_rate_card NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE users ADD COLUMN github_username VARCHAR(100);
ALTER TABLE projects ADD COLUMN stakeholders_list TEXT;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE departments ADD COLUMN head_assistant_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN floor_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN quality_assurance_status VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE task_comments ADD COLUMN device_info VARCHAR(255);
ALTER TABLE project_members ADD COLUMN team_name VARCHAR(100);
ALTER TABLE project_members ADD COLUMN reporting_line_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN weekly_max_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_access_granted BOOLEAN DEFAULT TRUE;