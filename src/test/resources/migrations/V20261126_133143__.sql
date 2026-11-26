DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS application_service;
DROP USER IF EXISTS reporting_manager;

CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1,
    last_login TIMESTAMP,
    user_profile_data TEXT
);

CREATE TABLE company_departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(150) NOT NULL,
    manager_id INTEGER REFERENCES system_users(user_id),
    budget_allocation NUMERIC(15, 2),
    location_code VARCHAR(10)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_title VARCHAR(200) NOT NULL,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    dept_id INTEGER REFERENCES company_departments(dept_id),
    status VARCHAR(50) DEFAULT 'planned',
    priority_rating INTEGER DEFAULT 5
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(255),
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES system_users(user_id),
    role_description TEXT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_user_id INTEGER REFERENCES system_users(user_id),
    task_description TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    deadline TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES system_users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    dept_id INTEGER REFERENCES company_departments(dept_id),
    assignment_date DATE DEFAULT CURRENT_DATE,
    assignment_notes TEXT
);

CREATE USER application_service WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO application_service;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_manager;

INSERT INTO system_users (username, email) VALUES ('admin_root', 'admin@enterprise.local');
INSERT INTO company_departments (dept_name, budget_allocation) VALUES ('Engineering', 500000.00);
INSERT INTO company_departments (dept_name, budget_allocation) VALUES ('Marketing', 250000.00);
INSERT INTO company_departments (dept_name, budget_allocation) VALUES ('Sales', 300000.00);
INSERT INTO projects (project_title, status) VALUES ('Cloud Migration', 'in_progress');
INSERT INTO projects (project_title, status) VALUES ('Data Pipeline', 'planned');
INSERT INTO projects (project_title, status) VALUES ('Security Audit', 'active');
INSERT INTO projects (project_title, status) VALUES ('Customer Portal', 'delayed');
INSERT INTO project_milestones (project_id, milestone_name) VALUES (1, 'Phase One Architecture');
INSERT INTO project_milestones (project_id, milestone_name) VALUES (1, 'Initial Deployment');
INSERT INTO project_tasks (project_id, task_description) VALUES (1, 'Set up base VPC');
INSERT INTO project_tasks (project_id, task_description) VALUES (1, 'Configure security groups');
INSERT INTO project_tasks (project_id, task_description) VALUES (2, 'Extract transform load jobs');
INSERT INTO project_tasks (project_id, task_description) VALUES (3, 'Patch management');
INSERT INTO project_tasks (project_id, task_description) VALUES (4, 'Frontend UI overhaul');
INSERT INTO task_comments (task_id, comment_text) VALUES (1, 'Initial setup is complete');
INSERT INTO task_comments (task_id, comment_text) VALUES (2, 'Reviewing ingress rules');
INSERT INTO project_members (project_id, user_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, dept_id) VALUES (1, 1);
INSERT INTO project_assignments (project_id, dept_id) VALUES (2, 1);
INSERT INTO project_assignments (project_id, dept_id) VALUES (3, 1);
INSERT INTO project_assignments (project_id, dept_id) VALUES (4, 2);

ALTER TABLE projects ADD COLUMN priority_label TEXT;
ALTER TABLE projects ADD COLUMN cost_center_id INTEGER;
ALTER TABLE system_users ADD COLUMN employee_id VARCHAR(50);
ALTER TABLE system_users ADD COLUMN department_id INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_level INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN head_of_department VARCHAR(100);
ALTER TABLE project_milestones ADD COLUMN effort_estimate INTEGER;
ALTER TABLE project_members ADD COLUMN joined_at DATE;
ALTER TABLE project_assignments ADD COLUMN approved_by_user_id INTEGER;

INSERT INTO system_users (username, email) VALUES ('dev_user_01', 'dev01@company.local');
INSERT INTO system_users (username, email) VALUES ('dev_user_02', 'dev02@company.local');
INSERT INTO system_users (username, email) VALUES ('pm_user_01', 'pm01@company.local');
INSERT INTO project_members (project_id, user_id, role_description) VALUES (1, 2, 'Backend Developer');
INSERT INTO project_members (project_id, user_id, role_description) VALUES (2, 3, 'Data Engineer');
INSERT INTO task_comments (task_id, comment_text) VALUES (3, 'Pipeline testing in staging');
INSERT INTO project_tasks (project_id, task_description) VALUES (2, 'Optimize query execution');
INSERT INTO project_milestones (project_id, milestone_name, effort_estimate) VALUES (2, 'Database Optimization', 40);
INSERT INTO projects (project_title, status, priority_rating) VALUES ('Legacy Sunset', 'on_hold', 1);
INSERT INTO company_departments (dept_name, budget_allocation) VALUES ('R&D', 1000000.00);
INSERT INTO project_tasks (project_id, task_description, estimated_hours) VALUES (5, 'Cleanup unused instances', 16);
INSERT INTO project_members (project_id, user_id, role_description) VALUES (5, 4, 'Infrastructure Specialist');