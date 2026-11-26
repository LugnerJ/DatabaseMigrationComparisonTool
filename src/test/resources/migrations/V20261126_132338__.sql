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
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100),
    department_id INTEGER
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) UNIQUE,
    location VARCHAR(100),
    budget INTEGER,
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) UNIQUE,
    start_date DATE,
    end_date DATE,
    budget_allocated INTEGER,
    status VARCHAR(50) DEFAULT 'planned',
    priority_level INTEGER
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_in_project VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    severity_rank INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (department_name, location, budget) VALUES ('Engineering', 'New York', 500000);
INSERT INTO departments (department_name, location, budget) VALUES ('Sales', 'London', 300000);
INSERT INTO departments (department_name, location, budget) VALUES ('HR', 'Berlin', 150000);

INSERT INTO employees (first_name, last_name, email, salary, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', 85000, 'Lead Developer');
INSERT INTO employees (first_name, last_name, email, salary, job_title) VALUES ('Bob', 'Johnson', 'bob@company.com', 60000, 'HR Specialist');
INSERT INTO employees (first_name, last_name, email, salary, job_title) VALUES ('Charlie', 'Davis', 'charlie@company.com', 75000, 'Sales Lead');

INSERT INTO projects (project_name, start_date, end_date, budget_allocated, priority_level) VALUES ('Alpha', '2023-01-01', '2023-12-31', 100000, 1);
INSERT INTO projects (project_name, start_date, end_date, budget_allocated, priority_level) VALUES ('Beta', '2023-06-01', '2024-06-01', 50000, 2);

INSERT INTO project_tasks (project_id, task_description, estimated_hours, severity_rank) VALUES (1, 'Design architecture', 40, 1);
INSERT INTO project_tasks (project_id, task_description, estimated_hours, severity_rank) VALUES (1, 'Develop API', 120, 1);
INSERT INTO project_tasks (project_id, task_description, estimated_hours, severity_rank) VALUES (2, 'Draft proposal', 20, 3);
INSERT INTO project_tasks (project_id, task_description, estimated_hours, severity_rank) VALUES (2, 'Client meetings', 30, 2);

INSERT INTO project_members (project_id, employee_id, role_in_project) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, employee_id, role_in_project) VALUES (2, 3, 'Account Manager');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE departments ADD COLUMN office_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE employees ADD COLUMN bonus_percentage NUMERIC(5,2);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_members ADD COLUMN hours_logged INTEGER;
ALTER TABLE project_members ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN building_number INTEGER;
ALTER TABLE departments ADD COLUMN has_parking BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_level INTEGER;
ALTER TABLE projects ADD COLUMN tech_stack TEXT;
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE project_tasks ADD COLUMN review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN hourly_rate INTEGER;
ALTER TABLE project_members ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN head_count_limit INTEGER;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN department_owner INTEGER;
ALTER TABLE project_tasks ADD COLUMN resource_group VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN automation_level INTEGER;
ALTER TABLE project_members ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE project_members ADD COLUMN weekly_availability INTEGER;
ALTER TABLE departments ADD COLUMN security_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN floor_level INTEGER;
ALTER TABLE employees ADD COLUMN base_salary_adjustment NUMERIC(10,2);
ALTER TABLE employees ADD COLUMN work_arrangement VARCHAR(50);
ALTER TABLE projects ADD COLUMN language_primary VARCHAR(50);
ALTER TABLE projects ADD COLUMN license_key VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN batch_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE project_members ADD COLUMN team_lead_id INTEGER;
ALTER TABLE project_members ADD COLUMN access_level VARCHAR(50);
ALTER TABLE departments ADD COLUMN accounting_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN facility_manager VARCHAR(100)