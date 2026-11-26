DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS company_meta;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS employee_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    region_code INTEGER DEFAULT 1,
    floor_number INTEGER
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    job_title VARCHAR(100),
    is_manager BOOLEAN DEFAULT FALSE,
    years_of_experience INTEGER DEFAULT 0
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    manager_id INTEGER REFERENCES employees(id),
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    budget_allocated INTEGER
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER DEFAULT 0
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_body TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description TEXT,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);
CREATE TABLE company_meta (
    id SERIAL PRIMARY KEY,
    config_key VARCHAR(100) UNIQUE NOT NULL,
    config_value TEXT,
    last_modified TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER employee_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;
GRANT SELECT ON departments TO employee_user;
GRANT SELECT ON employees TO employee_user;
GRANT SELECT ON projects TO employee_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO employee_user;
GRANT SELECT, INSERT ON task_comments TO employee_user;
GRANT SELECT ON project_assignments TO employee_user;
ALTER TABLE departments ADD COLUMN internal_notes TEXT;
ALTER TABLE departments ADD COLUMN office_building_id INTEGER;
ALTER TABLE departments ADD COLUMN sync_token UUID;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN profile_picture_url TEXT;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN audit_log_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN archive_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN last_synced_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE company_meta ADD COLUMN environment_name VARCHAR(50);
ALTER TABLE company_meta ADD COLUMN host_name VARCHAR(100);
ALTER TABLE company_meta ADD COLUMN secret_key_hash VARCHAR(255);
INSERT INTO departments (name, code, budget, floor_number) VALUES ('Engineering', 'ENG', 500000.00, 3);
INSERT INTO departments (name, code, budget, floor_number) VALUES ('Marketing', 'MKT', 250000.00, 2);
INSERT INTO employees (department_id, first_name, last_name, email, job_title, is_manager) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 'CTO', TRUE);
INSERT INTO employees (department_id, first_name, last_name, email, job_title) VALUES (1, 'Bob', 'Jones', 'bob@company.com', 'Developer');
INSERT INTO projects (department_id, manager_id, name, status, budget_allocated) VALUES (1, 1, 'Cloud Migration', 'in-progress', 100000);
INSERT INTO project_tasks (project_id, assigned_to, title, estimated_hours) VALUES (1, 2, 'Setup Infrastructure', 40);
INSERT INTO company_meta (config_key, config_value) VALUES ('max_employees', '500');
INSERT INTO company_meta (config_key, config_value) VALUES ('system_theme', 'dark');
INSERT INTO company_meta (config_key, config_value) VALUES ('maintenance_mode', 'false');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (1, 1, 'Please ensure high availability settings are enabled.');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Lead Backend Engineer');
INSERT INTO company_meta (config_key, config_value) VALUES ('version_major', '2');
INSERT INTO company_meta (config_key, config_value) VALUES ('version_minor', '5');
INSERT INTO company_meta (config_key, config_value) VALUES ('version_patch', '0');
INSERT INTO company_meta (config_key, config_value) VALUES ('api_timeout_seconds', '30');
INSERT INTO company_meta (config_key, config_value) VALUES ('enable_analytics', 'true');
INSERT INTO company_meta (config_key, config_value) VALUES ('max_login_attempts', '5');
INSERT INTO company_meta (config_key, config_value) VALUES ('session_duration_minutes', '60');
INSERT INTO company_meta (config_key, config_value) VALUES ('log_level', 'info');
INSERT INTO company_meta (config_key, config_value) VALUES ('default_language', 'en-US');
INSERT INTO company_meta (config_key, config_value) VALUES ('timezone', 'UTC');