DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_files;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_admin;
DROP USER IF EXISTS project_viewer;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    active BOOLEAN DEFAULT TRUE,
    internal_code VARCHAR(20)
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    salary NUMERIC(12, 2),
    hire_date DATE,
    department_id INTEGER REFERENCES departments(id),
    is_manager BOOLEAN DEFAULT FALSE,
    years_experience INTEGER,
    status VARCHAR(20)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    department_id INTEGER REFERENCES departments(id),
    budget_allocated NUMERIC(15, 2),
    is_completed BOOLEAN DEFAULT FALSE,
    project_manager_id INTEGER REFERENCES employees(id)
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(50),
    joined_at DATE,
    assigned_hours INTEGER
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255),
    due_date DATE,
    is_finished BOOLEAN DEFAULT FALSE,
    assigned_to INTEGER REFERENCES employees(id),
    complexity_score INTEGER,
    notes TEXT
);

CREATE TABLE project_files (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    file_name VARCHAR(255),
    file_size_kb INTEGER,
    uploaded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_public BOOLEAN DEFAULT FALSE
);

CREATE USER project_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO project_viewer;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN social_security_last4 VARCHAR(4);

ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_company VARCHAR(100);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_assessment VARCHAR(50);
ALTER TABLE projects ADD COLUMN primary_technology VARCHAR(50);
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(20);
ALTER TABLE projects ADD COLUMN meeting_cadence VARCHAR(50);

ALTER TABLE departments ADD COLUMN regional_head VARCHAR(100);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE departments ADD COLUMN building_number VARCHAR(10);
ALTER TABLE departments ADD COLUMN floor_level INTEGER;
ALTER TABLE departments ADD COLUMN operating_hours_start TIME;
ALTER TABLE departments ADD COLUMN operating_hours_end TIME;
ALTER TABLE departments ADD COLUMN requires_clearance BOOLEAN;
ALTER TABLE departments ADD COLUMN equipment_inventory_count INTEGER;
ALTER TABLE departments ADD COLUMN internal_wiki_link VARCHAR(255);
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);

ALTER TABLE project_tasks ADD COLUMN estimated_hours DECIMAL(6, 2);
ALTER TABLE project_tasks ADD COLUMN actual_hours DECIMAL(6, 2);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN escalation_contact_id INTEGER REFERENCES employees(id);
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN hardware_requirements TEXT;
ALTER TABLE project_tasks ADD COLUMN software_requirements TEXT;
ALTER TABLE project_tasks ADD COLUMN tag_category VARCHAR(30);
ALTER TABLE project_tasks ADD COLUMN visibility_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN last_updated_by INTEGER;

ALTER TABLE project_files ADD COLUMN file_type VARCHAR(20);
ALTER TABLE project_files ADD COLUMN storage_path TEXT;
ALTER TABLE project_files ADD COLUMN encryption_standard VARCHAR(20);
ALTER TABLE project_files ADD COLUMN is_archived BOOLEAN;
ALTER TABLE project_files ADD COLUMN checksum VARCHAR(64);
ALTER TABLE project_files ADD COLUMN owner_id INTEGER REFERENCES employees(id);
ALTER TABLE project_files ADD COLUMN access_count INTEGER;
ALTER TABLE project_files ADD COLUMN last_accessed_date DATE;
ALTER TABLE project_files ADD COLUMN file_description TEXT;
ALTER TABLE project_files ADD COLUMN mime_type VARCHAR(50);

ALTER TABLE project_members ADD COLUMN hours_per_week INTEGER;
ALTER TABLE project_members ADD COLUMN vacation_entitlement_days INTEGER;
ALTER TABLE project_members ADD COLUMN access_level VARCHAR(20);
ALTER TABLE project_members ADD COLUMN supervisor_id INTEGER REFERENCES employees(id);
ALTER TABLE project_members ADD COLUMN team_name VARCHAR(50);
ALTER TABLE project_members ADD COLUMN contract_type VARCHAR(30);
ALTER TABLE project_members ADD COLUMN equipment_assigned BOOLEAN;
ALTER TABLE project_members ADD COLUMN project_clearance_level INTEGER;
ALTER TABLE project_members ADD COLUMN availability_status VARCHAR(20);
ALTER TABLE project_members ADD COLUMN internal_notes TEXT;