DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS system_audit_logs;
DROP USER IF EXISTS admin_user;
DROP USER IF EXISTS reader_user;
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reader_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employee_profiles (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    performance_score INTEGER,
    biography TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES employee_profiles(employee_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    deadline DATE,
    priority INTEGER,
    status VARCHAR(50)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employee_profiles(employee_id),
    role VARCHAR(100),
    joined_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employee_profiles(employee_id),
    title VARCHAR(255),
    estimated_hours INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    task_sequence INTEGER
);
CREATE TABLE system_audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    event_description TEXT,
    actor_name VARCHAR(100),
    occurred_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Human Resources', 150000.00);
INSERT INTO employee_profiles (department_id, first_name, last_name, email, performance_score) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 95);
INSERT INTO employee_profiles (department_id, first_name, last_name, email, performance_score) VALUES (1, 'Bob', 'Jones', 'bob@company.com', 88);
INSERT INTO projects (owner_id, title, status) VALUES (1, 'Migration V2', 'In Progress');
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Setup Database', 10);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Configure Roles', 5);
GRANT SELECT ON ALL TABLES IN SCHEMA public TO reader_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO admin_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO admin_user;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN office_floor INTEGER;
ALTER TABLE departments ADD COLUMN contact_extension INTEGER;
ALTER TABLE departments ADD COLUMN needs_approval BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN last_audit_date DATE;
ALTER TABLE departments ADD COLUMN head_manager_id INTEGER;
ALTER TABLE departments ADD COLUMN secondary_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN active_status_flag BOOLEAN;
ALTER TABLE departments ADD COLUMN department_tag VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employee_profiles ADD COLUMN emergency_contact_phone VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN social_security_id VARCHAR(20);
ALTER TABLE employee_profiles ADD COLUMN office_room_number VARCHAR(20);
ALTER TABLE employee_profiles ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE employee_profiles ADD COLUMN favorite_language VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN certifications_list TEXT;
ALTER TABLE employee_profiles ADD COLUMN clearance_level INTEGER;
ALTER TABLE employee_profiles ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN work_anniversary DATE;
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE projects ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN kickoff_date DATE;
ALTER TABLE projects ADD COLUMN project_logo_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN language_used VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_public_facing BOOLEAN;
ALTER TABLE projects ADD COLUMN archived_status BOOLEAN;
ALTER TABLE projects ADD COLUMN department_assignment_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours_spent INTEGER;
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_level_numeric INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN creator_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN verification_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN category_tag VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE system_audit_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE system_audit_logs ADD COLUMN ip_address VARCHAR(50);
ALTER TABLE system_audit_logs ADD COLUMN user_agent VARCHAR(500);
ALTER TABLE system_audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE system_audit_logs ADD COLUMN affected_table VARCHAR(50);
ALTER TABLE system_audit_logs ADD COLUMN raw_payload TEXT;
ALTER TABLE system_audit_logs ADD COLUMN retry_count INTEGER;
ALTER TABLE system_audit_logs ADD COLUMN status_code INTEGER;
ALTER TABLE system_audit_logs ADD COLUMN environment_name VARCHAR(20);
ALTER TABLE system_audit_logs ADD COLUMN request_id UUID;