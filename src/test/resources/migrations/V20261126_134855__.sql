DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS profiles;
DROP TABLE IF EXISTS system_logs;
DROP TABLE IF EXISTS audit_trails;
DROP TABLE IF EXISTS employee_records;
DROP TABLE IF EXISTS department_hierarchy;
DROP TABLE IF EXISTS system_configurations;
DROP TABLE IF EXISTS access_control_lists;
DROP TABLE IF EXISTS resource_usage;
DROP TABLE IF EXISTS backup_history;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_level INTEGER DEFAULT 1,
    last_login TIMESTAMP
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 0
);
CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(id),
    profile_id INTEGER NOT NULL REFERENCES profiles(id),
    role_title VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES profiles(id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(id),
    author_id INTEGER NOT NULL REFERENCES profiles(id),
    content TEXT NOT NULL,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    log_level VARCHAR(20),
    log_message TEXT,
    recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE audit_trails (
    audit_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    record_id INTEGER,
    action_type VARCHAR(20),
    changed_by VARCHAR(100),
    change_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employee_records (
    emp_id SERIAL PRIMARY KEY,
    full_name VARCHAR(250),
    hire_date DATE,
    department_code VARCHAR(10),
    salary_grade INTEGER,
    is_fulltime BOOLEAN
);
CREATE TABLE department_hierarchy (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(150),
    parent_dept_id INTEGER,
    manager_id INTEGER
);
CREATE TABLE system_configurations (
    config_key VARCHAR(100) PRIMARY KEY,
    config_value VARCHAR(500),
    updated_by VARCHAR(100)
);
CREATE TABLE access_control_lists (
    acl_id SERIAL PRIMARY KEY,
    user_name VARCHAR(100),
    resource_path VARCHAR(255),
    read_access BOOLEAN,
    write_access BOOLEAN,
    execute_access BOOLEAN
);
CREATE TABLE resource_usage (
    usage_id SERIAL PRIMARY KEY,
    cpu_usage_pct INTEGER,
    memory_usage_pct INTEGER,
    disk_io_reads INTEGER,
    disk_io_writes INTEGER,
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE backup_history (
    backup_id SERIAL PRIMARY KEY,
    backup_path VARCHAR(500),
    start_time TIMESTAMP,
    end_time TIMESTAMP,
    status VARCHAR(50),
    bytes_transferred BIGINT
);
ALTER TABLE profiles ADD COLUMN last_ip_address VARCHAR(45);
ALTER TABLE projects ADD COLUMN region_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE employee_records ADD COLUMN job_title VARCHAR(100);
ALTER TABLE system_logs ADD COLUMN source_module VARCHAR(100);
ALTER TABLE backup_history ADD COLUMN compression_ratio REAL;
GRANT SELECT ON profiles TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT ON system_logs TO analyst_user;
GRANT SELECT ON audit_trails TO analyst_user;
GRANT SELECT, INSERT ON system_configurations TO manager_user;
GRANT SELECT ON department_hierarchy TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON employee_records TO manager_user;
GRANT ALL PRIVILEGES ON TABLE task_comments TO manager_user;
GRANT ALL PRIVILEGES ON TABLE project_members TO manager_user;
GRANT ALL PRIVILEGES ON TABLE access_control_lists TO manager_user;
REVOKE ALL PRIVILEGES ON TABLE resource_usage FROM analyst_user;
GRANT SELECT ON resource_usage TO manager_user;
GRANT SELECT ON backup_history TO manager_user;
ALTER TABLE profiles ALTER COLUMN username SET NOT NULL;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'pending';
ALTER TABLE project_tasks ALTER COLUMN assigned_to SET DEFAULT 0;
ALTER TABLE system_logs ALTER COLUMN log_level SET DEFAULT 'INFO';
ALTER TABLE access_control_lists ALTER COLUMN read_access SET DEFAULT FALSE;
ALTER TABLE access_control_lists ALTER COLUMN write_access SET DEFAULT FALSE;
ALTER TABLE access_control_lists ALTER COLUMN execute_access SET DEFAULT FALSE;
ALTER TABLE backup_history ALTER COLUMN status SET DEFAULT 'running';
ALTER TABLE employee_records ALTER COLUMN is_fulltime SET DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(3) DEFAULT 'USD';
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE profiles ADD COLUMN bio TEXT;
ALTER TABLE profiles ADD COLUMN preferences_json TEXT;
ALTER TABLE task_comments ADD COLUMN is_edited BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_trails ADD COLUMN old_value TEXT;
ALTER TABLE audit_trails ADD COLUMN new_value TEXT;
ALTER TABLE department_hierarchy ADD COLUMN location_city VARCHAR(100);
ALTER TABLE system_configurations ADD COLUMN description TEXT;
ALTER TABLE resource_usage ADD COLUMN active_connections INTEGER;
ALTER TABLE backup_history ADD COLUMN retry_count INTEGER DEFAULT 0;
INSERT INTO system_configurations (config_key, config_value, updated_by) VALUES ('max_connections', '100', 'admin');
INSERT INTO system_configurations (config_key, config_value, updated_by) VALUES ('session_timeout', '3600', 'admin');
INSERT INTO system_configurations (config_key, config_value, updated_by) VALUES ('maintenance_mode', 'false', 'admin');
INSERT INTO system_configurations (config_key, config_value, updated_by) VALUES ('default_locale', 'en_US', 'admin');
INSERT INTO system_configurations (config_key, config_value, updated_by) VALUES ('api_rate_limit', '1000', 'admin');