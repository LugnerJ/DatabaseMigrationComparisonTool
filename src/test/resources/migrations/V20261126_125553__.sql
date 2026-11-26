DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_role;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_role WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    description TEXT
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    status VARCHAR(50),
    metadata_info TEXT
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    lead_id INTEGER REFERENCES employees(id),
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    total_budget NUMERIC(15, 2),
    notes TEXT,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(id),
    due_date DATE,
    status VARCHAR(50),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    complexity_level INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    comments TEXT
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_name VARCHAR(100),
    assigned_date DATE,
    allocation_percentage INTEGER,
    is_lead BOOLEAN DEFAULT FALSE
);
INSERT INTO departments (name, budget, description) VALUES ('Engineering', 500000.00, 'Core software development team');
INSERT INTO departments (name, budget, description) VALUES ('Design', 200000.00, 'UI and UX design department');
INSERT INTO employees (department_id, full_name, email, hire_date, salary, status) VALUES (1, 'Alice Smith', 'alice@company.com', '2020-01-15', 95000, 'active');
INSERT INTO employees (department_id, full_name, email, hire_date, salary, status) VALUES (1, 'Bob Johnson', 'bob@company.com', '2021-03-22', 88000, 'active');
INSERT INTO projects (lead_id, project_name, start_date, end_date, priority, total_budget) VALUES (1, 'Cloud Migration', '2023-06-01', '2024-06-01', 1, 150000.00);
INSERT INTO tasks (project_id, title, description, assigned_to, due_date, status, estimated_hours) VALUES (1, 'Database Schema Design', 'Draft initial structure', 2, '2023-07-01', 'in_progress', 40);
INSERT INTO tasks (project_id, title, description, assigned_to, due_date, status, estimated_hours) VALUES (1, 'API Integration', 'Connect internal services', 1, '2023-08-01', 'pending', 60);
INSERT INTO project_assignments (project_id, employee_id, role_name, assigned_date, allocation_percentage) VALUES (1, 1, 'Project Lead', '2023-06-01', 100);
INSERT INTO project_assignments (project_id, employee_id, role_name, assigned_date, allocation_percentage) VALUES (1, 2, 'Backend Dev', '2023-06-01', 100);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_role;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE tasks ADD COLUMN severity_rating INTEGER;
ALTER TABLE departments ADD COLUMN office_location VARCHAR(100);
ALTER TABLE employees ALTER COLUMN status SET DEFAULT 'active';
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE tasks ALTER COLUMN status SET DEFAULT 'new';
ALTER TABLE project_assignments ALTER COLUMN allocation_percentage SET DEFAULT 0;
ALTER TABLE tasks ADD COLUMN last_reviewed_by VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN head_manager_id INTEGER;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN skill_set TEXT;
ALTER TABLE tasks ADD COLUMN verification_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN security_level INTEGER;
ALTER TABLE departments ADD COLUMN department_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN annual_review_month INTEGER;
ALTER TABLE employees ADD COLUMN bank_account_details VARCHAR(255);
ALTER TABLE tasks ADD COLUMN priority_rank INTEGER;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE tasks ADD COLUMN effort_estimate_days INTEGER;
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN primary_language VARCHAR(50);
ALTER TABLE tasks ADD COLUMN environment_target VARCHAR(50);
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE tasks ADD COLUMN rollback_plan TEXT;
ALTER TABLE projects ADD COLUMN phase_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE tasks ADD COLUMN dependencies_list TEXT;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE projects ADD COLUMN sustainability_impact TEXT;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE tasks ADD COLUMN archived_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN project_sponsor VARCHAR(255);
ALTER TABLE departments ADD COLUMN internal_mail_stop VARCHAR(50);
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(10);
ALTER TABLE tasks ADD COLUMN feedback_summary TEXT;
ALTER TABLE projects ADD COLUMN market_sector VARCHAR(100);
ALTER TABLE departments ADD COLUMN meeting_room_id INTEGER;
ALTER TABLE employees ADD COLUMN uniform_size VARCHAR(10);
ALTER TABLE tasks ADD COLUMN approval_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN legacy_system_ref VARCHAR(100);
ALTER TABLE departments ADD COLUMN accounting_gl_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE projects ADD COLUMN project_tags TEXT;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN license_number VARCHAR(50);
ALTER TABLE tasks ADD COLUMN task_category VARCHAR(50);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE departments ADD COLUMN operating_hours_start TIME;
ALTER TABLE employees ADD COLUMN current_project_id INTEGER;
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE projects ADD COLUMN version_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN maintenance_day VARCHAR(20);
ALTER TABLE employees ADD COLUMN vacation_days_accrued INTEGER;
ALTER TABLE tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN infrastructure_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN printer_ip VARCHAR(50);
ALTER TABLE employees ADD COLUMN performance_score INTEGER;
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE projects ADD COLUMN project_visibility VARCHAR(50);
ALTER TABLE departments ADD COLUMN wifi_ssid VARCHAR(100);
ALTER TABLE employees ADD COLUMN shift_type VARCHAR(20);
ALTER TABLE tasks ADD COLUMN task_owner_id INTEGER;
ALTER TABLE projects ADD COLUMN regulatory_body VARCHAR(100);
ALTER TABLE departments ADD COLUMN desk_count INTEGER;
ALTER TABLE employees ADD COLUMN access_badge_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN estimated_budget_impact NUMERIC(10, 2);
ALTER TABLE projects ADD COLUMN quality_assurance_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN cleanup_schedule_date DATE;
ALTER TABLE employees ADD COLUMN skill_tags TEXT;
ALTER TABLE tasks ADD COLUMN milestone_id INTEGER;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN external_audit_date DATE;
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE tasks ADD COLUMN is_recurring BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN deployment_region VARCHAR(50);
ALTER TABLE departments ADD COLUMN security_camera_count INTEGER;
ALTER TABLE employees ADD COLUMN union_member BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN completion_verification_user_id INTEGER;
ALTER TABLE projects ADD COLUMN audit_trail_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN door_access_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN last_login_date TIMESTAMP;
ALTER TABLE tasks ADD COLUMN validation_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN utility_provider VARCHAR(100);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE tasks ADD COLUMN original_due_date DATE;
ALTER TABLE projects ADD COLUMN cost_allocation_percent NUMERIC(5, 2);