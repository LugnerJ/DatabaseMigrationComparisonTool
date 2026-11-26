DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location_code INTEGER,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    role_level INTEGER
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_rank INTEGER,
    status_code VARCHAR(20),
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    content TEXT,
    created_on TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_assignment VARCHAR(50),
    hours_allocated INTEGER,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN certification_level INTEGER;
ALTER TABLE employees ADD COLUMN linkedin_profile TEXT;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(150);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_level INTEGER;
ALTER TABLE projects ADD COLUMN internal_notes TEXT;
ALTER TABLE projects ADD COLUMN requires_security_clearance BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN region_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN difficulty_rating INTEGER;
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE tasks ADD COLUMN category_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN original_estimate INTEGER;
ALTER TABLE tasks ADD COLUMN blocked_by_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN last_reviewed_by INTEGER;
ALTER TABLE tasks ADD COLUMN review_date TIMESTAMP;
ALTER TABLE tasks ADD COLUMN recurrence_interval VARCHAR(50);
ALTER TABLE tasks ADD COLUMN sprint_number INTEGER;
ALTER TABLE tasks ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN visibility_level INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_emoji VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN edit_history TEXT;
ALTER TABLE task_comments ADD COLUMN file_attachment_path TEXT;
ALTER TABLE project_assignments ADD COLUMN skill_set_used TEXT;
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN assignment_start_date DATE;
ALTER TABLE project_assignments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN reporting_manager_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN access_level_code INTEGER;
ALTER TABLE project_assignments ADD COLUMN office_location_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN laptop_serial_number VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN equipment_issued_date DATE;
ALTER TABLE project_assignments ADD COLUMN security_badge_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN parking_spot_number VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN gym_access_granted BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN cafeteria_meal_plan_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN health_insurance_status BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN tax_form_submitted BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN background_check_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN emergency_evacuation_zone VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN last_compliance_training_date DATE;
ALTER TABLE project_assignments ADD COLUMN professional_license_number VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN union_member_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN travel_allowance_limit NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN corporate_credit_card_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN preferred_work_hours_start TIME;
ALTER TABLE project_assignments ADD COLUMN preferred_work_hours_end TIME;
ALTER TABLE project_assignments ADD COLUMN time_zone_offset VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN hardware_preferences TEXT;
ALTER TABLE project_assignments ADD COLUMN software_license_requirements TEXT;
ALTER TABLE project_assignments ADD COLUMN mentor_assigned_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN peer_buddy_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN probation_end_date DATE;
ALTER TABLE project_assignments ADD COLUMN termination_date DATE;
ALTER TABLE project_assignments ADD COLUMN rehire_eligibility BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN exit_interview_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN alumni_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN sabbatical_remaining_days INTEGER;
ALTER TABLE project_assignments ADD COLUMN vacation_accrual_rate NUMERIC(5, 2);
ALTER TABLE project_assignments ADD COLUMN sick_leave_balance INTEGER;
ALTER TABLE project_assignments ADD COLUMN pension_plan_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN stock_option_grant_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN visa_expiry_date DATE;
ALTER TABLE project_assignments ADD COLUMN work_permit_number VARCHAR(50);