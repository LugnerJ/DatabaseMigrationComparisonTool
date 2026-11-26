DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS resources;
DROP TABLE IF EXISTS permissions_registry;
DROP TABLE IF EXISTS system_settings;
DROP TABLE IF EXISTS connection_logs;
DROP USER IF EXISTS app_admin_user;
DROP USER IF EXISTS app_readonly_user;

CREATE USER app_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_metadata (
    project_id SERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    budget NUMERIC(15, 2),
    priority_level INTEGER DEFAULT 1,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    internal_ref_code VARCHAR(100)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES project_metadata(project_id),
    assigned_to INTEGER REFERENCES user_profiles(user_id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    status VARCHAR(50) DEFAULT 'pending',
    estimated_hours INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    actor_id INTEGER,
    action_type VARCHAR(100),
    entity_name VARCHAR(100),
    occurred_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE team_members (
    team_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES project_metadata(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role_name VARCHAR(100),
    joined_at DATE DEFAULT CURRENT_DATE
);

CREATE TABLE resources (
    resource_id SERIAL PRIMARY KEY,
    name VARCHAR(255),
    type VARCHAR(100),
    location VARCHAR(255),
    capacity INTEGER
);

CREATE TABLE permissions_registry (
    perm_id SERIAL PRIMARY KEY,
    role_code VARCHAR(50),
    permission_name VARCHAR(100),
    access_level INTEGER
);

CREATE TABLE system_settings (
    setting_key VARCHAR(100) PRIMARY KEY,
    setting_value TEXT,
    modified_by VARCHAR(100)
);

CREATE TABLE connection_logs (
    conn_id SERIAL PRIMARY KEY,
    user_identifier VARCHAR(255),
    ip_address VARCHAR(45),
    session_start TIMESTAMP
);

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG-001'), ('Human Resources', 'HR-001'), ('Finance', 'FIN-001'), ('Research', 'RND-001'), ('Support', 'SPT-001');

INSERT INTO user_profiles (username, email, dept_id) VALUES ('admin_root', 'admin@corp.internal', 1), ('hr_manager', 'hr@corp.internal', 2), ('finance_lead', 'fin@corp.internal', 3), ('researcher_alpha', 'rnd@corp.internal', 4), ('support_rep', 'spt@corp.internal', 5);

INSERT INTO project_metadata (title, budget, internal_ref_code) VALUES ('Cloud Migration', 50000.00, 'REF-CLD-99'), ('Legacy Refactor', 25000.00, 'REF-LEG-01'), ('Market Analysis', 10000.00, 'REF-MKT-44'), ('Security Audit', 75000.00, 'REF-SEC-09'), ('Database Optimization', 15000.00, 'REF-DB-02');

INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Setup Instances', 'completed', 40), (1, 'Migrate Schema', 'in-progress', 80), (2, 'Refactor Auth', 'pending', 120), (3, 'Collect Data', 'completed', 20), (4, 'Patch Firewall', 'pending', 30);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_readonly_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin_user;

ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_metadata ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN last_login TIMESTAMP;
ALTER TABLE departments ADD COLUMN budget_cap NUMERIC(15, 2);
ALTER TABLE system_settings ADD COLUMN version_number INTEGER;
ALTER TABLE resources ADD COLUMN maintenance_date DATE;
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE connection_logs ADD COLUMN request_count INTEGER;
ALTER TABLE team_members ADD COLUMN availability_percent INTEGER;
ALTER TABLE permissions_registry ADD COLUMN description TEXT;

CREATE INDEX idx_task_status ON project_tasks(status);
CREATE INDEX idx_user_email ON user_profiles(email);
CREATE INDEX idx_project_ref ON project_metadata(internal_ref_code);
CREATE INDEX idx_audit_date ON audit_logs(occurred_at);
CREATE INDEX idx_dept_code ON departments(code);
CREATE INDEX idx_res_type ON resources(type);
CREATE INDEX idx_perm_role ON permissions_registry(role_code);
CREATE INDEX idx_conn_user ON connection_logs(user_identifier);
CREATE INDEX idx_team_proj ON team_members(project_id);
CREATE INDEX idx_sys_key ON system_settings(setting_key);

COMMIT;