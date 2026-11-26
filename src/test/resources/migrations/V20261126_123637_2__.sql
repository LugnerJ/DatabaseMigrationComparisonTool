DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS app_manager;
DROP USER IF EXISTS app_analyst;

CREATE USER app_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    head_employee_id INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_metadata (
    id SERIAL PRIMARY KEY,
    project_id INTEGER UNIQUE REFERENCES projects(id),
    tags TEXT[],
    priority_level INTEGER,
    risk_score INTEGER,
    last_audit_date TIMESTAMP
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(id),
    is_completed BOOLEAN DEFAULT FALSE,
    deadline TIMESTAMP,
    estimated_hours INTEGER,
    notes TEXT
);

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_metadata TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_manager;

GRANT SELECT ON departments TO app_analyst;
GRANT SELECT ON employees TO app_analyst;
GRANT SELECT ON projects TO app_analyst;
GRANT SELECT ON project_metadata TO app_analyst;
GRANT SELECT ON project_tasks TO app_analyst;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN region VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(20);
ALTER TABLE departments ADD COLUMN budget_allocation NUMERIC(15, 2);
ALTER TABLE project_members ADD COLUMN hours_logged INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN complexity_rating INTEGER;
ALTER TABLE departments ADD COLUMN office_location VARCHAR(200);
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER REFERENCES project_tasks(id);
ALTER TABLE project_metadata ADD COLUMN confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN primary_technology VARCHAR(100);
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE employees ADD COLUMN certifications TEXT[];
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE project_metadata ADD COLUMN version_number VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_work_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN steering_committee_lead VARCHAR(255);
ALTER TABLE project_metadata ADD COLUMN archive_ready BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN created_by_user VARCHAR(100);
ALTER TABLE projects ADD COLUMN steering_committee_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN access_level INTEGER;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE project_metadata ADD COLUMN template_used VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN quality_assurance_lead VARCHAR(255);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER REFERENCES departments(id);
ALTER TABLE project_members ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN language_skills TEXT[];
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE project_metadata ADD COLUMN security_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN resolution_date TIMESTAMP;
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(100);
ALTER TABLE project_members ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(255);
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE project_metadata ADD COLUMN data_classification VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN escalation_path VARCHAR(255);
ALTER TABLE departments ADD COLUMN access_code VARCHAR(20);
ALTER TABLE project_members ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN server_cluster_id VARCHAR(50);
ALTER TABLE project_metadata ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_cost NUMERIC(12, 2);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_members ADD COLUMN office_seat_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN work_station_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN disaster_recovery_plan TEXT;
ALTER TABLE project_metadata ADD COLUMN retention_policy VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN task_type VARCHAR(50);