DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_role;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_role WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    established_date DATE,
    manager_name VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    office_code VARCHAR(10),
    floor_number INTEGER,
    has_kitchen BOOLEAN,
    region VARCHAR(100),
    site_head_email VARCHAR(255),
    emergency_contact VARCHAR(50)
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    address_line1 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100),
    date_of_birth DATE,
    is_full_time BOOLEAN DEFAULT TRUE,
    emergency_phone VARCHAR(20),
    blood_type VARCHAR(5),
    has_security_clearance BOOLEAN DEFAULT FALSE,
    years_of_experience INTEGER,
    remote_work_allowed BOOLEAN DEFAULT FALSE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget_allocated NUMERIC(15, 2),
    status VARCHAR(50),
    priority_level INTEGER,
    client_name VARCHAR(255),
    project_lead_id INTEGER REFERENCES employees(id),
    is_confidential BOOLEAN DEFAULT FALSE,
    milestone_count INTEGER,
    project_code VARCHAR(20),
    completion_percentage REAL,
    tags TEXT[],
    is_external BOOLEAN DEFAULT FALSE,
    last_audit_date TIMESTAMP,
    contract_number VARCHAR(100),
    review_cycle_months INTEGER
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    status VARCHAR(50),
    severity VARCHAR(20),
    is_urgent BOOLEAN DEFAULT FALSE,
    estimated_hours NUMERIC(5, 1),
    actual_hours NUMERIC(5, 1),
    created_by VARCHAR(100),
    is_billable BOOLEAN DEFAULT TRUE,
    attachment_path TEXT,
    category VARCHAR(50),
    complexity_score INTEGER,
    feedback_notes TEXT,
    retry_count INTEGER DEFAULT 0,
    is_locked BOOLEAN DEFAULT FALSE,
    last_modified_by VARCHAR(100)
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    assignment_date DATE,
    allocation_percentage INTEGER,
    is_lead BOOLEAN DEFAULT FALSE,
    comments TEXT,
    approved_by VARCHAR(100),
    start_date DATE,
    end_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    work_location VARCHAR(100),
    access_level VARCHAR(50),
    is_remote BOOLEAN,
    reporting_line VARCHAR(255),
    timesheet_required BOOLEAN DEFAULT TRUE,
    overtime_allowed BOOLEAN DEFAULT FALSE,
    skill_required VARCHAR(100),
    clearance_level VARCHAR(20)
);
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT, UPDATE ON tasks TO developer_role;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN alias VARCHAR(50);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN owner_group VARCHAR(100);
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN phase VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN resource_group VARCHAR(50);
INSERT INTO departments (name, budget, location) VALUES ('Engineering', 5000000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('HR', 1000000.00, 'Building B');
INSERT INTO employees (first_name, last_name, email, job_title) VALUES ('John', 'Doe', 'john.doe@corp.com', 'Software Engineer');
INSERT INTO employees (first_name, last_name, email, job_title) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 'Manager');
INSERT INTO projects (title, status, budget_allocated) VALUES ('Cloud Migration', 'IN_PROGRESS', 250000.00);
INSERT INTO tasks (task_name, status, project_id) VALUES ('Setup Infrastructure', 'OPEN', 1);
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 1, 'Developer');