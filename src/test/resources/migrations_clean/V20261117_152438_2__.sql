DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_attachments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS developer_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_code VARCHAR(20) UNIQUE NOT NULL,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department_id INTEGER REFERENCES departments(id)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority SMALLINT,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    employee_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_attachments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    file_name VARCHAR(255),
    file_path VARCHAR(512),
    uploaded_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO manager_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT INSERT ON task_comments TO developer_user;
INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 5000000.00);
INSERT INTO departments (name, location, budget) VALUES ('Design', 'San Francisco', 2000000.00);
INSERT INTO employees (first_name, last_name, email, department_id, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, job_title) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 'Junior Developer');
INSERT INTO projects (project_code, project_name, start_date, status, department_id) VALUES ('PRJ-001', 'Cloud Migration', '2023-01-01', 'In Progress', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Refactor Database', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 2, 'Update Documentation', 3);
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (1, 1, 'Starting database refactor now.');
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (1, 2, 'Blocked by authentication service.');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 2, 'Contributor');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(id);
ALTER TABLE projects ADD COLUMN priority_level SMALLINT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE task_attachments ADD COLUMN file_size_bytes BIGINT;
ALTER TABLE task_attachments ADD COLUMN content_type VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN head_of_department INTEGER REFERENCES employees(id);
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN profile_picture_url TEXT;
ALTER TABLE project_assignments ADD COLUMN is_primary_assignment BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER REFERENCES project_tasks(id);
ALTER TABLE project_tasks ADD COLUMN audit_trail TEXT;
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE employees ADD COLUMN security_clearance_level SMALLINT;
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE task_attachments ADD COLUMN hash_checksum VARCHAR(64);
ALTER TABLE projects ADD COLUMN stakeholders TEXT;
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN completion_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN edited BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN assignment_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE departments ADD COLUMN building_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE task_attachments ADD COLUMN creator_id INTEGER REFERENCES employees(id);
ALTER TABLE employees ADD COLUMN bank_account_iban VARCHAR(34);
ALTER TABLE projects ADD COLUMN client_reference_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN milestone_name VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN duration_months INTEGER;
ALTER TABLE employees ADD COLUMN tax_id_number VARCHAR(50);
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN feedback_summary TEXT;
ALTER TABLE task_attachments ADD COLUMN encryption_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN percentage_allocation INTEGER;
ALTER TABLE employees ADD COLUMN language_preference VARCHAR(10);
ALTER TABLE departments ADD COLUMN remote_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN quality_assurance_status VARCHAR(50);
ALTER TABLE task_attachments ADD COLUMN description TEXT;
ALTER TABLE task_comments ADD COLUMN visible_to_client BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE employees ADD COLUMN badge_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER REFERENCES departments(id);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE task_attachments ADD COLUMN version_number VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN metadata TEXT;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN contact_extension VARCHAR(10);
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE task_attachments ADD COLUMN storage_location VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE project_assignments ADD COLUMN project_manager_notes TEXT;
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN department_head_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN regulatory_compliance_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN effort_estimate_type VARCHAR(20);
ALTER TABLE task_attachments ADD COLUMN scanner_result TEXT;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_assignments ADD COLUMN supervisor_id INTEGER REFERENCES employees(id);
ALTER TABLE employees ADD COLUMN nickname VARCHAR(50);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN revenue_projection NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE task_attachments ADD COLUMN access_control_list TEXT;
ALTER TABLE task_comments ADD COLUMN delete_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN current_manager_id INTEGER REFERENCES employees(id);
ALTER TABLE departments ADD COLUMN fax_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER REFERENCES project_tasks(id);
ALTER TABLE task_attachments ADD COLUMN upload_method VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN reply_to_comment_id INTEGER REFERENCES task_comments(id);
ALTER TABLE project_assignments ADD COLUMN leave_date DATE;
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE departments ADD COLUMN facility_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_phase VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependency_type VARCHAR(20);
ALTER TABLE task_attachments ADD COLUMN original_file_name VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN urgency_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_id_reference VARCHAR(50);
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN sector VARCHAR(50);
ALTER TABLE projects ADD COLUMN environmental_impact_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN time_logged_total INTERVAL;
ALTER TABLE task_attachments ADD COLUMN archival_date DATE;
ALTER TABLE task_comments ADD COLUMN system_message BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN bonus_percentage INTEGER;
ALTER TABLE employees ADD COLUMN union_member BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN budget_fiscal_year INTEGER;
ALTER TABLE projects ADD COLUMN sustainability_rating VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN verification_code VARCHAR(20);
ALTER TABLE task_attachments ADD COLUMN file_extension VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN author_ip_mask VARCHAR(45);
ALTER TABLE project_assignments ADD COLUMN project_role_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN work_permit_expiry DATE;
ALTER TABLE departments ADD COLUMN secondary_location VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_type VARCHAR(50)