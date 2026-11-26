DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget_code INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_name VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    office_floor INTEGER,
    capacity INTEGER
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(255) NOT NULL,
    last_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(dept_id),
    job_title VARCHAR(100),
    years_of_experience INTEGER,
    phone_number VARCHAR(50),
    emergency_contact VARCHAR(255),
    is_full_time BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(dept_id),
    priority_level INTEGER,
    budget_allocated INTEGER,
    is_internal BOOLEAN,
    project_lead VARCHAR(255),
    status VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER,
    review_required BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(emp_id),
    assignment_date DATE,
    role_description VARCHAR(255),
    hours_per_week INTEGER,
    is_lead BOOLEAN DEFAULT FALSE,
    special_access_level INTEGER,
    notes TEXT,
    assignment_status VARCHAR(50)
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN office_building_number INTEGER;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_id_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE employees ADD COLUMN vacation_days_accrued INTEGER;
ALTER TABLE employees ADD COLUMN emergency_phone_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN personal_web_url VARCHAR(500);

ALTER TABLE projects ADD COLUMN version_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN license_type VARCHAR(100);
ALTER TABLE projects ADD COLUMN git_repository_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(255);
ALTER TABLE projects ADD COLUMN stakeholder_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN maintenance_mode BOOLEAN;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN audit_compliance_status BOOLEAN;
ALTER TABLE projects ADD COLUMN last_deployment_date TIMESTAMP;

ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN quality_assurance_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_cost INTEGER;
ALTER TABLE project_tasks ADD COLUMN resource_requirements TEXT;
ALTER TABLE project_tasks ADD COLUMN sprint_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN ticket_reference_number VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN verification_code VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN feedback_required BOOLEAN;

ALTER TABLE departments ADD COLUMN regional_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN division_head_id INTEGER;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE departments ADD COLUMN building_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN internal_phone_extension VARCHAR(20);
ALTER TABLE departments ADD COLUMN iso_certification_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN financial_quarter_target INTEGER;
ALTER TABLE departments ADD COLUMN meeting_room_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN parking_zone_assignment VARCHAR(50);
ALTER TABLE departments ADD COLUMN corporate_strategy_alignment_score INTEGER;