DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_metadata;
DROP TABLE IF EXISTS company_departments;
DROP USER IF EXISTS service_app_user;
DROP USER IF EXISTS report_viewer_user;

CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    internal_code VARCHAR(50) UNIQUE,
    head_of_department VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users_metadata (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES company_departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    profile_bio TEXT,
    preferences_theme VARCHAR(50),
    account_created_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    lead_user_id INTEGER REFERENCES users_metadata(user_id),
    start_date DATE NOT NULL,
    end_date DATE,
    priority_level INTEGER,
    project_status VARCHAR(50)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_user_id INTEGER REFERENCES users_metadata(user_id),
    task_title VARCHAR(500) NOT NULL,
    task_description TEXT,
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users_metadata(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_metadata(user_id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON company_departments TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON users_metadata TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO service_app_user;

GRANT SELECT ON company_departments TO report_viewer_user;
GRANT SELECT ON users_metadata TO report_viewer_user;
GRANT SELECT ON projects TO report_viewer_user;
GRANT SELECT ON tasks TO report_viewer_user;
GRANT SELECT ON task_comments TO report_viewer_user;
GRANT SELECT ON project_assignments TO report_viewer_user;

INSERT INTO company_departments (department_name, internal_code, head_of_department, budget_allocation) VALUES ('Engineering', 'ENG-001', 'Alice Smith', 500000.00);
INSERT INTO company_departments (department_name, internal_code, head_of_department, budget_allocation) VALUES ('Marketing', 'MKT-002', 'Bob Johnson', 250000.00);
INSERT INTO company_departments (department_name, internal_code, head_of_department, budget_allocation) VALUES ('Human Resources', 'HR-003', 'Charlie Brown', 100000.00);

INSERT INTO users_metadata (username, email, department_id, profile_bio) VALUES ('dev_user_1', 'dev1@company.com', 1, 'Senior Backend Developer');
INSERT INTO users_metadata (username, email, department_id, profile_bio) VALUES ('dev_user_2', 'dev2@company.com', 1, 'Frontend Developer');
INSERT INTO users_metadata (username, email, department_id, profile_bio) VALUES ('mkt_user_1', 'mkt1@company.com', 2, 'SEO Specialist');

INSERT INTO projects (project_name, lead_user_id, start_date, project_status) VALUES ('Database Migration', 1, '2023-10-01', 'IN_PROGRESS');
INSERT INTO projects (project_name, lead_user_id, start_date, project_status) VALUES ('Q4 Marketing Campaign', 3, '2023-10-15', 'PLANNED');

INSERT INTO tasks (project_id, assigned_user_id, task_title, task_description, estimated_hours) VALUES (1, 1, 'Clean Data', 'Run scripts to sanitize legacy data', 20);
INSERT INTO tasks (project_id, assigned_user_id, task_title, task_description, estimated_hours) VALUES (1, 2, 'Build API', 'Create endpoints for migration', 40);

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Starting cleaning process now.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Looks good, I will review after.');

INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (1, 2, 'Integration Specialist');

CREATE INDEX idx_tasks_project_id ON tasks(project_id);
CREATE INDEX idx_tasks_assigned_user ON tasks(assigned_user_id);
CREATE INDEX idx_projects_lead ON projects(lead_user_id);
CREATE INDEX idx_users_email ON users_metadata(email);
CREATE INDEX idx_comments_task ON task_comments(task_id);

ALTER TABLE users_metadata ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE users_metadata ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE tasks ADD COLUMN priority_value INTEGER;
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN location_region VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN is_read BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE company_departments ADD COLUMN is_remote BOOLEAN DEFAULT TRUE;
ALTER TABLE users_metadata ADD COLUMN hire_date DATE;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;