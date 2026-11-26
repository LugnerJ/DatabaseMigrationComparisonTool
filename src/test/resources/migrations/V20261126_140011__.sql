DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS intern_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100),
    salary INTEGER
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department_id INTEGER REFERENCES departments(department_id),
    priority INTEGER,
    budget_allocated INTEGER,
    manager_id INTEGER REFERENCES employees(employee_id),
    is_confidential BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    title VARCHAR(255),
    description TEXT,
    deadline DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    effort_hours INTEGER,
    complexity_level INTEGER,
    notes TEXT,
    created_by VARCHAR(100),
    updated_at TIMESTAMP
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER intern_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager_user;

GRANT SELECT ON departments TO intern_user;
GRANT SELECT ON projects TO intern_user;
GRANT SELECT ON employees TO intern_user;
GRANT SELECT ON project_tasks TO intern_user;

INSERT INTO departments (name, budget) VALUES ('Engineering', 5000000);
INSERT INTO departments (name, budget) VALUES ('Marketing', 1500000);
INSERT INTO departments (name, budget) VALUES ('Human Resources', 800000);

INSERT INTO employees (first_name, last_name, email, department_id, job_title, salary) 
VALUES ('John', 'Doe', 'john.doe@example.com', 1, 'Senior Engineer', 120000);
INSERT INTO employees (first_name, last_name, email, department_id, job_title, salary) 
VALUES ('Jane', 'Smith', 'jane.smith@example.com', 1, 'Project Manager', 135000);
INSERT INTO employees (first_name, last_name, email, department_id, job_title, salary) 
VALUES ('Alice', 'Brown', 'alice.brown@example.com', 2, 'Marketing Specialist', 95000);

INSERT INTO projects (title, description, start_date, status, department_id, priority, manager_id)
VALUES ('Alpha Upgrade', 'Migrating legacy systems', '2023-01-01', 'In Progress', 1, 1, 2);

INSERT INTO project_tasks (project_id, assigned_to, title, effort_hours, complexity_level)
VALUES (1, 1, 'Database Schema Design', 40, 5);
INSERT INTO project_tasks (project_id, assigned_to, title, effort_hours, complexity_level)
VALUES (1, 1, 'API Documentation', 20, 3);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN tags VARCHAR(255)[];
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN milestone VARCHAR(100);
ALTER TABLE departments ADD COLUMN office_location VARCHAR(255);
ALTER TABLE departments ADD COLUMN division VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN financial_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_cost NUMERIC(12, 2);
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN hours_worked_total INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN performance_rating INTEGER;
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN public_key VARCHAR(255);
ALTER TABLE projects ADD COLUMN private_key VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN approval_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_members ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN clearance_level INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN capacity INTEGER;
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE employees ADD COLUMN office_desk_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN language_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN recurring_pattern VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE project_members ADD COLUMN skills_used TEXT;
ALTER TABLE project_members ADD COLUMN access_start_date DATE;
ALTER TABLE departments ADD COLUMN internal_phone_ext VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN architecture_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN error_log_path TEXT;
ALTER TABLE project_tasks ADD COLUMN retry_count INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN last_login_ip VARCHAR(45);
ALTER TABLE project_members ADD COLUMN auth_token_id VARCHAR(100);
ALTER TABLE departments ADD COLUMN security_level INTEGER;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN certification_level INTEGER;
ALTER TABLE employees ADD COLUMN skills VARCHAR(255)[];