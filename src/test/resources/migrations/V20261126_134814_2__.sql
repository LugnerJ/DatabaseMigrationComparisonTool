DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_metadata;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS dev_team;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER dev_team WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(15, 2),
    department_code VARCHAR(10)
);
CREATE TABLE users_metadata (
    metadata_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    theme_preference VARCHAR(50),
    login_count INTEGER DEFAULT 0,
    last_login_ip VARCHAR(45)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(employee_id)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    author_id INTEGER REFERENCES employees(employee_id)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    joined_at DATE DEFAULT CURRENT_DATE
);
INSERT INTO employees (employee_id, first_name, last_name, email, salary, department_code) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 85000.00, 'ENG');
INSERT INTO employees (employee_id, first_name, last_name, email, salary, department_code) VALUES (2, 'Bob', 'Johnson', 'bob@company.com', 92000.00, 'MGT');
INSERT INTO projects (project_name, start_date, end_date, budget, status) VALUES ('Cloud Migration', '2024-01-01', '2024-12-31', 500000.00, 'IN_PROGRESS');
INSERT INTO project_tasks (project_id, task_name, description, priority, due_date, assigned_to) VALUES (1, 'Setup AWS', 'Configure VPC and subnets', 1, '2024-02-01 09:00:00', 1);
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON employees TO dev_team;
GRANT SELECT, INSERT ON task_comments TO dev_team;
GRANT SELECT ON projects TO dev_team;
ALTER TABLE employees ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN rank_level INTEGER DEFAULT 1;
ALTER TABLE employees ADD COLUMN office_location VARCHAR(100) DEFAULT 'HQ';
ALTER TABLE employees ADD COLUMN manager_id INTEGER;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN years_of_service INTEGER;
ALTER TABLE employees ADD COLUMN certification_status VARCHAR(100);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN risk_factor NUMERIC(3, 2);
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE projects ADD COLUMN currency VARCHAR(10);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN storage_bucket_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN actual_hours NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN dependencies_list TEXT;
ALTER TABLE project_tasks ADD COLUMN blocker_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_urgent BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN attachment_path VARCHAR(1000);
ALTER TABLE project_tasks ADD COLUMN log_timestamp TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN platform_source VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN version_tag VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN is_internal BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN reference_link VARCHAR(500);
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN encryption_key_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN skill_set TEXT;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN bonus_percentage NUMERIC(5, 2);
ALTER TABLE project_assignments ADD COLUMN reporting_line VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN is_full_time BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN location_override VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN exit_reason TEXT;
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM dev_team;
GRANT SELECT ON employees TO dev_team;
GRANT SELECT, INSERT ON task_comments TO dev_team;
GRANT SELECT ON projects TO dev_team;
GRANT SELECT ON project_tasks TO dev_team;
GRANT SELECT ON project_assignments TO dev_team;
VACUUM ANALYZE;