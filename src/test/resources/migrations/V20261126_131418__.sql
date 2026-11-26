DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    address TEXT,
    city VARCHAR(100),
    country VARCHAR(100),
    postal_code VARCHAR(20),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    budget_allocated NUMERIC(15, 2),
    department_id INTEGER REFERENCES departments(id),
    manager_id INTEGER REFERENCES employees(id),
    is_public BOOLEAN DEFAULT FALSE,
    project_code VARCHAR(50) UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50),
    estimated_hours NUMERIC(5, 2),
    actual_hours NUMERIC(5, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_assignments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    employee_id INTEGER REFERENCES employees(id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    role VARCHAR(50)
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    role VARCHAR(50)
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_assignments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE(status, actual_hours) ON tasks TO developer_user;
GRANT SELECT ON task_assignments TO developer_user;
GRANT SELECT ON project_members TO developer_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN internal_notes TEXT;
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN tags TEXT[];
ALTER TABLE tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE departments ADD COLUMN head_of_department_id INTEGER;
ALTER TABLE project_members ADD COLUMN hours_allocated NUMERIC(5, 2);
ALTER TABLE project_members ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN notes TEXT;
ALTER TABLE project_members ADD COLUMN last_updated_by INTEGER;
ALTER TABLE task_assignments ADD COLUMN skill_level VARCHAR(50);
ALTER TABLE task_assignments ADD COLUMN peer_reviewed BOOLEAN DEFAULT FALSE;
ALTER TABLE task_assignments ADD COLUMN reviewer_id INTEGER;
ALTER TABLE task_assignments ADD COLUMN comments TEXT;
ALTER TABLE task_assignments ADD COLUMN completion_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE employees ALTER COLUMN salary TYPE NUMERIC(15, 2);
ALTER TABLE employees ALTER COLUMN phone_number TYPE VARCHAR(30);
ALTER TABLE tasks ALTER COLUMN title TYPE VARCHAR(500);
ALTER TABLE projects ALTER COLUMN name TYPE VARCHAR(500);
ALTER TABLE departments ALTER COLUMN name TYPE VARCHAR(500);
ALTER TABLE employees RENAME COLUMN first_name TO given_name;
ALTER TABLE employees RENAME COLUMN last_name TO family_name;
ALTER TABLE tasks RENAME COLUMN status TO current_status;
ALTER TABLE projects RENAME COLUMN status TO project_status;
ALTER TABLE departments RENAME COLUMN name TO dept_name;
ALTER TABLE task_assignments RENAME COLUMN role TO assignment_role;
ALTER TABLE project_members RENAME COLUMN role TO membership_role;
ALTER TABLE employees ADD COLUMN updated_by INTEGER;
ALTER TABLE projects ADD COLUMN updated_by INTEGER;
ALTER TABLE tasks ADD COLUMN updated_by INTEGER;
ALTER TABLE departments ADD COLUMN updated_by INTEGER;
ALTER TABLE task_assignments ADD COLUMN updated_by INTEGER;
ALTER TABLE project_members ADD COLUMN updated_by INTEGER;
ALTER TABLE employees ADD COLUMN deleted_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN deleted_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE tasks ADD COLUMN deleted_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE departments ADD COLUMN deleted_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE task_assignments ADD COLUMN deleted_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_members ADD COLUMN deleted_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE employees ADD COLUMN version INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN version INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN version INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN version INTEGER DEFAULT 1;
ALTER TABLE task_assignments ADD COLUMN version INTEGER DEFAULT 1;
ALTER TABLE project_members ADD COLUMN version INTEGER DEFAULT 1;
ALTER TABLE employees ADD COLUMN external_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN external_id VARCHAR(100);
ALTER TABLE tasks ADD COLUMN external_id VARCHAR(100);
ALTER TABLE departments ADD COLUMN external_id VARCHAR(100);
ALTER TABLE task_assignments ADD COLUMN external_id VARCHAR(100);
ALTER TABLE project_members ADD COLUMN external_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN metadata_data TEXT;
ALTER TABLE projects ADD COLUMN metadata_data TEXT;
ALTER TABLE tasks ADD COLUMN metadata_data TEXT;
ALTER TABLE departments ADD COLUMN metadata_data TEXT;
ALTER TABLE task_assignments ADD COLUMN metadata_data TEXT;
ALTER TABLE project_members ADD COLUMN metadata_data TEXT;
ALTER TABLE employees ADD COLUMN audit_log_id UUID;
ALTER TABLE projects ADD COLUMN audit_log_id UUID;
ALTER TABLE tasks ADD COLUMN audit_log_id UUID;
ALTER TABLE departments ADD COLUMN audit_log_id UUID;
ALTER TABLE task_assignments ADD COLUMN audit_log_id UUID;
ALTER TABLE project_members ADD COLUMN audit_log_id UUID;
ALTER TABLE employees ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE task_assignments ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN archived BOOLEAN DEFAULT FALSE;