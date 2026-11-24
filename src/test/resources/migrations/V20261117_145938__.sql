DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(50)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    title VARCHAR(255),
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    budget_allocated INTEGER
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(emp_id),
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(100),
    assigned_since DATE
);
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager_user;
GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN status VARCHAR(50);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN audit_trail TEXT;
ALTER TABLE projects ADD COLUMN risk_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_status BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN complexity_rating INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN skill_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN manager_approval BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN termination_date DATE;
ALTER TABLE project_assignments ADD COLUMN hourly_rate_override INTEGER;
ALTER TABLE project_assignments ADD COLUMN secondary_role VARCHAR(100);
ALTER TABLE departments ADD COLUMN regional_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN head_of_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(50);
ALTER TABLE departments ADD COLUMN climate_control BOOLEAN;
ALTER TABLE departments ADD COLUMN building_access_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE employees ADD COLUMN travel_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN language_skills TEXT;
ALTER TABLE employees ADD COLUMN remote_work_permitted BOOLEAN;
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE employees ADD COLUMN next_review_date DATE;
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER;
ALTER TABLE projects ADD COLUMN kpi_threshold INTEGER;
ALTER TABLE projects ADD COLUMN delivery_phase VARCHAR(50);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN;
ALTER TABLE projects ADD COLUMN environmental_impact_score INTEGER;
ALTER TABLE projects ADD COLUMN tech_stack_list TEXT;
ALTER TABLE project_tasks ADD COLUMN tag_category VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN last_ping_date DATE;
ALTER TABLE project_tasks ADD COLUMN auto_escalation_enabled BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN notification_preference VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN reminder_interval_minutes INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_reference_id INTEGER;
ALTER TABLE task_comments ADD COLUMN thread_depth INTEGER;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN;
ALTER TABLE task_comments ADD COLUMN flagged_for_review BOOLEAN;
ALTER TABLE task_comments ADD COLUMN original_message_id INTEGER;
ALTER TABLE task_comments ADD COLUMN character_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_allocation_pct INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_active_assignment BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN hardware_requested_flag BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN software_access_granted BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN cubicle_number VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN emergency_contact_ext VARCHAR(10);
ALTER TABLE departments ADD COLUMN annual_audit_scheduled_date DATE;
ALTER TABLE departments ADD COLUMN primary_software_suite VARCHAR(50);
ALTER TABLE departments ADD COLUMN maintenance_window_day VARCHAR(20);
ALTER TABLE departments ADD COLUMN power_consumption_peak INTEGER;
ALTER TABLE departments ADD COLUMN floor_plan_id INTEGER;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN medical_condition_disclosure BOOLEAN;
ALTER TABLE employees ADD COLUMN dietary_restriction_notes TEXT;
ALTER TABLE employees ADD COLUMN preferred_work_station_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN stakeholder_count INTEGER;
ALTER TABLE projects ADD COLUMN external_vendor_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN service_level_agreement_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN archivation_status BOOLEAN;
ALTER TABLE projects ADD COLUMN retention_policy_years INTEGER;