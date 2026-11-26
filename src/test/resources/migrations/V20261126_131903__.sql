DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER,
    office_location VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    cost_center_code VARCHAR(20)
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(id),
    job_title VARCHAR(100),
    is_full_time BOOLEAN,
    ssn_hash VARCHAR(255),
    emergency_contact VARCHAR(255),
    performance_score INTEGER,
    years_experience INTEGER,
    bank_account_number VARCHAR(50),
    is_remote BOOLEAN DEFAULT FALSE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget_allocated INTEGER,
    lead_developer_id INTEGER REFERENCES employees(id),
    status VARCHAR(50),
    priority_level INTEGER,
    is_confidential BOOLEAN DEFAULT FALSE,
    external_client_name VARCHAR(255),
    project_code VARCHAR(50) UNIQUE,
    completion_percentage INTEGER DEFAULT 0,
    created_by_user VARCHAR(100)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    task_name VARCHAR(255),
    task_description TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    complexity_score INTEGER,
    priority VARCHAR(20),
    notes TEXT,
    attachment_path VARCHAR(500),
    version_number INTEGER DEFAULT 1,
    last_modified_by VARCHAR(100)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO developer;
GRANT SELECT ON employees TO developer;
GRANT SELECT, UPDATE(is_completed, actual_hours, notes) ON project_tasks TO developer;

ALTER TABLE departments ADD COLUMN department_head_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN kpi_target_value INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE departments ALTER COLUMN name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'PLANNED';
ALTER TABLE project_tasks ALTER COLUMN is_completed SET DEFAULT FALSE;

INSERT INTO departments (name, budget, cost_center_code) VALUES ('Engineering', 5000000, 'ENG-001');
INSERT INTO departments (name, budget, cost_center_code) VALUES ('HR', 1000000, 'HR-001');
INSERT INTO employees (first_name, last_name, email, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', 'CTO');
INSERT INTO employees (first_name, last_name, email, job_title) VALUES ('Bob', 'Jones', 'bob@company.com', 'Senior Dev');
INSERT INTO projects (title, project_code, status) VALUES ('Cloud Migration', 'PROJ-101', 'ACTIVE');
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Setup VPC', 'HIGH');

UPDATE employees SET salary = 120000 WHERE first_name = 'Alice';
UPDATE projects SET budget_allocated = 250000 WHERE project_code = 'PROJ-101';
UPDATE departments SET office_location = 'New York' WHERE name = 'Engineering';
UPDATE project_tasks SET estimated_hours = 40 WHERE task_name = 'Setup VPC';

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM developer;
GRANT SELECT ON departments, employees, projects, project_tasks TO developer;