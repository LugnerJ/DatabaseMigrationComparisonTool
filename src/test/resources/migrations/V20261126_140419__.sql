DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    salary_level INTEGER
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    lead_employee_id INTEGER REFERENCES employees(id),
    status VARCHAR(50),
    priority INTEGER
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(100);
ALTER TABLE employees ADD COLUMN parking_spot_id INTEGER;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE employees ADD COLUMN language_skills TEXT;
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_status BOOLEAN;
ALTER TABLE employees ADD COLUMN probation_end_date DATE;

ALTER TABLE projects ADD COLUMN budget_allocated NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN region VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_manager_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN software_stack TEXT;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;

ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN feedback_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN review_date DATE;
ALTER TABLE project_tasks ADD COLUMN resolution_time_days INTEGER;
ALTER TABLE project_tasks ADD COLUMN resource_group VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN iteration_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN blockers_flag BOOLEAN;

ALTER TABLE departments ADD COLUMN department_head_id INTEGER REFERENCES employees(id);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE departments ADD COLUMN facility_floor INTEGER;
ALTER TABLE departments ADD COLUMN has_external_contractors BOOLEAN;
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(100);
ALTER TABLE departments ADD COLUMN office_access_code INTEGER;
ALTER TABLE departments ADD COLUMN reporting_line_manager VARCHAR(255);
ALTER TABLE departments ADD COLUMN maintenance_schedule TEXT;
ALTER TABLE departments ADD COLUMN inventory_asset_tag VARCHAR(50);