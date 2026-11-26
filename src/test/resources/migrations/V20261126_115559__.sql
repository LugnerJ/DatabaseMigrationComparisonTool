DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS project_viewer;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    salary_grade INTEGER
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    department_id INTEGER REFERENCES departments(department_id),
    priority_level INTEGER,
    total_estimated_hours INTEGER
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(100),
    joined_date DATE
);

CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(100),
    deadline DATE,
    is_completed BOOLEAN
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    milestone_id INTEGER REFERENCES project_milestones(milestone_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    hours_allocated INTEGER,
    start_time TIMESTAMP,
    end_time TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    assignment_date DATE,
    notes TEXT
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_milestones TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO project_viewer;
GRANT SELECT ON employees TO project_viewer;
GRANT SELECT ON projects TO project_viewer;
GRANT SELECT ON project_members TO project_viewer;
GRANT SELECT ON project_milestones TO project_viewer;
GRANT SELECT ON project_tasks TO project_viewer;
GRANT SELECT ON project_assignments TO project_viewer;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN is_urgent BOOLEAN;
ALTER TABLE departments ADD COLUMN is_headquarters BOOLEAN;
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE project_milestones ADD COLUMN progress_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN submission_date TIMESTAMP;
ALTER TABLE departments ADD COLUMN contact_person VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE project_members ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE project_milestones ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN approval_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(50);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(30);
ALTER TABLE projects ADD COLUMN classification_code VARCHAR(10);
ALTER TABLE project_members ADD COLUMN assigned_room_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN documentation_url VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN feedback_text TEXT;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER;
ALTER TABLE projects ADD COLUMN audit_trail_required BOOLEAN;
ALTER TABLE project_members ADD COLUMN equipment_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN fiscal_year INTEGER;
ALTER TABLE project_tasks ADD COLUMN template_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN validation_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(15);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE project_members ADD COLUMN shift_pattern VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN billing_rate NUMERIC(10,2);
ALTER TABLE departments ADD COLUMN management_level INTEGER;
ALTER TABLE employees ADD COLUMN office_space_id INTEGER;
ALTER TABLE projects ADD COLUMN marketing_budget NUMERIC(15,2);
ALTER TABLE project_members ADD COLUMN vehicle_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN compliance_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN is_auto_generated BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN signature_required BOOLEAN;
ALTER TABLE departments ADD COLUMN is_active_status BOOLEAN;
ALTER TABLE employees ADD COLUMN skills_summary TEXT;
ALTER TABLE projects ADD COLUMN version_number VARCHAR(10);
ALTER TABLE project_members ADD COLUMN certification_level VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN target_completion_date DATE;
ALTER TABLE project_tasks ADD COLUMN effort_estimate_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN resource_type VARCHAR(20);
ALTER TABLE departments ADD COLUMN tax_id_number VARCHAR(30);
ALTER TABLE employees ADD COLUMN current_project_id INTEGER;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE project_members ADD COLUMN access_rights_mask INTEGER;
ALTER TABLE project_milestones ADD COLUMN critical_path_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN blocker_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN override_flag BOOLEAN;
ALTER TABLE departments ADD COLUMN last_audit_date DATE;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN archive_flag BOOLEAN;
ALTER TABLE project_members ADD COLUMN log_entry_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN milestone_weight INTEGER;
ALTER TABLE project_tasks ADD COLUMN category_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE departments ADD COLUMN building_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN theme_color VARCHAR(10);
ALTER TABLE project_members ADD COLUMN entry_date TIMESTAMP;
ALTER TABLE project_milestones ADD COLUMN resource_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN validation_date DATE;
ALTER TABLE project_assignments ADD COLUMN remote_work_flag BOOLEAN;