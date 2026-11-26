DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    established_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    internal_code VARCHAR(50)
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    employment_type VARCHAR(50),
    security_level INTEGER
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    total_estimated_hours INTEGER,
    priority_rank INTEGER
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    assignment_date DATE DEFAULT CURRENT_DATE
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT, UPDATE(is_completed) ON tasks TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;

ALTER TABLE departments ADD COLUMN IF NOT EXISTS audit_timestamp TIMESTAMP;
ALTER TABLE employees ADD COLUMN IF NOT EXISTS office_phone VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS category VARCHAR(100);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS notes TEXT;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS hourly_rate NUMERIC(10, 2);

INSERT INTO departments (name, location, budget, established_date, internal_code) VALUES ('Engineering', 'Building A', 500000.00, '2020-01-15', 'ENG-001');
INSERT INTO departments (name, location, budget, established_date, internal_code) VALUES ('Sales', 'Building B', 250000.00, '2020-02-20', 'SAL-002');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, security_level) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', '2021-03-01', 85000.00, 3);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, security_level) VALUES (2, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-04-10', 75000.00, 2);
INSERT INTO projects (department_id, title, start_date, status, total_estimated_hours, priority_rank) VALUES (1, 'Cloud Migration', '2023-01-01', 'In-Progress', 1000, 1);
INSERT INTO tasks (project_id, task_name, assigned_to, deadline, complexity_score) VALUES (1, 'Refactor Legacy Auth', 1, '2023-12-31', 8);

ALTER TABLE departments ADD COLUMN IF NOT EXISTS manager_id INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS managed_by INTEGER;
ALTER TABLE employees ADD COLUMN IF NOT EXISTS department_head_id INTEGER;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS parent_task_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS active_status BOOLEAN;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS region_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS status_code VARCHAR(5);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS phase_number INTEGER;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS priority_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS engagement_type VARCHAR(20);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS office_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS budget_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS version_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS overtime_eligible BOOLEAN;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS capacity_count INTEGER;
ALTER TABLE employees ADD COLUMN IF NOT EXISTS language_code VARCHAR(5);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS owner_id INTEGER;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS flag_urgent BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS contract_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS floor_number INTEGER;
ALTER TABLE employees ADD COLUMN IF NOT EXISTS job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS progress_percentage INTEGER;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS tag_label VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS project_role VARCHAR(50);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS safety_rating INTEGER;
ALTER TABLE employees ADD COLUMN IF NOT EXISTS clearance_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS auto_generate_id BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS billing_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS contact_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS visibility_setting VARCHAR(20);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS sync_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS review_date DATE;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS branch_id VARCHAR(10);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS folder_path VARCHAR(500);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS duration_days INTEGER;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS skills_required VARCHAR(200);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS site_id INTEGER;
ALTER TABLE employees ADD COLUMN IF NOT EXISTS certification_date DATE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS template_id INTEGER;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS reference_link VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS bonus_eligible BOOLEAN;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS building_id VARCHAR(10);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS work_from_home BOOLEAN;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS deployment_region VARCHAR(50);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS dependency_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS resource_type VARCHAR(20)