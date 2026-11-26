DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS user_logs;
DROP TABLE IF EXISTS audit_trails;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    role_level INTEGER,
    salary_grade VARCHAR(10)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    title VARCHAR(255),
    due_date TIMESTAMP,
    complexity_score INTEGER,
    estimated_hours NUMERIC(10, 2),
    is_completed BOOLEAN
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(100),
    assignment_date DATE
);

CREATE TABLE user_logs (
    log_id SERIAL PRIMARY KEY,
    username VARCHAR(100),
    action_type VARCHAR(100),
    access_time TIMESTAMP,
    ip_address VARCHAR(45)
);

CREATE TABLE audit_trails (
    audit_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    record_id INTEGER,
    operation VARCHAR(50),
    changed_by VARCHAR(100),
    timestamp TIMESTAMP
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
GRANT SELECT ON audit_trails TO analyst_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Building B', 100000.00);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, role_level) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 5);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, role_level) VALUES (1, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 3);
INSERT INTO projects (department_id, title, description, start_date, status, priority_level) VALUES (1, 'Cloud Migration', 'Migrate on-prem servers to cloud', '2023-01-01', 'In Progress', 1);
INSERT INTO tasks (project_id, employee_id, title, complexity_score, estimated_hours, is_completed) VALUES (1, 1, 'Analyze Infrastructure', 8, 40.00, FALSE);
INSERT INTO tasks (project_id, employee_id, title, complexity_score, estimated_hours, is_completed) VALUES (1, 2, 'Prepare Network', 5, 20.00, FALSE);
INSERT INTO project_assignments (project_id, employee_id, role_name, assignment_date) VALUES (1, 1, 'Lead Architect', '2023-01-01');
INSERT INTO project_assignments (project_id, employee_id, role_name, assignment_date) VALUES (1, 2, 'Network Engineer', '2023-01-02');
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (1, 1, 'Starting phase 1');
INSERT INTO audit_trails (table_name, record_id, operation, changed_by, timestamp) VALUES ('projects', 1, 'INSERT', 'admin', CURRENT_TIMESTAMP);
INSERT INTO audit_trails (table_name, record_id, operation, changed_by, timestamp) VALUES ('tasks', 1, 'INSERT', 'admin', CURRENT_TIMESTAMP);
INSERT INTO user_logs (username, action_type, access_time, ip_address) VALUES ('project_manager_user', 'LOGIN', CURRENT_TIMESTAMP, '192.168.1.1');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN notes TEXT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN urgency_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN status_flags VARCHAR(50);
ALTER TABLE user_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE audit_trails ADD COLUMN old_values TEXT;
ALTER TABLE audit_trails ADD COLUMN new_values TEXT;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER;
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_flag VARCHAR(20);
ALTER TABLE user_logs ADD COLUMN request_method VARCHAR(10);
ALTER TABLE audit_trails ADD COLUMN transaction_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN risk_factor INTEGER;
ALTER TABLE tasks ADD COLUMN priority_weighting NUMERIC(5, 2);
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN;
ALTER TABLE tasks ADD COLUMN resolution_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT;
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(100);
ALTER TABLE audit_trails ADD COLUMN schema_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE tasks ADD COLUMN approval_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE user_logs ADD COLUMN user_agent VARCHAR(500);
ALTER TABLE employees ADD COLUMN retirement_date DATE;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN is_internal BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN exit_reason TEXT;
ALTER TABLE tasks ADD COLUMN dependency_ids TEXT;
ALTER TABLE projects ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_trails ADD COLUMN source_ip VARCHAR(45);
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN hours_allocated NUMERIC(10, 2);
ALTER TABLE tasks ADD COLUMN verification_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_reference_id VARCHAR(100);
ALTER TABLE user_logs ADD COLUMN auth_method VARCHAR(50);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN sub_team_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN ticket_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN external_id VARCHAR(100);
ALTER TABLE audit_trails ADD COLUMN error_log TEXT;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN access_rights_policy TEXT;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(4, 2);
ALTER TABLE project_assignments ADD COLUMN rotation_cycle_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN flag_color VARCHAR(20);
ALTER TABLE projects ADD COLUMN launch_phase VARCHAR(50);
ALTER TABLE user_logs ADD COLUMN latency_ms INTEGER;
ALTER TABLE employees ADD COLUMN salary_review_date DATE;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN feedback_notes TEXT;
ALTER TABLE tasks ADD COLUMN auto_close_enabled BOOLEAN;
ALTER TABLE projects ADD COLUMN template_id INTEGER;
ALTER TABLE audit_trails ADD COLUMN row_data_dump TEXT;
ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE departments ADD COLUMN facility_id INTEGER;
ALTER TABLE task_comments ADD COLUMN reply_to_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN allocation_pct NUMERIC(5, 2);
ALTER TABLE tasks ADD COLUMN recurrence_rule VARCHAR(255);
ALTER TABLE projects ADD COLUMN sustainability_index NUMERIC(5, 2);
ALTER TABLE user_logs ADD COLUMN user_locale VARCHAR(10);
ALTER TABLE employees ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN;
ALTER TABLE task_comments ADD COLUMN signature VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE tasks ADD COLUMN blocking_task_id INTEGER;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE audit_trails ADD COLUMN event_sequence INTEGER;
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN tier_level INTEGER;
ALTER TABLE task_comments ADD COLUMN status_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN target_completion_date DATE;
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(50);
ALTER TABLE user_logs ADD COLUMN device_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_id_number VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE project_assignments ADD COLUMN project_role_code VARCHAR(50);
ALTER TABLE tasks ADD COLUMN workflow_stage_id INTEGER;
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER;
ALTER TABLE audit_trails ADD COLUMN client_app_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN health_status_notes TEXT;
ALTER TABLE departments ADD COLUMN parking_zone VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN supervisor_id INTEGER;
ALTER TABLE tasks ADD COLUMN retry_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN compliance_tags TEXT;
ALTER TABLE user_logs ADD COLUMN request_path VARCHAR(500);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE departments ADD COLUMN floor_area_sqft INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_data TEXT;
ALTER TABLE project_assignments ADD COLUMN work_location_remote BOOLEAN;
ALTER TABLE tasks ADD COLUMN quality_score NUMERIC(3, 1);
ALTER TABLE projects ADD COLUMN industry_sector VARCHAR(100)