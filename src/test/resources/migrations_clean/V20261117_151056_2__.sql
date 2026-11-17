DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_metadata;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_log;
DROP USER IF EXISTS report_generator;
DROP USER IF EXISTS app_administrator;

CREATE USER report_generator WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_administrator WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget_code VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_profiles (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary_grade INTEGER,
    department_id INTEGER REFERENCES departments(id)
);

CREATE TABLE users_metadata (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employee_profiles(id),
    last_login TIMESTAMP WITH TIME ZONE,
    login_count INTEGER DEFAULT 0,
    security_clearance_level INTEGER,
    mfa_enabled BOOLEAN DEFAULT FALSE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_rank INTEGER
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255),
    due_date DATE,
    estimated_hours NUMERIC(10, 2),
    assigned_to INTEGER REFERENCES employee_profiles(id)
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employee_profiles(id),
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employee_profiles(id),
    role_description VARCHAR(255),
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    event_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    user_identity VARCHAR(100)
);

INSERT INTO departments (name, budget_code) VALUES ('Engineering', 'ENG-101');
INSERT INTO departments (name, budget_code) VALUES ('Marketing', 'MKT-202');
INSERT INTO departments (name, budget_code) VALUES ('Human Resources', 'HR-303');
INSERT INTO employee_profiles (first_name, last_name, email, hire_date, salary_grade) VALUES ('Alice', 'Smith', 'alice@company.com', '2020-01-15', 5);
INSERT INTO employee_profiles (first_name, last_name, email, hire_date, salary_grade) VALUES ('Bob', 'Jones', 'bob@company.com', '2021-03-22', 4);
INSERT INTO employee_profiles (first_name, last_name, email, hire_date, salary_grade) VALUES ('Charlie', 'Brown', 'charlie@company.com', '2019-11-05', 6);
INSERT INTO projects (project_name, status, priority_rank) VALUES ('Cloud Migration', 'In Progress', 1);
INSERT INTO projects (project_name, status, priority_rank) VALUES ('New Website', 'Planning', 2);
INSERT INTO projects (project_name, status, priority_rank) VALUES ('Internal Audit', 'Review', 3);
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Initial Setup');
INSERT INTO project_tasks (project_id, task_name) VALUES (2, 'Design Phase');
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Initial phase started', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Clarification needed', 2);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (2, 'Design mockups finished', 3);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_generator;
GRANT SELECT, INSERT, UPDATE ON projects, project_tasks, task_comments TO app_administrator;

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN modified_by VARCHAR(100);
ALTER TABLE employee_profiles ADD COLUMN internal_phone VARCHAR(20);
ALTER TABLE employee_profiles ADD COLUMN remote_work_status BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN regional_office VARCHAR(100);
ALTER TABLE audit_log ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE audit_log ADD COLUMN module_name VARCHAR(100);

INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Project Manager');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Developer');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 3, 'Designer');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 1, 'Architect');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (3, 2, 'Analyst');
INSERT INTO users_metadata (employee_id, login_count, security_clearance_level) VALUES (1, 50, 5);
INSERT INTO users_metadata (employee_id, login_count, security_clearance_level) VALUES (2, 120, 2);
INSERT INTO users_metadata (employee_id, login_count, security_clearance_level) VALUES (3, 85, 4);
INSERT INTO audit_log (event_type, severity_level, module_name) VALUES ('LOGIN', 'INFO', 'AUTH');
INSERT INTO audit_log (event_type, severity_level, module_name) VALUES ('DATA_CHANGE', 'WARN', 'PROJECTS');
INSERT INTO audit_log (event_type, severity_level, module_name) VALUES ('PERMISSION_GRANT', 'CRITICAL', 'ADMIN');

GRANT SELECT, INSERT ON audit_log TO app_administrator;
GRANT SELECT ON audit_log TO report_generator;