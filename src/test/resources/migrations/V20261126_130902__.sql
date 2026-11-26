DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location_code INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    role_level INTEGER
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    lead_employee_id INTEGER REFERENCES employees(employee_id),
    priority_score INTEGER
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    comment_body TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    assignment_role VARCHAR(100),
    hours_allocated INTEGER
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON tasks TO data_analyst;
GRANT SELECT ON task_comments TO data_analyst;
INSERT INTO departments (department_name, budget, location_code) VALUES ('Engineering', 500000.00, 101);
INSERT INTO departments (department_name, budget, location_code) VALUES ('Marketing', 250000.00, 102);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, role_level) VALUES ('Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000, 1, 3);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, role_level) VALUES ('Bob', 'Jones', 'bob@company.com', '2021-03-22', 72000, 1, 2);
INSERT INTO projects (project_name, start_date, end_date, status, lead_employee_id, priority_score) VALUES ('Alpha', '2023-01-01', '2023-12-31', 'active', 1, 10);
INSERT INTO tasks (project_id, title, description, assigned_to, due_date, estimated_hours) VALUES (1, 'Database Design', 'Draft the schema for new project', 2, '2023-05-01', 40);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE tasks ADD COLUMN complexity_rating INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_level INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE project_assignments ADD COLUMN billable BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN utilization_rate INTEGER;
INSERT INTO task_comments (task_id, author_id, comment_body, visibility_level) VALUES (1, 1, 'Initial phase looks good', 1);
INSERT INTO project_assignments (project_id, employee_id, assignment_role, hours_allocated, billable) VALUES (1, 2, 'Developer', 160, TRUE);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN budget_override NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN security_clearance_required BOOLEAN;
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN contractor_id INTEGER;
ALTER TABLE employees ADD COLUMN linkedin_profile VARCHAR(500);
ALTER TABLE employees ADD COLUMN office_desk_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN customer_segment VARCHAR(100);
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN penalty_fee NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN health_insurance_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN legal_compliance_check BOOLEAN;
ALTER TABLE tasks ADD COLUMN recurring BOOLEAN;
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE task_comments ADD COLUMN pinned BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN work_anniversary DATE;
ALTER TABLE employees ADD COLUMN emergency_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN owner_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE departments ADD COLUMN floor_area_sqft INTEGER;
ALTER TABLE task_comments ADD COLUMN flagged_for_review BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN remote_allowed BOOLEAN;
ALTER TABLE employees ADD COLUMN home_address VARCHAR(500);
ALTER TABLE employees ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER REFERENCES tasks(task_id);
ALTER TABLE departments ADD COLUMN head_office_id INTEGER;
ALTER TABLE task_comments ADD COLUMN thread_depth INTEGER;
ALTER TABLE project_assignments ADD COLUMN vacation_entitlement INTEGER;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(100);
ALTER TABLE projects ADD COLUMN sustainability_score INTEGER;
ALTER TABLE tasks ADD COLUMN effort_estimate INTEGER;
ALTER TABLE departments ADD COLUMN energy_rating VARCHAR(5);
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN travel_required BOOLEAN;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN t_shirt_size VARCHAR(5);
ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(100);
ALTER TABLE tasks ADD COLUMN dependency_graph TEXT;
ALTER TABLE departments ADD COLUMN server_room_id INTEGER;
ALTER TABLE task_comments ADD COLUMN font_style VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN training_hours INTEGER;
ALTER TABLE employees ADD COLUMN social_security_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_donor BOOLEAN;
ALTER TABLE projects ADD COLUMN data_classification VARCHAR(50);
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE departments ADD COLUMN access_code VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN resolution_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE employees ADD COLUMN gym_membership_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN favorite_color VARCHAR(20);
ALTER TABLE projects ADD COLUMN external_link VARCHAR(500);
ALTER TABLE tasks ADD COLUMN reviewer_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE departments ADD COLUMN fire_safety_level INTEGER;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE project_assignments ADD COLUMN supervisor_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE employees ADD COLUMN vehicle_plate VARCHAR(20);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN testing_phase_enabled BOOLEAN;
ALTER TABLE tasks ADD COLUMN last_modified_by INTEGER REFERENCES employees(employee_id);
ALTER TABLE departments ADD COLUMN parking_spot_count INTEGER;
ALTER TABLE task_comments ADD COLUMN audio_file_path VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN contract_duration_days INTEGER;
ALTER TABLE employees ADD COLUMN badge_access_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_relation VARCHAR(100);
ALTER TABLE projects ADD COLUMN maintenance_window_hour INTEGER;
ALTER TABLE tasks ADD COLUMN git_branch_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN office_manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE task_comments ADD COLUMN emoji_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN relocation_package NUMERIC(12, 2);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN dietary_restrictions VARCHAR(255);
ALTER TABLE projects ADD COLUMN risk_rating INTEGER;
ALTER TABLE tasks ADD COLUMN deployment_env VARCHAR(50);
ALTER TABLE departments ADD COLUMN wifi_ssid VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN voice_transcription TEXT;
ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN;
ALTER TABLE employees ADD COLUMN vacation_days_remaining INTEGER;
ALTER TABLE employees ADD COLUMN internal_rating INTEGER;
ALTER TABLE projects ADD COLUMN archived_date DATE;
ALTER TABLE tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE departments ADD COLUMN meeting_room_limit INTEGER;
ALTER TABLE task_comments ADD COLUMN metadata_log TEXT;
ALTER TABLE project_assignments ADD COLUMN exit_interview_score INTEGER