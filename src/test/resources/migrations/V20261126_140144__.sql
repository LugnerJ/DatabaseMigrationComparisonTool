DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS project_details;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS staff_member;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_allocation INTEGER,
    head_of_department VARCHAR(255)
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    department_id INTEGER REFERENCES departments(department_id),
    salary_grade INTEGER,
    status_flag BOOLEAN DEFAULT TRUE
);

CREATE TABLE project_details (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    budget_total INTEGER,
    owner_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES project_details(project_id),
    milestone_name VARCHAR(255),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE employee_tasks (
    task_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    task_description TEXT,
    hours_allocated INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES project_details(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    assigned_date DATE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER staff_member WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_details TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_milestones TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO staff_member;
GRANT SELECT ON employees TO staff_member;
GRANT SELECT ON project_details TO staff_member;
GRANT SELECT, UPDATE(is_completed) ON project_milestones TO staff_member;
GRANT SELECT, INSERT ON employee_tasks TO staff_member;
GRANT SELECT ON project_assignments TO staff_member;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN secondary_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN building_number INTEGER;
ALTER TABLE departments ADD COLUMN floor_level INTEGER;
ALTER TABLE departments ADD COLUMN max_occupancy INTEGER;

ALTER TABLE employees ADD COLUMN middle_initial CHAR(1);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE employees ADD COLUMN manager_id INTEGER;
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN certifications_list TEXT;

ALTER TABLE project_details ADD COLUMN project_type VARCHAR(50);
ALTER TABLE project_details ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_details ADD COLUMN security_level INTEGER;
ALTER TABLE project_details ADD COLUMN project_phase VARCHAR(50);
ALTER TABLE project_details ADD COLUMN documentation_url TEXT;
ALTER TABLE project_details ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE project_details ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE project_details ADD COLUMN stakeholder_email VARCHAR(255);

ALTER TABLE project_milestones ADD COLUMN complexity_factor INTEGER;
ALTER TABLE project_milestones ADD COLUMN resource_dependency TEXT;
ALTER TABLE project_milestones ADD COLUMN verification_code VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE project_milestones ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_milestones ADD COLUMN feedback_notes TEXT;
ALTER TABLE project_milestones ADD COLUMN stakeholder_approval_required BOOLEAN;
ALTER TABLE project_milestones ADD COLUMN priority_weighting INTEGER;

ALTER TABLE employee_tasks ADD COLUMN priority_code INTEGER;
ALTER TABLE employee_tasks ADD COLUMN deadline_timestamp TIMESTAMP;
ALTER TABLE employee_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE employee_tasks ADD COLUMN assignee_notes TEXT;
ALTER TABLE employee_tasks ADD COLUMN review_status VARCHAR(50);
ALTER TABLE employee_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE employee_tasks ADD COLUMN dependencies_list TEXT;
ALTER TABLE employee_tasks ADD COLUMN billing_category VARCHAR(100);

ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN override_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN project_access_level VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN timesheet_code VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN reporting_line VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN skills_required TEXT;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;