DROP TABLE IF EXISTS project_logs;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS service_manager;
DROP USER IF EXISTS reporting_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    manager_name VARCHAR(100),
    location_code VARCHAR(10)
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    role_title VARCHAR(50),
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id),
    priority_level INTEGER,
    is_public BOOLEAN DEFAULT FALSE,
    description TEXT,
    estimated_hours INTEGER,
    project_lead_id INTEGER REFERENCES employees(id)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    status VARCHAR(50),
    assigned_to INTEGER REFERENCES employees(id),
    deadline TIMESTAMP WITH TIME ZONE,
    complexity_score INTEGER,
    notes TEXT,
    created_by_user VARCHAR(100),
    is_billable BOOLEAN DEFAULT TRUE
);

CREATE TABLE task_assignments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    employee_id INTEGER REFERENCES employees(id),
    hours_allocated INTEGER,
    start_time TIMESTAMP,
    end_time TIMESTAMP,
    is_confirmed BOOLEAN DEFAULT FALSE,
    assignment_type VARCHAR(20),
    update_version INTEGER DEFAULT 1,
    last_modified_by VARCHAR(50)
);

CREATE TABLE project_logs (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    log_entry TEXT,
    recorded_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    severity_level VARCHAR(20),
    affected_table VARCHAR(50),
    operation_type VARCHAR(10),
    raw_data TEXT,
    app_system_user VARCHAR(100),
    session_id VARCHAR(50)
);

CREATE USER service_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO service_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO service_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO service_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_assignments TO service_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_logs TO service_manager;

GRANT SELECT ON departments TO reporting_user;
GRANT SELECT ON employees TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON tasks TO reporting_user;
GRANT SELECT ON task_assignments TO reporting_user;
GRANT SELECT ON project_logs TO reporting_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN internal_rank INTEGER;
ALTER TABLE employees ADD COLUMN access_level VARCHAR(10);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN category_tag VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_reference_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_budget NUMERIC(12,2);
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE tasks ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;
ALTER TABLE task_assignments ADD COLUMN skill_required VARCHAR(50);
ALTER TABLE task_assignments ADD COLUMN override_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE task_assignments ADD COLUMN resource_group VARCHAR(50);
ALTER TABLE task_assignments ADD COLUMN comments TEXT;
ALTER TABLE task_assignments ADD COLUMN supervisor_approval_status VARCHAR(20);
ALTER TABLE project_logs ADD COLUMN request_ip VARCHAR(45);
ALTER TABLE project_logs ADD COLUMN browser_agent TEXT;
ALTER TABLE project_logs ADD COLUMN error_code INTEGER;
ALTER TABLE project_logs ADD COLUMN resolution_status VARCHAR(20);
ALTER TABLE project_logs ADD COLUMN correlation_id VARCHAR(64);

INSERT INTO departments (name, budget, manager_name, location_code) VALUES ('Engineering', 500000.00, 'Alice Manager', 'ENG-01');
INSERT INTO departments (name, budget, manager_name, location_code) VALUES ('Marketing', 250000.00, 'Bob Lead', 'MKT-02');
INSERT INTO employees (first_name, last_name, email, department_id, salary, role_title) VALUES ('John', 'Doe', 'john.doe@example.com', 1, 85000, 'Developer');
INSERT INTO employees (first_name, last_name, email, department_id, salary, role_title) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 2, 90000, 'Director')