DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2)
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE,
    performance_score INTEGER,
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    manager_id INTEGER REFERENCES employees(id),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    project_description TEXT,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    task_name VARCHAR(255),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    task_notes TEXT
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('HR', 'Building A', 100000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Sales', 'Building C', 300000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Operations', 'Building B', 400000.00);

INSERT INTO employees (first_name, last_name, email, department_id, performance_score) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95);
INSERT INTO employees (first_name, last_name, email, department_id, performance_score) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 88);
INSERT INTO employees (first_name, last_name, email, department_id, performance_score) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 92);
INSERT INTO employees (first_name, last_name, email, department_id, performance_score) VALUES ('David', 'Miller', 'david@company.com', 3, 85);
INSERT INTO employees (first_name, last_name, email, department_id, performance_score) VALUES ('Eve', 'Davis', 'eve@company.com', 4, 90);

INSERT INTO projects (name, manager_id, status, priority_level) VALUES ('Cloud Migration', 1, 'In Progress', 1);
INSERT INTO projects (name, manager_id, status, priority_level) VALUES ('New Website', 3, 'Planned', 2);
INSERT INTO projects (name, manager_id, status, priority_level) VALUES ('Global Expansion', 5, 'On Hold', 3);

INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (1, 'Database Schema Setup', 2, 40);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (1, 'Backend API Design', 1, 80);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (2, 'Design Mockups', 3, 60);

INSERT INTO project_members (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (1, 2, 'DBA');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (2, 3, 'UX Lead');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN salary_level INTEGER;
ALTER TABLE employees ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN remote_worker BOOLEAN;
ALTER TABLE employees ADD COLUMN workstation_id INTEGER;
ALTER TABLE employees ADD COLUMN language_preference VARCHAR(20);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_approved BOOLEAN;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN compliance_required BOOLEAN;
ALTER TABLE projects ADD COLUMN vendor_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE projects ADD COLUMN quality_standard VARCHAR(50);
ALTER TABLE projects ADD COLUMN last_audit_date DATE;
ALTER TABLE departments ADD COLUMN sector VARCHAR(100);
ALTER TABLE departments ADD COLUMN regional_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN is_remote_capable BOOLEAN;
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(100);
ALTER TABLE departments ADD COLUMN maintenance_day VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN has_external_contractors BOOLEAN;
ALTER TABLE departments ADD COLUMN security_zone VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN tool_required VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN feedback_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN verification_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN quality_check_passed BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN blocker_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN resource_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN created_by_user VARCHAR(100)