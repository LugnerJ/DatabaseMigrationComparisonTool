DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS worker_user;

CREATE ROLE manager_role;
CREATE ROLE worker_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INT REFERENCES departments(dept_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    role_type VARCHAR(50),
    emergency_contact VARCHAR(255),
    notes TEXT,
    internal_rating INT,
    performance_score FLOAT8
);

CREATE TABLE projects (
    proj_id INT PRIMARY KEY,
    proj_name VARCHAR(255) NOT NULL,
    start_date DATE,
    deadline DATE,
    priority INT,
    status VARCHAR(50),
    owner_id INT REFERENCES employees(emp_id),
    budget_allocated NUMERIC(15, 2),
    description TEXT,
    documentation_url VARCHAR(500),
    is_confidential BOOLEAN DEFAULT FALSE,
    milestone_count INT
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    proj_id INT REFERENCES projects(proj_id),
    task_name VARCHAR(255),
    assignee_id INT REFERENCES employees(emp_id),
    due_date TIMESTAMP,
    task_priority INT,
    task_status VARCHAR(50),
    estimated_hours FLOAT8,
    actual_hours FLOAT8,
    comments TEXT,
    is_blocked BOOLEAN DEFAULT FALSE,
    blocked_reason VARCHAR(255),
    tag_list VARCHAR(255),
    completion_percentage INT,
    last_reviewed_by INT REFERENCES employees(emp_id)
);

ALTER TABLE employees ADD COLUMN manager_id INT REFERENCES employees(emp_id);
ALTER TABLE employees ADD COLUMN department_head_id INT REFERENCES employees(emp_id);
ALTER TABLE employees ADD COLUMN clearance_level INT;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE employees ADD COLUMN social_security_number_hash VARCHAR(255);
ALTER TABLE employees ADD COLUMN office_building_number INT;
ALTER TABLE employees ADD COLUMN desk_number INT;
ALTER TABLE employees ADD COLUMN vacation_days_accrued INT;
ALTER TABLE employees ADD COLUMN sick_days_accrued INT;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN payroll_provider_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN pension_plan_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN bank_account_last_four VARCHAR(4);
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN probationary_period_end DATE;
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN primary_skillset VARCHAR(255);
ALTER TABLE employees ADD COLUMN secondary_skillset VARCHAR(255);
ALTER TABLE employees ADD COLUMN years_of_experience INT;
ALTER TABLE employees ADD COLUMN university_degree VARCHAR(255);

ALTER TABLE projects ADD COLUMN cost_center_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_number VARCHAR(100);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE projects ADD COLUMN internal_audit_required BOOLEAN;
ALTER TABLE projects ADD COLUMN quality_assurance_lead INT REFERENCES employees(emp_id);
ALTER TABLE projects ADD COLUMN security_review_date DATE;
ALTER TABLE projects ADD COLUMN data_classification_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN region_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN client_contact_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_manager_phone VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_manager_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN total_planned_sprints INT;
ALTER TABLE projects ADD COLUMN current_sprint_id INT;
ALTER TABLE projects ADD COLUMN repository_link VARCHAR(500);
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE projects ADD COLUMN infrastructure_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN disaster_recovery_plan_path VARCHAR(500);
ALTER TABLE projects ADD COLUMN risk_assessment_score INT;
ALTER TABLE projects ADD COLUMN approval_date DATE;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_role;
GRANT SELECT ON departments TO worker_user;
GRANT SELECT ON employees TO worker_user;
GRANT SELECT, UPDATE ON projects TO worker_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO worker_user;
GRANT manager_role TO worker_user;