DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS migration_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER migration_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    salary_grade INTEGER,
    office_location VARCHAR(100)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    budget_allocated NUMERIC(15, 2),
    is_completed BOOLEAN DEFAULT FALSE,
    manager_id INTEGER REFERENCES employees(id)
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description TEXT,
    hours_allocated INTEGER,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    status VARCHAR(50),
    due_date TIMESTAMP WITH TIME ZONE,
    complexity_score INTEGER,
    comments TEXT
);

INSERT INTO departments (name, code, budget) VALUES ('Engineering', 'ENG', 5000000.00);
INSERT INTO departments (name, code, budget) VALUES ('Human Resources', 'HR', 1000000.00);
INSERT INTO departments (name, code, budget) VALUES ('Sales', 'SAL', 2500000.00);

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary_grade) 
VALUES ('John', 'Doe', 'jdoe@company.com', 1, '2020-01-15', 5);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary_grade) 
VALUES ('Jane', 'Smith', 'jsmith@company.com', 1, '2021-03-22', 6);

INSERT INTO projects (title, description, start_date, budget_allocated, manager_id)
VALUES ('Cloud Migration', 'Migrate on-prem servers to AWS', '2023-06-01', 200000.00, 1);

INSERT INTO project_tasks (project_id, task_name, status, due_date, complexity_score)
VALUES (1, 'Initial Audit', 'COMPLETED', '2023-07-01', 3);
INSERT INTO project_tasks (project_id, task_name, status, due_date, complexity_score)
VALUES (1, 'Server Setup', 'IN_PROGRESS', '2023-08-01', 8);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;
GRANT INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_manager;

ALTER TABLE projects ADD COLUMN version_tag VARCHAR(50);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE departments ADD COLUMN regional_office VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN approved_by VARCHAR(100);
ALTER TABLE projects ADD COLUMN internal_audit_required BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE departments ADD COLUMN head_of_department VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN estimated_hours_remaining INTEGER;
ALTER TABLE projects ADD COLUMN primary_tech_stack VARCHAR(255);
ALTER TABLE employees ADD COLUMN remote_work_eligible BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN mailing_address TEXT;
ALTER TABLE project_assignments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN block_reason TEXT;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN department_website VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN full_time_equivalent BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN resolution_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE employees ADD COLUMN professional_certification VARCHAR(255);
ALTER TABLE departments ADD COLUMN audit_cycle_months INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_role_level VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN task_category VARCHAR(50);
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN employment_status_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN public_contact_email VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN time_reporting_method VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN error_code_ref VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_logo_url TEXT;
ALTER TABLE employees ADD COLUMN vacation_days_accrued INTEGER;
ALTER TABLE departments ADD COLUMN manager_report_email VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN qa_verified_by VARCHAR(100);
ALTER TABLE projects ADD COLUMN launch_phase VARCHAR(50);