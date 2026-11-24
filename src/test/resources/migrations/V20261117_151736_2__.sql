DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS app_user;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    manager_id INT REFERENCES employees(employee_id),
    budget NUMERIC(15, 2),
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    department_id INT REFERENCES departments(department_id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INT DEFAULT 1,
    description TEXT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role VARCHAR(50),
    assignment_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES employees(employee_id),
    title VARCHAR(255) NOT NULL,
    task_description TEXT,
    due_date DATE,
    estimated_hours INT,
    actual_hours INT DEFAULT 0,
    is_completed BOOLEAN DEFAULT FALSE
);

GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN street_address VARCHAR(255);
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN country VARCHAR(100);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);

ALTER TABLE projects ADD COLUMN progress_percentage INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN audit_log TEXT;
ALTER TABLE projects ADD COLUMN owner_department VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN tag_category VARCHAR(100);
ALTER TABLE projects ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN completion_notes TEXT;

ALTER TABLE project_tasks ADD COLUMN priority_rank INT DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE project_tasks ADD COLUMN is_billed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN reviewer_id INT REFERENCES employees(employee_id);
ALTER TABLE project_tasks ADD COLUMN feedback_score INT;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN labor_cost_rate NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN revision_count INT DEFAULT 0;

ALTER TABLE departments ADD COLUMN parent_department_id INT REFERENCES departments(department_id);
ALTER TABLE departments ADD COLUMN fiscal_year_start DATE;
ALTER TABLE departments ADD COLUMN head_count_quota INT;
ALTER TABLE departments ADD COLUMN secondary_location VARCHAR(100);
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN classification VARCHAR(50);
ALTER TABLE departments ADD COLUMN project_capacity_index INT;
ALTER TABLE departments ADD COLUMN policy_compliance_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN office_building_number INT;
ALTER TABLE departments ADD COLUMN department_head_email VARCHAR(255);