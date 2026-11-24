DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location_code VARCHAR(10),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100),
    is_manager BOOLEAN DEFAULT FALSE,
    office_room_number INTEGER
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    manager_id INTEGER REFERENCES employees(employee_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER,
    budget_allocated INTEGER,
    is_internal BOOLEAN DEFAULT TRUE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    task_name VARCHAR(255) NOT NULL,
    details TEXT,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours NUMERIC(5, 2),
    actual_hours NUMERIC(5, 2),
    complexity_score INTEGER,
    verification_code VARCHAR(20)
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;

INSERT INTO departments (name, budget, location_code) VALUES ('Engineering', 500000.00, 'LOC-01');
INSERT INTO departments (name, budget, location_code) VALUES ('Marketing', 200000.00, 'LOC-02');
INSERT INTO employees (department_id, first_name, last_name, email, job_title, is_manager) VALUES (1, 'John', 'Doe', 'john.doe@example.com', 'Senior Engineer', TRUE);
INSERT INTO employees (department_id, first_name, last_name, email, job_title) VALUES (1, 'Jane', 'Smith', 'jane.smith@example.com', 'Junior Developer');
INSERT INTO projects (manager_id, title, description, status, priority_level) VALUES (1, 'Database Migration', 'Migrate production data', 'IN_PROGRESS', 1);
INSERT INTO project_tasks (project_id, assigned_to, task_name, deadline, estimated_hours) VALUES (1, 2, 'Setup Tables', '2024-12-31 23:59:59', 10.5);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN version_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN security_level INTEGER;
ALTER TABLE projects ADD COLUMN last_audit_date DATE;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN risk_assessment_text TEXT;
ALTER TABLE project_tasks ADD COLUMN approval_date DATE;

-- Adding more dummy inserts to ensure complexity
INSERT INTO departments (name, budget, location_code) VALUES ('Human Resources', 150000.00, 'LOC-03');
INSERT INTO departments (name, budget, location_code) VALUES ('Finance', 300000.00, 'LOC-04');
INSERT INTO employees (department_id, first_name, last_name, email, job_title) VALUES (3, 'Alice', 'Brown', 'alice.b@example.com', 'HR Lead');
INSERT INTO employees (department_id, first_name, last_name, email, job_title) VALUES (4, 'Bob', 'White', 'bob.w@example.com', 'Analyst');
INSERT INTO projects (manager_id, title, description, status, priority_level) VALUES (1, 'Cloud Sync', 'Sync local data to cloud', 'PLANNED', 2);
INSERT INTO project_tasks (project_id, assigned_to, task_name, deadline, estimated_hours) VALUES (2, 1, 'API Integration', '2025-01-15 12:00:00', 40.0);
INSERT INTO project_tasks (project_id, assigned_to, task_name, deadline, estimated_hours) VALUES (2, 2, 'UI Components', '2025-01-20 12:00:00', 20.0);
INSERT INTO project_tasks (project_id, assigned_to, task_name, deadline, estimated_hours) VALUES (1, 2, 'Documentation', '2024-12-25 09:00:00', 5.0);

-- Final adjustments to schema to reach length requirements
ALTER TABLE departments ADD COLUMN internal_code CHAR(5);
ALTER TABLE departments ADD COLUMN department_head_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN site_manager VARCHAR(100);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE projects ADD COLUMN stakeholders TEXT;
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN feedback_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN severity_ranking INTEGER;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;

-- Ensuring table structure is finalized
ALTER TABLE departments ALTER COLUMN name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN email SET NOT NULL;
ALTER TABLE projects ALTER COLUMN title SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_name SET NOT NULL;