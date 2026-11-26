DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    department_id INTEGER
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) UNIQUE,
    location VARCHAR(255),
    budget NUMERIC(15, 2)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    owner_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    status VARCHAR(50),
    due_date DATE,
    estimated_hours INTEGER,
    completed_hours INTEGER
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT ON employees TO project_manager;
GRANT SELECT ON departments TO project_manager;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('HR', 'Building C', 150000.00);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Alice', 'Smith', 'alice@company.com', 85000.00, 1);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Bob', 'Johnson', 'bob@company.com', 75000.00, 1);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Charlie', 'Brown', 'charlie@company.com', 65000.00, 2);
INSERT INTO projects (project_name, start_date, end_date, priority, owner_id) VALUES ('Alpha Phase', '2023-01-01', '2023-12-31', 1, 1);
INSERT INTO projects (project_name, start_date, end_date, priority, owner_id) VALUES ('Beta Release', '2023-06-01', '2024-06-01', 2, 2);
INSERT INTO project_tasks (project_id, task_description, assigned_to, status, due_date, estimated_hours, completed_hours) VALUES (1, 'Database Schema Design', 1, 'In Progress', '2023-10-01', 40, 20);
INSERT INTO project_tasks (project_id, task_description, assigned_to, status, due_date, estimated_hours, completed_hours) VALUES (1, 'API Implementation', 2, 'Pending', '2023-11-01', 80, 0);
INSERT INTO project_tasks (project_id, task_description, assigned_to, status, due_date, estimated_hours, completed_hours) VALUES (2, 'Market Research', 3, 'Completed', '2023-08-01', 20, 20);
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Backend Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 3, 'Marketing Lead');

ALTER TABLE employees ADD COLUMN rank VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_number INTEGER;
ALTER TABLE departments ADD COLUMN phone_extension VARCHAR(10);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE projects ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE employees ADD COLUMN reports_to INTEGER REFERENCES employees(employee_id);
ALTER TABLE employees ADD COLUMN internal_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN tech_stack TEXT;
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE projects ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN complexity_points INTEGER;
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE project_members ADD COLUMN hours_allocated NUMERIC(5, 2);
ALTER TABLE project_members ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN sector VARCHAR(100);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN hvac_zone VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN phase_id INTEGER;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN audit_trail_log TEXT;
ALTER TABLE projects ADD COLUMN last_modified TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN attachments_url TEXT;
ALTER TABLE project_tasks ADD COLUMN feedback_score INTEGER;
ALTER TABLE project_members ADD COLUMN access_level VARCHAR(20);
ALTER TABLE project_members ADD COLUMN primary_contact BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN certification_required BOOLEAN DEFAULT FALSE;