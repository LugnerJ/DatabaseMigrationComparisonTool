DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS project_budget;
DROP TABLE IF EXISTS employee_records;
DROP TABLE IF EXISTS department_metadata;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users_auth;
DROP USER IF EXISTS application_admin;
DROP USER IF EXISTS data_analyst;

CREATE USER application_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'active',
    priority INTEGER DEFAULT 1
);

CREATE TABLE employee_records (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    role VARCHAR(100),
    salary_grade INTEGER
);

CREATE TABLE department_resources (
    resource_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    resource_name VARCHAR(255),
    resource_type VARCHAR(100),
    quantity INTEGER,
    last_maintenance_date DATE
);

CREATE TABLE project_budget (
    budget_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    allocated_amount NUMERIC(15, 2),
    spent_amount NUMERIC(15, 2),
    fiscal_year INTEGER,
    currency VARCHAR(10) DEFAULT 'USD'
);

CREATE TABLE employee_tasks (
    task_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employee_records(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employee_records(employee_id),
    role_in_project VARCHAR(100),
    assigned_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE users_auth (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE,
    password_hash VARCHAR(255),
    last_login TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE department_metadata (
    metadata_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    key_name VARCHAR(255),
    value_data TEXT,
    version_number INTEGER
);

ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN tags TEXT;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER;
ALTER TABLE employee_records ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employee_records ADD COLUMN office_number VARCHAR(10);
ALTER TABLE employee_records ADD COLUMN manager_id INTEGER;
ALTER TABLE employee_records ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN skills TEXT;
ALTER TABLE department_resources ADD COLUMN supplier_name VARCHAR(255);
ALTER TABLE department_resources ADD COLUMN warranty_expiry DATE;
ALTER TABLE department_resources ADD COLUMN asset_tag VARCHAR(50);
ALTER TABLE department_resources ADD COLUMN location_room VARCHAR(50);
ALTER TABLE department_resources ADD COLUMN is_depreciated BOOLEAN;
ALTER TABLE project_budget ADD COLUMN approved_by VARCHAR(100);
ALTER TABLE project_budget ADD COLUMN audit_trail TEXT;
ALTER TABLE project_budget ADD COLUMN request_date DATE;
ALTER TABLE project_budget ADD COLUMN approval_date DATE;
ALTER TABLE project_budget ADD COLUMN status_flag VARCHAR(20);
ALTER TABLE employee_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE employee_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE employee_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE employee_tasks ADD COLUMN feedback TEXT;
ALTER TABLE employee_tasks ADD COLUMN blocker_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE project_assignments ADD COLUMN supervisor_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN status_change_date TIMESTAMP;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;

INSERT INTO departments (name, location, budget_limit) VALUES ('Engineering', 'Building A', 5000000.00);
INSERT INTO departments (name, location, budget_limit) VALUES ('Human Resources', 'Building B', 1000000.00);
INSERT INTO departments (name, location, budget_limit) VALUES ('Marketing', 'Building C', 2500000.00);
INSERT INTO projects (title, description, status) VALUES ('Cloud Migration', 'Migrate on-premise servers to AWS', 'in-progress');
INSERT INTO employee_records (first_name, last_name, email) VALUES ('John', 'Doe', 'john.doe@corp.com');
INSERT INTO employee_records (first_name, last_name, email) VALUES ('Jane', 'Smith', 'jane.smith@corp.com');
INSERT INTO users_auth (username, password_hash) VALUES ('admin_user', 'placeholder_hash');
INSERT INTO department_metadata (key_name, value_data, version_number) VALUES ('ISO_Compliance', 'Verified', 1);