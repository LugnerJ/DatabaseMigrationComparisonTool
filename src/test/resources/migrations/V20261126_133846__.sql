DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS client_profiles;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS application_user_01;
DROP USER IF EXISTS reporting_user_01;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location_code CHAR(5),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE client_profiles (
    client_id SERIAL PRIMARY KEY,
    company_name VARCHAR(255),
    tax_id VARCHAR(50),
    contact_email VARCHAR(255),
    tier_level INTEGER,
    notes TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    client_id INTEGER REFERENCES client_profiles(client_id),
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    title VARCHAR(500),
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    allocation_percentage REAL
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    table_affected VARCHAR(100),
    record_id INTEGER,
    changed_by VARCHAR(100),
    change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER application_user_01 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user_01 WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_user_01;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_user_01;
ALTER TABLE departments ALTER COLUMN name SET DEFAULT 'General';
ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE tasks ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE audit_logs ALTER COLUMN event_type SET DEFAULT 'Generic';
ALTER TABLE employees ALTER COLUMN first_name SET DATA TYPE VARCHAR(150);
ALTER TABLE employees ALTER COLUMN last_name SET DATA TYPE VARCHAR(150);
ALTER TABLE tasks ALTER COLUMN title SET DATA TYPE VARCHAR(1000);
ALTER TABLE project_assignments ALTER COLUMN role_description SET DATA TYPE VARCHAR(500);
ALTER TABLE audit_logs ALTER COLUMN changed_by SET DATA TYPE VARCHAR(250);
ALTER TABLE departments ALTER COLUMN budget TYPE NUMERIC(20, 2);
ALTER TABLE employees ALTER COLUMN salary TYPE BIGINT;
ALTER TABLE tasks ALTER COLUMN priority TYPE SMALLINT;
ALTER TABLE client_profiles ALTER COLUMN tier_level TYPE SMALLINT;
ALTER TABLE project_assignments ALTER COLUMN allocation_percentage TYPE DOUBLE PRECISION;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN estimated_hours INTEGER;
ALTER TABLE client_profiles ADD COLUMN industry VARCHAR(100);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE tasks ADD COLUMN category_tag VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE client_profiles ADD COLUMN website_url VARCHAR(500);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN social_security_last4 CHAR(4);
ALTER TABLE tasks ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE client_profiles ADD COLUMN region_code VARCHAR(10);
ALTER TABLE employees RENAME COLUMN office_building TO work_location;
ALTER TABLE tasks RENAME COLUMN complexity_score TO task_difficulty;
ALTER TABLE projects RENAME COLUMN priority_level TO urgency_rank;
ALTER TABLE departments RENAME COLUMN internal_code TO dept_code;
ALTER TABLE audit_logs RENAME COLUMN ip_address TO origin_host;
ALTER TABLE departments ALTER COLUMN name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN role_description SET NOT NULL;
ALTER TABLE departments ALTER COLUMN budget DROP NOT NULL;
ALTER TABLE employees ALTER COLUMN hire_date DROP NOT NULL;
ALTER TABLE tasks ALTER COLUMN due_date DROP NOT NULL;
ALTER TABLE projects ALTER COLUMN start_date DROP NOT NULL;
ALTER TABLE client_profiles ALTER COLUMN tier_level DROP NOT NULL;
ALTER TABLE departments SET (fillfactor = 90);
ALTER TABLE employees SET (fillfactor = 85);
ALTER TABLE tasks SET (fillfactor = 80);
ALTER TABLE projects SET (fillfactor = 90);
ALTER TABLE audit_logs SET (fillfactor = 70);
ALTER TABLE client_profiles SET (fillfactor = 95);
ALTER TABLE project_assignments SET (fillfactor = 85);
ALTER TABLE task_comments SET (fillfactor = 80);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN visibility_mode VARCHAR(20);
ALTER TABLE tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE client_profiles ADD COLUMN primary_contact_name VARCHAR(200);
ALTER TABLE audit_logs ADD COLUMN request_id UUID;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE tasks ADD COLUMN reporter_id INTEGER;
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE client_profiles ADD COLUMN registration_date DATE;
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE employees ADD COLUMN employee_type VARCHAR(30);
ALTER TABLE tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_reference_number VARCHAR(100)