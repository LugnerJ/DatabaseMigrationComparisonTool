DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS organization_metadata;
DROP USER IF EXISTS admin_user;
DROP USER IF EXISTS editor_user;
DROP USER IF EXISTS viewer_user;

CREATE TABLE organization_metadata (
    id SERIAL PRIMARY KEY,
    key_name VARCHAR(255) UNIQUE NOT NULL,
    key_value TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    version_id INTEGER DEFAULT 1,
    is_active BOOLEAN DEFAULT TRUE,
    internal_ref_code VARCHAR(50)
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(20),
    budget_limit NUMERIC(15, 2),
    head_employee_id INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    office_floor INTEGER
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    status_code VARCHAR(10),
    phone_number VARCHAR(20),
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    priority_level INTEGER,
    budget_allocated NUMERIC(15, 2),
    is_internal BOOLEAN DEFAULT FALSE,
    project_code VARCHAR(50) UNIQUE
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP,
    priority_value INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    status VARCHAR(50)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    visibility_level INTEGER
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(100),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER editor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER viewer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON TABLE organization_metadata TO admin_user;
GRANT ALL PRIVILEGES ON TABLE departments TO admin_user;
GRANT ALL PRIVILEGES ON TABLE employees TO admin_user;
GRANT ALL PRIVILEGES ON TABLE projects TO admin_user;
GRANT ALL PRIVILEGES ON TABLE tasks TO admin_user;
GRANT ALL PRIVILEGES ON TABLE task_comments TO admin_user;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO admin_user;

GRANT SELECT, INSERT, UPDATE ON TABLE projects TO editor_user;
GRANT SELECT, INSERT, UPDATE ON TABLE tasks TO editor_user;
GRANT SELECT, INSERT, UPDATE ON TABLE task_comments TO editor_user;
GRANT SELECT, INSERT, UPDATE ON TABLE project_assignments TO editor_user;
GRANT SELECT ON TABLE departments TO editor_user;
GRANT SELECT ON TABLE employees TO editor_user;

GRANT SELECT ON TABLE organization_metadata TO viewer_user;
GRANT SELECT ON TABLE departments TO viewer_user;
GRANT SELECT ON TABLE employees TO viewer_user;
GRANT SELECT ON TABLE projects TO viewer_user;
GRANT SELECT ON TABLE tasks TO viewer_user;
GRANT SELECT ON TABLE task_comments TO viewer_user;
GRANT SELECT ON TABLE project_assignments TO viewer_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN license_plate VARCHAR(20);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN gender_identity VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_pronouns VARCHAR(50);

ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE projects ADD COLUMN primary_technology_stack VARCHAR(255);
ALTER TABLE projects ADD COLUMN secondary_technology_stack VARCHAR(255);
ALTER TABLE projects ADD COLUMN infrastructure_region VARCHAR(100);
ALTER TABLE projects ADD COLUMN downtime_tolerance_minutes INTEGER;
ALTER TABLE projects ADD COLUMN deployment_strategy VARCHAR(100);
ALTER TABLE projects ADD COLUMN backup_policy_type VARCHAR(100);

ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN ticket_reference_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN block_reason TEXT;
ALTER TABLE tasks ADD COLUMN qa_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE tasks ADD COLUMN environment_target VARCHAR(50);
ALTER TABLE tasks ADD COLUMN sprint_identifier VARCHAR(50);
ALTER TABLE tasks ADD COLUMN original_estimate_hours INTEGER;
ALTER TABLE tasks ADD COLUMN last_modified_by INTEGER;

INSERT INTO organization_metadata (key_name, key_value) VALUES ('COMPANY_NAME', 'Global Solutions Corp');
INSERT INTO organization_metadata (key_name, key_value) VALUES ('DATABASE_VERSION', '1.0.0');
INSERT INTO organization_metadata (key_name, key_value) VALUES ('MAINTENANCE_WINDOW', 'Sunday 02:00 UTC');
INSERT INTO organization_metadata (key_name, key_value) VALUES ('SECURITY_POLICY', 'STRICT');
INSERT INTO organization_metadata (key_name, key_value) VALUES ('MAX_CONNECTION_POOL', '50');
INSERT INTO organization_metadata (key_name, key_value) VALUES ('DEFAULT_LOCALE', 'en_US');
INSERT INTO organization_metadata (key_name, key_value) VALUES ('ENABLE_LOGGING', 'true');
INSERT INTO organization_metadata (key_name, key_value) VALUES ('AUTH_PROVIDER', 'INTERNAL');
INSERT INTO organization_metadata (key_name, key_value) VALUES ('CACHE_TTL', '3600');
INSERT INTO organization_metadata (key_name, key_value) VALUES ('API_VERSION', 'v2');