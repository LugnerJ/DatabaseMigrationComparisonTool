DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS system_users;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    role_level INTEGER DEFAULT 1,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    preferences_data TEXT,
    full_name VARCHAR(200),
    department_code VARCHAR(50)
);

CREATE TABLE company_departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(150) NOT NULL,
    office_location VARCHAR(100),
    budget_allocation NUMERIC(15, 2),
    manager_id INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_score INTEGER,
    owner_user_id INTEGER,
    description TEXT
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(200),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_notes TEXT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    milestone_id INTEGER REFERENCES project_milestones(milestone_id),
    task_description TEXT,
    assigned_to INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    task_priority VARCHAR(20)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_text TEXT,
    created_by INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES system_users(user_id),
    assigned_date DATE DEFAULT CURRENT_DATE,
    role_description VARCHAR(100)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    entity_name VARCHAR(100),
    entity_id INTEGER,
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    actor_id INTEGER
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON system_users TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON company_departments TO project_manager;

GRANT SELECT ON audit_logs TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;
GRANT SELECT ON projects TO data_analyst;

ALTER TABLE system_users ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE system_users ADD COLUMN phone_number VARCHAR(30);
ALTER TABLE system_users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE system_users ADD COLUMN office_building_id INTEGER;
ALTER TABLE system_users ADD COLUMN access_key_hash VARCHAR(512);

ALTER TABLE company_departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE company_departments ADD COLUMN head_of_department VARCHAR(150);
ALTER TABLE company_departments ADD COLUMN established_year INTEGER;
ALTER TABLE company_departments ADD COLUMN operating_hours_start TIME;
ALTER TABLE company_departments ADD COLUMN operating_hours_end TIME;

ALTER TABLE projects ADD COLUMN category_id INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(18, 2);
ALTER TABLE projects ADD COLUMN client_reference_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN version_number INTEGER;
ALTER TABLE projects ADD COLUMN confidential_status BOOLEAN;

ALTER TABLE project_milestones ADD COLUMN sequence_order INTEGER;
ALTER TABLE project_milestones ADD COLUMN dependencies_id_list VARCHAR(255);
ALTER TABLE project_milestones ADD COLUMN kpi_metric_value NUMERIC(10, 2);
ALTER TABLE project_milestones ADD COLUMN progress_percentage INTEGER;
ALTER TABLE project_milestones ADD COLUMN validation_status VARCHAR(50);

ALTER TABLE project_tasks ADD COLUMN due_timestamp TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN complexity_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN tags_string VARCHAR(1000);
ALTER TABLE project_tasks ADD COLUMN feedback_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN review_needed BOOLEAN;

INSERT INTO system_users (username, email, full_name) VALUES ('admin_user', 'admin@corp.com', 'System Administrator');
INSERT INTO company_departments (dept_name, office_location) VALUES ('Engineering', 'Building A');
INSERT INTO projects (project_name, status) VALUES ('Alpha Migration', 'In Progress');
INSERT INTO audit_logs (action_type, entity_name) VALUES ('INIT_DB', 'SystemInitialization');