DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS service_app;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    salary NUMERIC(12, 2),
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    description TEXT,
    priority INTEGER
);
CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE,
    assignee_id INTEGER REFERENCES employees(employee_id)
);
GRANT SELECT, INSERT, UPDATE ON departments TO service_app;
GRANT SELECT, INSERT, UPDATE ON employees TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;
INSERT INTO departments (department_id, name, budget, location) VALUES (1, 'Engineering', 500000.00, 'Building A');
INSERT INTO departments (department_id, name, budget, location) VALUES (2, 'Marketing', 200000.00, 'Building B');
INSERT INTO departments (department_id, name, budget, location) VALUES (3, 'HR', 100000.00, 'Building C');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary, hire_date, job_title) VALUES (1, 'Alice', 'Smith', 'alice@example.com', 1, 85000.00, '2020-01-15', 'Lead Dev');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary, hire_date, job_title) VALUES (2, 'Bob', 'Jones', 'bob@example.com', 1, 75000.00, '2021-03-22', 'Dev');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary, hire_date, job_title) VALUES (3, 'Charlie', 'Brown', 'charlie@example.com', 2, 60000.00, '2022-05-10', 'Manager');
INSERT INTO projects (project_id, title, status, priority) VALUES (101, 'Data Migration', 'In Progress', 1);
INSERT INTO projects (project_id, title, status, priority) VALUES (102, 'API Redesign', 'Planned', 2);
INSERT INTO project_members (project_id, employee_id, role) VALUES (101, 1, 'Architect');
INSERT INTO project_members (project_id, employee_id, role) VALUES (101, 2, 'Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (102, 1, 'Lead');
INSERT INTO project_tasks (task_id, project_id, title, estimated_hours, assignee_id) VALUES (501, 101, 'Database Schema', 40, 1);
INSERT INTO project_tasks (task_id, project_id, title, estimated_hours, assignee_id) VALUES (502, 101, 'Data Cleaning', 60, 2);
INSERT INTO project_tasks (task_id, project_id, title, estimated_hours, assignee_id) VALUES (503, 102, 'API Gateway', 80, 1);
INSERT INTO project_tasks (task_id, project_id, title, estimated_hours, assignee_id) VALUES (504, 102, 'Auth Module', 30, 2);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN difficulty_level INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN tag_label VARCHAR(50);
ALTER TABLE departments ADD COLUMN regional_office BOOLEAN;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER REFERENCES project_tasks(task_id);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN audit_trail TEXT;
ALTER TABLE departments ADD COLUMN mailing_address TEXT;
ALTER TABLE project_tasks ADD COLUMN iteration_number INTEGER;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN active_status BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN sustainability_flag BOOLEAN;
ALTER TABLE departments ADD COLUMN sector_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_rank INTEGER;
ALTER TABLE employees ADD COLUMN bank_account VARCHAR(50);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN note_content TEXT;
ALTER TABLE employees ADD COLUMN gender VARCHAR(20);
ALTER TABLE projects ADD COLUMN vendor_ref VARCHAR(100);
ALTER TABLE departments ADD COLUMN facility_type VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN version_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN work_hours_week INTEGER;
ALTER TABLE projects ADD COLUMN approval_date DATE;
ALTER TABLE departments ADD COLUMN capacity INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE employees ADD COLUMN health_insurance_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE departments ADD COLUMN environmental_rating VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE employees ADD COLUMN last_login_time TIMESTAMP;
ALTER TABLE projects ADD COLUMN archive_status BOOLEAN;
ALTER TABLE departments ADD COLUMN legacy_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN owner_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE employees ADD COLUMN office_room_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE departments ADD COLUMN safety_clearance_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN attachment_path TEXT;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(100);
ALTER TABLE departments ADD COLUMN energy_source VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN milestone_marker BOOLEAN;