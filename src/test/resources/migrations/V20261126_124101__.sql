DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department_id INTEGER REFERENCES departments(department_id),
    priority_level INTEGER
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    task_title VARCHAR(500),
    description TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    allocation_percentage INTEGER
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager_user;
GRANT SELECT ON departments TO developer_user;
GRANT SELECT, INSERT ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;

INSERT INTO departments (department_name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_name, office_location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john.doe@example.com', 1, 85000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 1, 95000);
INSERT INTO projects (project_name, status, department_id, priority_level) VALUES ('Alpha', 'Active', 1, 1);
INSERT INTO projects (project_name, status, department_id, priority_level) VALUES ('Beta', 'Planning', 1, 2);
INSERT INTO tasks (project_id, assigned_to, task_title) VALUES (1, 1, 'Database Schema');
INSERT INTO tasks (project_id, assigned_to, task_title) VALUES (1, 2, 'API Implementation');
INSERT INTO project_assignments (project_id, employee_id, role_description, allocation_percentage) VALUES (1, 1, 'Lead Developer', 100);
INSERT INTO project_assignments (project_id, employee_id, role_description, allocation_percentage) VALUES (1, 2, 'Backend Developer', 100);
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (1, 1, 'Started working on the tables.');
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (1, 2, 'Looks good.');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(2048);
ALTER TABLE tasks ADD COLUMN created_by INTEGER REFERENCES employees(employee_id);
ALTER TABLE tasks ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER REFERENCES departments(department_id);
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ALTER COLUMN salary TYPE NUMERIC(12,2);
ALTER TABLE tasks ALTER COLUMN description SET DEFAULT 'No description provided';
ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 3;
ALTER TABLE task_comments ALTER COLUMN comment_text SET NOT NULL;
ALTER TABLE departments ALTER COLUMN department_name SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN role_description SET DEFAULT 'General Member';
ALTER TABLE employees ADD COLUMN linkedin_profile VARCHAR(512);
ALTER TABLE employees ADD COLUMN github_handle VARCHAR(100);
ALTER TABLE projects ADD COLUMN repository_link VARCHAR(512);
ALTER TABLE tasks ADD COLUMN estimate_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN is_internal BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ALTER COLUMN email TYPE VARCHAR(320);
ALTER TABLE tasks ALTER COLUMN task_title TYPE VARCHAR(1000);
ALTER TABLE projects ALTER COLUMN project_name TYPE VARCHAR(500);
ALTER TABLE task_comments ALTER COLUMN comment_text TYPE VARCHAR(4000);
ALTER TABLE departments ALTER COLUMN office_location TYPE VARCHAR(500);
ALTER TABLE project_assignments ALTER COLUMN role_description TYPE VARCHAR(500);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(200);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(50);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE tasks ADD COLUMN blocker_id INTEGER REFERENCES tasks(task_id);
ALTER TABLE tasks ADD COLUMN priority_score FLOAT;
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(200);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(200);
ALTER TABLE employees ADD COLUMN office_desk_number VARCHAR(50);
ALTER TABLE tasks ADD COLUMN ticket_system_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN thread_parent_id INTEGER;
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE tasks ADD COLUMN complexity_points INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(2048);
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE departments ADD COLUMN fiscal_year_start_month INTEGER;
ALTER TABLE employees ADD COLUMN language_preference VARCHAR(20);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE tasks ADD COLUMN category VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN sentiment_score FLOAT;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(320);
ALTER TABLE employees ADD COLUMN work_from_home_eligible BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN testing_required BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN project_role_id INTEGER;
ALTER TABLE departments ADD COLUMN facility_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN primary_skill VARCHAR(100);
ALTER TABLE projects ADD COLUMN roadmap_path VARCHAR(2048);
ALTER TABLE tasks ADD COLUMN approval_required BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE project_assignments ADD COLUMN access_level INTEGER;
ALTER TABLE departments ADD COLUMN head_count_quota INTEGER;
ALTER TABLE employees ADD COLUMN secondary_skill VARCHAR(100);
ALTER TABLE projects ADD COLUMN launch_phase VARCHAR(50);
ALTER TABLE tasks ADD COLUMN recurrence_rule VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN device_info VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN hours_spent_total INTEGER;
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(100);
ALTER TABLE employees ADD COLUMN vacation_days_accrued INTEGER;
ALTER TABLE projects ADD COLUMN external_vendor_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN auto_assign_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN last_modified_by VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN team_lead_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE departments ADD COLUMN site_manager VARCHAR(200);
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN cost_rate_hourly NUMERIC(10,2);
ALTER TABLE departments ADD COLUMN timezone VARCHAR(100);
ALTER TABLE employees ADD COLUMN employee_id_card_number VARCHAR(100);
ALTER TABLE projects ADD COLUMN stakeholders_list TEXT;
ALTER TABLE tasks ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN report_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN performance_review_date DATE;
ALTER TABLE projects ADD COLUMN success_criteria TEXT;
ALTER TABLE tasks ADD COLUMN audit_log_ref VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN moderation_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN training_required_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN building_id INTEGER;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN regulatory_compliance_req VARCHAR(255);
ALTER TABLE tasks ADD COLUMN subtask_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN reply_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN remote_work_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN project_owner_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE tasks ADD COLUMN deadline_extension_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN read_by_manager BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN handover_complete BOOLEAN DEFAULT FALSE;