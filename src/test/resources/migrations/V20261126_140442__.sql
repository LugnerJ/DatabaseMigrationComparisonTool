DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS employee_user;

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);

CREATE TABLE employee_profiles (
    profile_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    bio TEXT,
    emergency_contact_name VARCHAR(100),
    emergency_contact_phone VARCHAR(20),
    years_of_experience INTEGER,
    certification_level VARCHAR(50)
);

CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) UNIQUE NOT NULL,
    budget_limit NUMERIC(15, 2),
    head_of_department_id INTEGER REFERENCES employees(employee_id),
    office_location VARCHAR(255),
    is_operational BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    department_id INTEGER REFERENCES company_departments(department_id),
    start_date DATE,
    deadline DATE,
    status VARCHAR(50),
    total_estimated_hours INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    task_description TEXT,
    priority_level INTEGER,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE employee_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_profiles TO manager_user;
GRANT SELECT, INSERT, UPDATE ON company_departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;

GRANT SELECT ON employees TO employee_user;
GRANT SELECT ON company_departments TO employee_user;
GRANT SELECT ON projects TO employee_user;
GRANT SELECT ON project_tasks TO employee_user;

INSERT INTO employees (first_name, last_name, email, job_title, salary) VALUES ('John', 'Doe', 'john.doe@example.com', 'Senior Engineer', 95000.00);
INSERT INTO employees (first_name, last_name, email, job_title, salary) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 'Project Manager', 110000.00);

INSERT INTO company_departments (department_name, budget_limit, office_location) VALUES ('Engineering', 500000.00, 'Floor 1');
INSERT INTO company_departments (department_name, budget_limit, office_location) VALUES ('Operations', 300000.00, 'Floor 2');

INSERT INTO projects (project_name, department_id, start_date, deadline, status) VALUES ('Cloud Migration', 1, '2023-01-01', '2023-12-31', 'In Progress');
INSERT INTO projects (project_name, department_id, start_date, deadline, status) VALUES ('Database Optimization', 1, '2023-06-01', '2024-06-01', 'Planned');

INSERT INTO project_tasks (project_id, assigned_to, task_description, priority_level) VALUES (1, 1, 'Setup Terraform modules', 1);
INSERT INTO project_tasks (project_id, assigned_to, task_description, priority_level) VALUES (1, 1, 'Configure security groups', 2);
INSERT INTO project_tasks (project_id, assigned_to, task_description, priority_level) VALUES (2, 1, 'Analyze slow queries', 1);

ALTER TABLE employees ADD COLUMN department_id INTEGER REFERENCES company_departments(department_id);
ALTER TABLE employees ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN estimated_days INTEGER;
ALTER TABLE employee_profiles ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE company_departments ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN seniority_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employee_profiles ADD COLUMN internal_rank INTEGER;
ALTER TABLE company_departments ADD COLUMN region VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_lead VARCHAR(100);
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN complexity_rating INTEGER;
ALTER TABLE employee_profiles ADD COLUMN secondary_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN labels VARCHAR(255);
ALTER TABLE company_departments ADD COLUMN cost_center_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN primary_skill VARCHAR(100);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN effort_units VARCHAR(20);
ALTER TABLE employee_profiles ADD COLUMN emergency_contact_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN language_preference VARCHAR(10);
ALTER TABLE projects ADD COLUMN quality_assurance_lead VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN verification_required BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN vacation_days_balance INTEGER DEFAULT 20;
ALTER TABLE projects ADD COLUMN architecture_type VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN audit_log_ref VARCHAR(100);
ALTER TABLE company_departments ADD COLUMN reporting_line VARCHAR(100);
ALTER TABLE employees ADD COLUMN work_station_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN lifecycle_stage VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN archival_status BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_profiles ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN feedback_score INTEGER;
ALTER TABLE employees ADD COLUMN pension_plan_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_variance NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN tag_list TEXT;
ALTER TABLE employee_profiles ADD COLUMN resume_text TEXT;
ALTER TABLE employees ADD COLUMN salary_currency VARCHAR(5) DEFAULT 'USD';
ALTER TABLE projects ADD COLUMN objective_statement TEXT;
ALTER TABLE project_tasks ADD COLUMN time_tracking_id VARCHAR(100);
ALTER TABLE company_departments ADD COLUMN operating_hours VARCHAR(100);
ALTER TABLE employees ADD COLUMN access_badge_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE employee_profiles ADD COLUMN reference_contacts TEXT;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE company_departments ADD COLUMN fiscal_year_end DATE;
ALTER TABLE employees ADD COLUMN training_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;