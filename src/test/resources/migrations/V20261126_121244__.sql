DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS company_employees;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS project_manager;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE company_employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary_level INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    department_code VARCHAR(10)
);

CREATE TABLE departments (
    dept_code VARCHAR(10) PRIMARY KEY,
    dept_name VARCHAR(100),
    head_of_dept INTEGER,
    budget_allocation INTEGER,
    office_location VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    manager_id INTEGER,
    description TEXT
);

CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    milestone_name VARCHAR(200),
    target_date DATE,
    is_completed BOOLEAN,
    notes TEXT
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    employee_id INTEGER,
    role_title VARCHAR(50),
    hours_allocated INTEGER,
    start_date DATE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    task_name VARCHAR(200),
    assigned_to INTEGER,
    due_date DATE,
    status_code VARCHAR(20),
    complexity_score INTEGER,
    estimated_effort INTEGER
);

GRANT SELECT, INSERT, UPDATE ON company_employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

ALTER TABLE company_employees ADD COLUMN department_group VARCHAR(50);
ALTER TABLE company_employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE company_employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE company_employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE company_employees ADD COLUMN years_of_service INTEGER;
ALTER TABLE company_employees ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE company_employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE company_employees ADD COLUMN internal_rank INTEGER;
ALTER TABLE company_employees ADD COLUMN last_performance_review DATE;
ALTER TABLE company_employees ADD COLUMN base_compensation INTEGER;

ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_rating VARCHAR(10);
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(5);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN compliance_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN secondary_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN archived_status BOOLEAN;
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(50);

ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN tag_category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN flagged_urgent BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN work_completed_percent INTEGER;
ALTER TABLE project_tasks ADD COLUMN time_spent_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN log_entry_date DATE;
ALTER TABLE project_tasks ADD COLUMN feedback_summary TEXT;

ALTER TABLE departments ADD COLUMN phone_extension VARCHAR(10);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN requires_security_clearance BOOLEAN;
ALTER TABLE departments ADD COLUMN parent_department_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_service_unit BOOLEAN;
ALTER TABLE departments ADD COLUMN last_audit_date DATE;
ALTER TABLE departments ADD COLUMN operating_hours_start TIME;
ALTER TABLE departments ADD COLUMN operating_hours_end TIME;
ALTER TABLE departments ADD COLUMN facility_manager_id INTEGER;
ALTER TABLE departments ADD COLUMN building_id INTEGER;

ALTER TABLE project_milestones ADD COLUMN cost_estimate INTEGER;
ALTER TABLE project_milestones ADD COLUMN approval_signoff_date DATE;
ALTER TABLE project_milestones ADD COLUMN phase_code VARCHAR(10);
ALTER TABLE project_milestones ADD COLUMN success_criteria TEXT;
ALTER TABLE project_milestones ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE project_milestones ADD COLUMN stakeholder_feedback TEXT;
ALTER TABLE project_milestones ADD COLUMN version_number VARCHAR(10);
ALTER TABLE project_milestones ADD COLUMN deployment_required BOOLEAN;
ALTER TABLE project_milestones ADD COLUMN documentation_link TEXT;
ALTER TABLE project_milestones ADD COLUMN assigned_department_code VARCHAR(10);