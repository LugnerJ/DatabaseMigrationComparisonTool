DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS intern_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    description TEXT
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    status VARCHAR(50) DEFAULT 'open',
    due_date DATE,
    assigned_to INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100)
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER intern_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager_user;

GRANT SELECT ON departments TO intern_user;
GRANT SELECT ON employees TO intern_user;
GRANT SELECT ON projects TO intern_user;
GRANT SELECT ON tasks TO intern_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 5000000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'San Francisco', 2000000.00);

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'John', 'Doe', 'john.doe@example.com', '2020-01-15', 95000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Jane', 'Smith', 'jane.smith@example.com', '2021-03-22', 105000);

INSERT INTO projects (name, start_date, priority, description) VALUES ('Database Migration', '2023-01-01', 5, 'Migrating old systems to PostgreSQL');
INSERT INTO projects (name, start_date, priority, description) VALUES ('Website Redesign', '2023-06-01', 3, 'Modernizing the company website');

INSERT INTO tasks (project_id, title, status, assigned_to) VALUES (1, 'Schema Design', 'completed', 1);
INSERT INTO tasks (project_id, title, status, assigned_to) VALUES (1, 'Data Import', 'in-progress', 2);

INSERT INTO task_comments (task_id, comment_text) VALUES (1, 'Initial design finalized.');
INSERT INTO task_comments (task_id, comment_text) VALUES (2, 'Waiting for clean data.');

INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 2, 'Developer');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN assigned_date DATE DEFAULT CURRENT_DATE;
ALTER TABLE task_comments ADD COLUMN author_id INTEGER;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN total_budget NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN department_id INTEGER;
ALTER TABLE tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE departments ADD COLUMN head_of_dept_id INTEGER;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE projects ADD COLUMN status_label VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN importance_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(100);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE task_comments ADD COLUMN revision_number INTEGER;
ALTER TABLE project_assignments ADD COLUMN bonus_amount NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN internal_phone_ext INTEGER;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE tasks ADD COLUMN review_required BOOLEAN;
ALTER TABLE task_comments ADD COLUMN sentiment_analysis TEXT;
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(50);
ALTER TABLE departments ADD COLUMN emergency_exit_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN parking_spot_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE tasks ADD COLUMN quality_assurance_score INTEGER;
ALTER TABLE task_comments ADD COLUMN time_spent_minutes INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_lead_status BOOLEAN;
ALTER TABLE departments ADD COLUMN server_cluster_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN health_insurance_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE task_comments ADD COLUMN reference_url TEXT;
ALTER TABLE project_assignments ADD COLUMN vacation_entitlement INTEGER;
ALTER TABLE departments ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN gym_membership_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_rating VARCHAR(20);
ALTER TABLE tasks ADD COLUMN environment VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN attachments_present BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN start_time TIME;
ALTER TABLE departments ADD COLUMN cleaning_service_vendor VARCHAR(100);
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE projects ADD COLUMN audit_trail_ref VARCHAR(100);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE task_comments ADD COLUMN feedback_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN laptop_serial_number VARCHAR(100);
ALTER TABLE departments ADD COLUMN vpn_subnet VARCHAR(50);
ALTER TABLE employees ADD COLUMN work_from_home_eligible BOOLEAN;
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN verification_code VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN display_color VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN desk_location VARCHAR(50);
ALTER TABLE departments ADD COLUMN power_consumption_kwh NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN LinkedIn_url TEXT;
ALTER TABLE projects ADD COLUMN marketing_campaign_id VARCHAR(100);
ALTER TABLE tasks ADD COLUMN auto_close_enabled BOOLEAN;
ALTER TABLE task_comments ADD COLUMN notification_sent BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN clearance_level INTEGER;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE tasks ADD COLUMN escalation_path VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN flag_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN secondary_role VARCHAR(100);
ALTER TABLE departments ADD COLUMN room_capacity INTEGER;
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE projects ADD COLUMN archive_reason TEXT;
ALTER TABLE tasks ADD COLUMN last_updated_by INTEGER;
ALTER TABLE task_comments ADD COLUMN edited_timestamp TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN project_manager_id INTEGER;
ALTER TABLE departments ADD COLUMN cooling_system_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN skills_summary TEXT;
ALTER TABLE projects ADD COLUMN maintenance_mode BOOLEAN;
ALTER TABLE tasks ADD COLUMN archival_status VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN pinned_status BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN;
ALTER TABLE departments ADD COLUMN access_control_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN primary_stakeholder VARCHAR(255);
ALTER TABLE tasks ADD COLUMN work_item_type VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN visibility_setting VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN travel_allowance NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN maintenance_schedule VARCHAR(100);
ALTER TABLE employees ADD COLUMN home_office_address TEXT;
ALTER TABLE projects ADD COLUMN governance_policy_id VARCHAR(100);
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE task_comments ADD COLUMN auto_save_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE departments ADD COLUMN safety_audit_score INTEGER;
ALTER TABLE employees ADD COLUMN background_check_date DATE;
ALTER TABLE projects ADD COLUMN feedback_loop_enabled BOOLEAN;
ALTER TABLE tasks ADD COLUMN effort_estimate_points INTEGER;
ALTER TABLE task_comments ADD COLUMN threaded_parent_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN mentor_id INTEGER;
ALTER TABLE departments ADD COLUMN climate_zone VARCHAR(50);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE task_comments ADD COLUMN signature_required BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN work_arrangement VARCHAR(50)