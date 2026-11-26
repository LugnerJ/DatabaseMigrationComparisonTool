DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employee_profiles (
    profile_id SERIAL PRIMARY KEY,
    emp_id INTEGER UNIQUE REFERENCES employees(emp_id),
    bio TEXT,
    skills TEXT[],
    years_experience INTEGER DEFAULT 0
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    deadline DATE,
    status VARCHAR(50)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    task_description TEXT,
    priority INTEGER,
    estimated_hours INTEGER
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(100),
    assigned_date DATE
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT, INSERT ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
ALTER TABLE employees ADD COLUMN hire_date DATE DEFAULT CURRENT_DATE;
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE tasks ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE tasks ADD COLUMN updated_at TIMESTAMP;
ALTER TABLE employee_profiles ADD COLUMN internal_rank INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER REFERENCES departments(dept_id);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20) DEFAULT 'medium';
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20) DEFAULT 'public';
ALTER TABLE project_assignments ADD COLUMN is_primary_role BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN office_building VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(100);
ALTER TABLE tasks ADD COLUMN due_time TIME;
ALTER TABLE employee_profiles ADD COLUMN certification_date DATE;
ALTER TABLE employee_profiles ADD COLUMN clearance_level INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN edited BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN approval_date TIMESTAMP;
ALTER TABLE employees ADD COLUMN social_security_hash VARCHAR(255);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER REFERENCES tasks(task_id);
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE employee_profiles ADD COLUMN personal_website VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN audit_trail_id UUID DEFAULT gen_random_uuid();
ALTER TABLE employees ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE departments ADD COLUMN head_of_dept_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE projects ADD COLUMN folder_path VARCHAR(500);
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN active_status_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN region_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN sprint_number INTEGER;
ALTER TABLE employee_profiles ADD COLUMN emergency_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN comment_field VARCHAR(255);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE departments ADD COLUMN working_hours_start TIME DEFAULT '09:00:00';
ALTER TABLE departments ADD COLUMN working_hours_end TIME DEFAULT '17:00:00';
ALTER TABLE projects ADD COLUMN launch_phase VARCHAR(50);
ALTER TABLE tasks ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE employee_profiles ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE project_assignments ADD COLUMN override_access_level INTEGER;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN contact_extension VARCHAR(10);
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE tasks ADD COLUMN external_ticket_reference VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE employee_profiles ADD COLUMN hobby_list TEXT;
ALTER TABLE project_assignments ADD COLUMN notification_preference BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE departments ADD COLUMN building_gate_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN technical_debt_index INTEGER;
ALTER TABLE tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE employee_profiles ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN temporary_access_until TIMESTAMP;
ALTER TABLE employees ADD COLUMN employee_access_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN room_capacity INTEGER;
ALTER TABLE projects ADD COLUMN primary_technology_stack TEXT;
ALTER TABLE tasks ADD COLUMN retry_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_profiles ADD COLUMN security_question_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN delegation_target_id INTEGER;
ALTER TABLE employees ADD COLUMN nationality VARCHAR(100);
ALTER TABLE departments ADD COLUMN department_website VARCHAR(255);
ALTER TABLE projects ADD COLUMN security_zone VARCHAR(50);
ALTER TABLE tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN deleted_by_user_id INTEGER;
ALTER TABLE employee_profiles ADD COLUMN uniform_size VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN history_log_id BIGINT;
ALTER TABLE employees ADD COLUMN signature_path VARCHAR(500);
ALTER TABLE departments ADD COLUMN management_level INTEGER;
ALTER TABLE projects ADD COLUMN completion_percentage NUMERIC(5, 2);
ALTER TABLE tasks ADD COLUMN tag_list TEXT;
ALTER TABLE task_comments ADD COLUMN original_content TEXT;
ALTER TABLE employee_profiles ADD COLUMN blood_donor_status BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN avatar_path VARCHAR(500);
ALTER TABLE departments ADD COLUMN local_time_zone VARCHAR(50);
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE tasks ADD COLUMN effort_estimate_days NUMERIC(4, 1);
ALTER TABLE task_comments ADD COLUMN flagged_for_review BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_profiles ADD COLUMN blood_pressure_last_reading VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN security_clearance_required BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(100);
ALTER TABLE departments ADD COLUMN printer_ip_address VARCHAR(45);
ALTER TABLE projects ADD COLUMN internal_project_code VARCHAR(50);
ALTER TABLE tasks ADD COLUMN blockers_cleared_timestamp TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN read_by_count INTEGER DEFAULT 0;
ALTER TABLE employee_profiles ADD COLUMN shoe_size NUMERIC(3, 1);
ALTER TABLE project_assignments ADD COLUMN access_revocation_date TIMESTAMP;