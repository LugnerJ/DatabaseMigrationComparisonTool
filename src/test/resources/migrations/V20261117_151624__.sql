DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location_code INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    budget_limit NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(100),
    department_code VARCHAR(20) UNIQUE
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE,
    salary INTEGER,
    hire_date DATE,
    department_id INTEGER,
    is_manager BOOLEAN DEFAULT FALSE,
    years_experience INTEGER,
    contact_number VARCHAR(50),
    address_line_1 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country_code VARCHAR(5),
    FOREIGN KEY (department_id) REFERENCES departments(id)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    client_name VARCHAR(255),
    estimated_cost NUMERIC(15, 2),
    actual_cost NUMERIC(15, 2),
    project_status VARCHAR(50),
    lead_developer_id INTEGER,
    department_id INTEGER,
    notes TEXT,
    FOREIGN KEY (lead_developer_id) REFERENCES employees(id),
    FOREIGN KEY (department_id) REFERENCES departments(id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER,
    task_name VARCHAR(255),
    description TEXT,
    assigned_to INTEGER,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    difficulty_score INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (project_id) REFERENCES projects(id),
    FOREIGN KEY (assigned_to) REFERENCES employees(id)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT, UPDATE ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_user;

ALTER TABLE departments ADD COLUMN internal_audit_reference VARCHAR(100);
ALTER TABLE departments ADD COLUMN office_building_number INTEGER;
ALTER TABLE departments ADD COLUMN primary_contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN secondary_contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN audit_required BOOLEAN;
ALTER TABLE departments ADD COLUMN compliance_tier INTEGER;

ALTER TABLE employees ADD COLUMN passport_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN secondary_phone VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_room_number VARCHAR(20);

ALTER TABLE projects ADD COLUMN version_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(100);
ALTER TABLE projects ADD COLUMN deployment_region VARCHAR(100);
ALTER TABLE projects ADD COLUMN staging_url VARCHAR(500);

ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_automated BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN resource_requirements TEXT;
ALTER TABLE project_tasks ADD COLUMN testing_requirements TEXT;
ALTER TABLE project_tasks ADD COLUMN deployment_sequence INTEGER;

COMMENT ON TABLE departments IS 'Stores details of organizational departments';
COMMENT ON TABLE employees IS 'Stores personal and professional details of staff';
COMMENT ON TABLE projects IS 'Tracks lifecycle of client projects';
COMMENT ON TABLE project_tasks IS 'Granular breakdown of project requirements';

CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_proj_dept ON projects(department_id);
CREATE INDEX idx_task_proj ON project_tasks(project_id);
CREATE INDEX idx_task_assignee ON project_tasks(assigned_to);
CREATE INDEX idx_emp_email ON employees(email);
CREATE INDEX idx_proj_status ON projects(project_status);
CREATE INDEX idx_task_due ON project_tasks(due_date);
CREATE INDEX idx_dept_code ON departments(department_code);
CREATE INDEX idx_proj_lead ON projects(lead_developer_id);
CREATE INDEX idx_emp_name ON employees(full_name);