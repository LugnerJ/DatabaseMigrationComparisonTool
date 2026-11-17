DROP TABLE IF EXISTS project_logs;
DROP TABLE IF EXISTS audit_trails;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    priority SMALLINT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_assignments (
    task_id INTEGER REFERENCES tasks(id),
    employee_id INTEGER REFERENCES employees(id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (task_id, employee_id)
);

CREATE TABLE audit_trails (
    id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(20),
    changed_by VARCHAR(100),
    change_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE TABLE project_logs (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    event_message TEXT,
    severity_level VARCHAR(20),
    recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON audit_trails TO analyst_user;

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON task_assignments TO manager_user;
GRANT SELECT ON audit_trails TO manager_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE employees ADD COLUMN internal_rank INTEGER;
ALTER TABLE employees ADD COLUMN updated_at TIMESTAMP;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN is_active BOOLEAN;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours NUMERIC(10, 2);
ALTER TABLE tasks ADD COLUMN actual_hours NUMERIC(10, 2);
ALTER TABLE tasks ADD COLUMN status_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN notes TEXT;
ALTER TABLE audit_trails ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_trails ADD COLUMN user_agent TEXT;
ALTER TABLE audit_trails ADD COLUMN session_id VARCHAR(100);
ALTER TABLE audit_trails ADD COLUMN module_name VARCHAR(100);
ALTER TABLE audit_trails ADD COLUMN correlation_id UUID;
ALTER TABLE departments ADD COLUMN location_city VARCHAR(100);
ALTER TABLE departments ADD COLUMN office_floor INTEGER;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN head_employee_id INTEGER;
ALTER TABLE project_logs ADD COLUMN duration_ms INTEGER;
ALTER TABLE project_logs ADD COLUMN trace_id VARCHAR(100);
ALTER TABLE project_logs ADD COLUMN system_component VARCHAR(100);
ALTER TABLE project_logs ADD COLUMN payload TEXT;
ALTER TABLE project_logs ADD COLUMN is_resolved BOOLEAN;
ALTER TABLE project_logs ADD COLUMN severity_code INTEGER;
ALTER TABLE project_logs ADD COLUMN retry_count INTEGER;
ALTER TABLE project_logs ADD COLUMN node_id VARCHAR(50);
ALTER TABLE project_logs ADD COLUMN environment VARCHAR(50);
ALTER TABLE project_logs ADD COLUMN application_version VARCHAR(20);
ALTER TABLE project_logs ADD COLUMN client_ip VARCHAR(45);
ALTER TABLE project_logs ADD COLUMN error_code VARCHAR(50);
ALTER TABLE project_logs ADD COLUMN developer_contact VARCHAR(100);
ALTER TABLE project_logs ADD COLUMN auto_resolve_date TIMESTAMP;
ALTER TABLE project_logs ADD COLUMN audit_link_id INTEGER;
ALTER TABLE project_logs ADD COLUMN priority_tag VARCHAR(20);
ALTER TABLE project_logs ADD COLUMN tag_category VARCHAR(50);
ALTER TABLE project_logs ADD COLUMN archive_flag BOOLEAN;
ALTER TABLE project_logs ADD COLUMN log_retention_days INTEGER;
ALTER TABLE project_logs ADD COLUMN owner_team VARCHAR(100);
ALTER TABLE project_logs ADD COLUMN source_file VARCHAR(255);
ALTER TABLE project_logs ADD COLUMN line_number INTEGER;
ALTER TABLE project_logs ADD COLUMN execution_time_ns BIGINT;
ALTER TABLE project_logs ADD COLUMN database_connection_string TEXT;
ALTER TABLE project_logs ADD COLUMN transaction_id BIGINT;
ALTER TABLE project_logs ADD COLUMN isolation_level VARCHAR(50);
ALTER TABLE project_logs ADD COLUMN database_server_name VARCHAR(100);
ALTER TABLE project_logs ADD COLUMN replica_id VARCHAR(50);
ALTER TABLE project_logs ADD COLUMN partition_key VARCHAR(100);
ALTER TABLE project_logs ADD COLUMN shard_id INTEGER;
ALTER TABLE project_logs ADD COLUMN request_type VARCHAR(50);
ALTER TABLE project_logs ADD COLUMN authentication_method VARCHAR(50);
ALTER TABLE project_logs ADD COLUMN authorization_scope VARCHAR(255);
ALTER TABLE project_logs ADD COLUMN encryption_algorithm VARCHAR(50);
ALTER TABLE project_logs ADD COLUMN compression_enabled BOOLEAN;
ALTER TABLE project_logs ADD COLUMN cache_hit_ratio NUMERIC(5, 2);
ALTER TABLE project_logs ADD COLUMN queue_size INTEGER;
ALTER TABLE project_logs ADD COLUMN wait_time_ms INTEGER;
ALTER TABLE project_logs ADD COLUMN retry_policy_name VARCHAR(100)