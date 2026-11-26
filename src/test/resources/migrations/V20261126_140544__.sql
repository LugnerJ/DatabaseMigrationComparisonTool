DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_phases;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS project_viewer_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role_level INTEGER DEFAULT 1
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name TEXT NOT NULL UNIQUE,
    location_code INTEGER NOT NULL,
    budget_allocation NUMERIC(15, 2) DEFAULT 0.00
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    start_date DATE NOT NULL,
    estimated_end_date DATE,
    priority_level INTEGER DEFAULT 5,
    project_metadata TEXT
);

CREATE TABLE project_phases (
    phase_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    phase_name TEXT NOT NULL,
    phase_order INTEGER NOT NULL,
    duration_days INTEGER
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_role TEXT,
    hours_allocated INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    phase_id INTEGER REFERENCES project_phases(phase_id),
    task_description TEXT,
    is_completed BOOLEAN DEFAULT FALSE,
    assigned_user_id INTEGER REFERENCES users(user_id),
    priority_weight INTEGER
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_viewer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_phases TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;
GRANT SELECT ON users TO project_viewer_user;
GRANT SELECT ON departments TO project_viewer_user;
GRANT SELECT ON projects TO project_viewer_user;
GRANT SELECT ON project_phases TO project_viewer_user;
GRANT SELECT ON project_members TO project_viewer_user;
GRANT SELECT ON project_tasks TO project_viewer_user;

ALTER TABLE projects ADD COLUMN status_code TEXT;
ALTER TABLE projects ADD COLUMN last_modified TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN audit_log TEXT;
ALTER TABLE projects ADD COLUMN reference_number TEXT;
ALTER TABLE users ADD COLUMN department_id INTEGER;
ALTER TABLE users ADD COLUMN phone_number TEXT;
ALTER TABLE users ADD COLUMN address_line_one TEXT;
ALTER TABLE users ADD COLUMN zip_code TEXT;
ALTER TABLE departments ADD COLUMN regional_head_id INTEGER;
ALTER TABLE departments ADD COLUMN internal_code TEXT;
ALTER TABLE project_tasks ADD COLUMN due_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;

INSERT INTO departments (dept_name, location_code, budget_allocation) VALUES ('Engineering', 101, 500000.00);
INSERT INTO departments (dept_name, location_code, budget_allocation) VALUES ('Human Resources', 102, 100000.00);
INSERT INTO users (username, email, department_id) VALUES ('admin_user', 'admin@company.com', 1);
INSERT INTO users (username, email, department_id) VALUES ('dev_user', 'dev@company.com', 1);
INSERT INTO projects (project_name, dept_id, start_date) VALUES ('Core System Upgrade', 1, '2023-01-01');
INSERT INTO project_phases (project_id, phase_name, phase_order) VALUES (1, 'Requirement Analysis', 1);
INSERT INTO project_tasks (phase_id, task_description, priority_weight) VALUES (1, 'Design Database Schema', 10);
INSERT INTO project_tasks (phase_id, task_description, priority_weight) VALUES (1, 'Review Requirements', 5);
INSERT INTO project_tasks (phase_id, task_description, priority_weight) VALUES (1, 'Setup CI/CD', 8);
INSERT INTO project_tasks (phase_id, task_description, priority_weight) VALUES (1, 'Documentation', 2);
INSERT INTO project_tasks (phase_id, task_description, priority_weight) VALUES (1, 'Security Review', 9);
INSERT INTO project_tasks (phase_id, task_description, priority_weight) VALUES (1, 'Performance Baseline', 7);
INSERT INTO project_tasks (phase_id, task_description, priority_weight) VALUES (1, 'Stakeholder Meeting', 4);
INSERT INTO project_tasks (phase_id, task_description, priority_weight) VALUES (1, 'Environment Config', 6);
INSERT INTO project_tasks (phase_id, task_description, priority_weight) VALUES (1, 'Data Migration Plan', 3);
INSERT INTO project_tasks (phase_id, task_description, priority_weight) VALUES (1, 'Risk Assessment', 8);
INSERT INTO project_tasks (phase_id, task_description, priority_weight) VALUES (1, 'Quality Assurance', 9);
INSERT INTO project_tasks (phase_id, task_description, priority_weight) VALUES (1, 'Final Approval', 10);
INSERT INTO project_tasks (phase_id, task_description, priority_weight) VALUES (1, 'Rollout Plan', 5);
INSERT INTO project_tasks (phase_id, task_description, priority_weight) VALUES (1, 'Backout Strategy', 6);
INSERT INTO project_tasks (phase_id, task_description, priority_weight) VALUES (1, 'User Training', 4);
INSERT INTO project_tasks (phase_id, task_description, priority_weight) VALUES (1, 'Manual Creation', 2);
INSERT INTO project_tasks (phase_id, task_description, priority_weight) VALUES (1, 'API Documentation', 7);
INSERT INTO project_tasks (phase_id, task_description, priority_weight) VALUES (1, 'System Test', 9);
INSERT INTO project_tasks (phase_id, task_description, priority_weight) VALUES (1, 'Code Review', 8);