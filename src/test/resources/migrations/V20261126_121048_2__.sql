DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS worker_user;

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    department_code VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE company_departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(150),
    manager_id INTEGER,
    office_location VARCHAR(200),
    budget NUMERIC(18, 2),
    established_year INTEGER,
    FOREIGN KEY (manager_id) REFERENCES employees(employee_id)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    budget_allocated NUMERIC(18, 2),
    priority_level INTEGER,
    dept_id INTEGER,
    FOREIGN KEY (dept_id) REFERENCES company_departments(department_id)
);

CREATE TABLE project_members (
    membership_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    employee_id INTEGER,
    role_description TEXT,
    assignment_date DATE,
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    assigned_to INTEGER,
    task_description TEXT,
    due_date DATE,
    is_completed BOOLEAN,
    complexity_score INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (assigned_to) REFERENCES employees(employee_id)
);

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER worker_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON company_departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;

GRANT SELECT ON employees TO worker_user;
GRANT SELECT ON company_departments TO worker_user;
GRANT SELECT ON projects TO worker_user;
GRANT SELECT ON project_tasks TO worker_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(200);
ALTER TABLE employees ADD COLUMN profile_summary TEXT;
ALTER TABLE employees ADD COLUMN internal_rating INTEGER;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE employees ADD COLUMN office_extension VARCHAR(20);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);

ALTER TABLE company_departments ADD COLUMN floor_number INTEGER;
ALTER TABLE company_departments ADD COLUMN building_code VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN department_website VARCHAR(500);
ALTER TABLE company_departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE company_departments ADD COLUMN max_headcount INTEGER;
ALTER TABLE company_departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE company_departments ADD COLUMN primary_technology_stack TEXT;
ALTER TABLE company_departments ADD COLUMN service_level_agreement TEXT;
ALTER TABLE company_departments ADD COLUMN audit_notes TEXT;
ALTER TABLE company_departments ADD COLUMN contact_email VARCHAR(255);

ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_scope TEXT;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT;
ALTER TABLE projects ADD COLUMN methodology VARCHAR(100);
ALTER TABLE projects ADD COLUMN resource_allocation_notes TEXT;

ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN blocker_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN peer_review_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN resolution_summary TEXT;
ALTER TABLE project_tasks ADD COLUMN qa_passed BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN sprint_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN effort_estimate_days INTEGER;
ALTER TABLE project_tasks ADD COLUMN business_value_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN technical_debt_incurred BOOLEAN;