DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2) DEFAULT 0.00,
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    office_location VARCHAR(50)
);
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    cost_center VARCHAR(20),
    manager_id INTEGER REFERENCES employees(employee_id),
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE department_employees (
    assignment_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(50),
    start_date DATE DEFAULT CURRENT_DATE,
    is_primary BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    deadline DATE,
    status VARCHAR(50),
    priority INTEGER,
    budget NUMERIC(15, 2)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    allocation_percentage INTEGER,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON department_employees TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_user;
GRANT SELECT ON employees TO reporting_user;
GRANT SELECT ON departments TO reporting_user;
GRANT SELECT ON department_employees TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON project_tasks TO reporting_user;
GRANT SELECT ON project_assignments TO reporting_user;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN bank_account VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN primary_language VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(200);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE projects ADD COLUMN sponsor_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN created_by INTEGER;
ALTER TABLE project_tasks ADD COLUMN updated_by INTEGER;
ALTER TABLE project_tasks ADD COLUMN last_comment TEXT;
ALTER TABLE project_tasks ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN note TEXT;
ALTER TABLE project_assignments ADD COLUMN approved_by INTEGER;
ALTER TABLE project_assignments ADD COLUMN approval_date DATE;
ALTER TABLE project_assignments ADD COLUMN role_description TEXT;
ALTER TABLE project_assignments ADD COLUMN visibility_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN external_code VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN audit_trail VARCHAR(1000);
ALTER TABLE project_assignments ADD COLUMN active_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN archival_date DATE;
ALTER TABLE project_assignments ADD COLUMN session_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN migration_ref VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN source_system VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN sync_status VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN sync_date TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN validation_code VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN is_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN lock_reason VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN locked_by INTEGER;
ALTER TABLE project_assignments ADD COLUMN lock_date TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN last_modified_date TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN created_by_user INTEGER;
ALTER TABLE project_assignments ADD COLUMN update_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN security_level INTEGER DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN encryption_key VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN hash_value VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN signature VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN verified_by INTEGER;
ALTER TABLE project_assignments ADD COLUMN verification_date TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN alert_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN alert_message VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN notification_sent BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN notification_date TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN debug_info TEXT;
ALTER TABLE project_assignments ADD COLUMN environment_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN locale_code VARCHAR(10)