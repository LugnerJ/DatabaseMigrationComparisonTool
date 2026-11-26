DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_dependencies;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS read_only_analyst;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    preferences_data TEXT,
    department_code VARCHAR(10),
    security_level INTEGER DEFAULT 1,
    office_location VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    budget NUMERIC(15, 2),
    manager_id INTEGER REFERENCES users(user_id),
    status_code VARCHAR(20),
    priority_rating INTEGER,
    description_text TEXT,
    client_contact VARCHAR(100),
    is_template BOOLEAN DEFAULT FALSE,
    estimated_completion_date DATE,
    technical_lead_name VARCHAR(100)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    due_date DATE,
    assigned_user_id INTEGER REFERENCES users(user_id),
    status VARCHAR(50),
    complexity_score INTEGER,
    start_time TIMESTAMP,
    end_time TIMESTAMP,
    tags_list VARCHAR(500),
    estimated_hours NUMERIC(5, 1),
    notes_section TEXT
);

CREATE TABLE task_dependencies (
    dependency_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    predecessor_task_id INTEGER REFERENCES tasks(task_id),
    dependency_type VARCHAR(20),
    lag_days INTEGER DEFAULT 0,
    is_critical BOOLEAN DEFAULT FALSE,
    link_description VARCHAR(255)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    entity_name VARCHAR(50),
    action_performed VARCHAR(50),
    user_id INTEGER,
    timestamp_recorded TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    affected_row_id INTEGER,
    remote_ip_address VARCHAR(45),
    change_details TEXT,
    severity_level VARCHAR(20),
    request_id VARCHAR(50)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_description VARCHAR(100),
    joined_on DATE,
    is_lead BOOLEAN DEFAULT FALSE,
    access_token_reference VARCHAR(100),
    weekly_hours_allocation INTEGER,
    emergency_contact_number VARCHAR(20),
    billing_rate_modifier NUMERIC(3, 2),
    internal_notes TEXT
);

CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_dependencies TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_logs TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_manager;

GRANT SELECT ON users TO read_only_analyst;
GRANT SELECT ON projects TO read_only_analyst;
GRANT SELECT ON tasks TO read_only_analyst;
GRANT SELECT ON task_dependencies TO read_only_analyst;
GRANT SELECT ON audit_logs TO read_only_analyst;
GRANT SELECT ON project_assignments TO read_only_analyst;

ALTER TABLE users ALTER COLUMN username SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN complexity_score SET DEFAULT 1;
ALTER TABLE audit_logs ALTER COLUMN timestamp_recorded SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ALTER COLUMN joined_on SET DEFAULT CURRENT_DATE;

INSERT INTO users (username, email, department_code, office_location) VALUES ('admin_user', 'admin@corp.com', 'IT', 'HQ');
INSERT INTO projects (project_name, start_date, status_code) VALUES ('Migration Initiative', '2023-01-01', 'ACTIVE');
INSERT INTO tasks (project_id, title, status) VALUES (1, 'Initial Schema Design', 'IN_PROGRESS');
INSERT INTO audit_logs (entity_name, action_performed, severity_level) VALUES ('System', 'Initialization', 'INFO');

CREATE INDEX idx_user_name ON users(username);
CREATE INDEX idx_project_status ON projects(status_code);
CREATE INDEX idx_task_due_date ON tasks(due_date);
CREATE INDEX idx_log_timestamp ON audit_logs(timestamp_recorded);
CREATE INDEX idx_assignment_user ON project_assignments(user_id);
CREATE INDEX idx_dependency_task ON task_dependencies(task_id);
CREATE INDEX idx_user_email ON users(email);
CREATE INDEX idx_project_manager ON projects(manager_id);
CREATE INDEX idx_task_project ON tasks(project_id);
CREATE INDEX idx_audit_user ON audit_logs(user_id);
CREATE INDEX idx_project_assignments_proj ON project_assignments(project_id);
CREATE INDEX idx_task_status ON tasks(status);
CREATE INDEX idx_users_department ON users(department_code);
CREATE INDEX idx_projects_name ON projects(project_name);
CREATE INDEX idx_tasks_complexity ON tasks(complexity_score);
CREATE INDEX idx_audit_entity ON audit_logs(entity_name);
CREATE INDEX idx_assignment_role ON project_assignments(role_description);
CREATE INDEX idx_dependency_type ON task_dependencies(dependency_type);
CREATE INDEX idx_users_active ON users(is_active);
CREATE INDEX idx_tasks_assigned_user ON tasks(assigned_user_id)