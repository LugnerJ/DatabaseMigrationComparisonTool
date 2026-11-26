DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    location VARCHAR(255),
    head_count INTEGER DEFAULT 0,
    is_active BOOLEAN DEFAULT TRUE,
    description TEXT
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100),
    is_contractor BOOLEAN DEFAULT FALSE,
    office_phone VARCHAR(50),
    emergency_contact VARCHAR(255),
    years_experience INTEGER DEFAULT 0,
    performance_score FLOAT,
    department_id INTEGER
);

CREATE TABLE department_employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    employee_id INTEGER REFERENCES employees(id),
    assignment_date DATE DEFAULT CURRENT_DATE,
    role_name VARCHAR(100),
    is_primary BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    budget_allocated INTEGER,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    project_lead_id INTEGER REFERENCES employees(id),
    status VARCHAR(50),
    notes TEXT
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    assigned_to_id INTEGER REFERENCES employees(id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    complexity_rating INTEGER,
    verification_required BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    hours_per_week INTEGER,
    start_date DATE,
    end_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT ON department_employees TO manager_user;
GRANT SELECT ON project_tasks TO manager_user;
GRANT SELECT ON project_assignments TO manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE(is_completed, actual_hours) ON project_tasks TO developer_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN home_address VARCHAR(500);
ALTER TABLE employees ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN manager_id INTEGER REFERENCES employees(id);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN bank_routing_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN allergies TEXT;
ALTER TABLE employees ADD COLUMN clearance_level INTEGER DEFAULT 1;

ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_manager_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(100);
ALTER TABLE projects ADD COLUMN technology_stack TEXT;
ALTER TABLE projects ADD COLUMN git_repository_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN deployment_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN staging_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN server_instance_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN database_connection_string VARCHAR(500);
ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(100);
ALTER TABLE projects ADD COLUMN environment_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN jira_ticket_link VARCHAR(500);
ALTER TABLE projects ADD COLUMN confluence_wiki_link VARCHAR(500);

ALTER TABLE department_employees ADD COLUMN access_key_id VARCHAR(100);
ALTER TABLE department_employees ADD COLUMN building_access_code VARCHAR(100);
ALTER TABLE department_employees ADD COLUMN parking_spot_number VARCHAR(20);
ALTER TABLE department_employees ADD COLUMN desk_location VARCHAR(100);
ALTER TABLE department_employees ADD COLUMN hardware_laptop_serial VARCHAR(100);
ALTER TABLE department_employees ADD COLUMN hardware_monitor_serial VARCHAR(100);
ALTER TABLE department_employees ADD COLUMN security_badge_id VARCHAR(100);

ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN difficulty_level VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER REFERENCES project_tasks(id);
ALTER TABLE project_tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE project_tasks ADD COLUMN qa_owner_id INTEGER REFERENCES employees(id);
ALTER TABLE project_tasks ADD COLUMN last_modified_by INTEGER REFERENCES employees(id);
ALTER TABLE project_tasks ADD COLUMN audit_log_entry TEXT;

INSERT INTO departments (name, budget, location, description) VALUES ('Engineering', 5000000, 'Building A', 'Software development');
INSERT INTO departments (name, budget, location, description) VALUES ('Marketing', 2000000, 'Building B', 'Outreach and Sales');
INSERT INTO employees (first_name, last_name, email, job_title) VALUES ('Admin', 'User', 'admin@company.com', 'Manager');
INSERT INTO projects (title, status) VALUES ('Migration Phase 1', 'Planning');