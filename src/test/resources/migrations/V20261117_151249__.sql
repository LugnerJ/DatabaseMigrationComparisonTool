DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS app_read_user;
DROP ROLE IF EXISTS app_admin_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    priority INTEGER,
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    content TEXT,
    author_id INTEGER REFERENCES employees(emp_id),
    posted_at TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(255),
    assigned_at DATE
);

CREATE ROLE app_read_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_read_user;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_admin_user;

INSERT INTO departments (dept_id, dept_name, location, budget_limit) VALUES (1, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget_limit) VALUES (2, 'Marketing', 'San Francisco', 250000.00);
INSERT INTO departments (dept_id, dept_name, location, budget_limit) VALUES (3, 'HR', 'Remote', 100000.00);
INSERT INTO departments (dept_id, dept_name, location, budget_limit) VALUES (4, 'Sales', 'Chicago', 300000.00);
INSERT INTO departments (dept_id, dept_name, location, budget_limit) VALUES (5, 'Support', 'Austin', 150000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (1, 'John', 'Doe', 'john@example.com', '2020-01-01', 80000, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (2, 'Jane', 'Smith', 'jane@example.com', '2020-02-01', 85000, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (3, 'Alice', 'Johnson', 'alice@example.com', '2021-03-01', 75000, 2);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (4, 'Bob', 'Brown', 'bob@example.com', '2021-04-01', 70000, 3);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (5, 'Charlie', 'Davis', 'charlie@example.com', '2022-05-01', 65000, 4);

INSERT INTO projects (project_id, project_name, start_date, end_date, status, manager_id) VALUES (1, 'Database Migration', '2023-01-01', '2023-12-31', 'Active', 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, manager_id) VALUES (2, 'Web Portal', '2023-02-01', '2023-11-30', 'Planned', 2);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, manager_id) VALUES (3, 'Campaign 2024', '2023-03-01', '2024-03-01', 'Active', 3);

INSERT INTO tasks (task_id, project_id, title, priority, estimated_hours) VALUES (1, 1, 'Setup Schema', 1, 10);
INSERT INTO tasks (task_id, project_id, title, priority, estimated_hours) VALUES (2, 1, 'Import Data', 2, 20);
INSERT INTO tasks (task_id, project_id, title, priority, estimated_hours) VALUES (3, 2, 'Design UI', 1, 40);
INSERT INTO tasks (task_id, project_id, title, priority, estimated_hours) VALUES (4, 3, 'Create Ads', 2, 15);

INSERT INTO task_comments (comment_id, task_id, content, author_id, posted_at) VALUES (1, 1, 'Almost done', 1, CURRENT_TIMESTAMP);
INSERT INTO task_comments (comment_id, task_id, content, author_id, posted_at) VALUES (2, 2, 'Pending review', 2, CURRENT_TIMESTAMP);

INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, assigned_at) VALUES (1, 1, 1, 'Lead', '2023-01-01');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, assigned_at) VALUES (2, 1, 2, 'Developer', '2023-01-02');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, assigned_at) VALUES (3, 2, 3, 'Designer', '2023-02-05');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN assigned_to INTEGER REFERENCES employees(emp_id);
ALTER TABLE tasks ADD COLUMN due_date DATE;
ALTER TABLE departments ADD COLUMN phone_extension INTEGER;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 50000;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE tasks ADD COLUMN completion_status VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20) DEFAULT 'public';
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE employees ADD COLUMN office_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE tasks ADD COLUMN created_by INTEGER REFERENCES employees(emp_id);
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE departments ADD COLUMN sector VARCHAR(100);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN is_primary_assignment BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN approval_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER REFERENCES departments(dept_id);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(50);
ALTER TABLE tasks ADD COLUMN dependencies VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE departments ADD COLUMN building_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE tasks ADD COLUMN milestone_id INTEGER;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE project_assignments ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN mailing_address VARCHAR(255);
ALTER TABLE employees ADD COLUMN home_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN recurrence_rule VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN billing_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN fax_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN resume_text TEXT;
ALTER TABLE projects ADD COLUMN audit_trail_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN reminder_sent BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN flag_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(50);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE tasks ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE task_comments ADD COLUMN resolution_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN certification_required VARCHAR(255);
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN language_preference VARCHAR(50);
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN termination_date DATE;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN clearance_level INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN sustainability_score INTEGER;
ALTER TABLE tasks ADD COLUMN workflow_stage VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN platform_source VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN equipment_issued BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN regional_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN timezone VARCHAR(50);
ALTER TABLE projects ADD COLUMN delivery_method VARCHAR(100);
ALTER TABLE tasks ADD COLUMN time_spent_minutes INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN likes_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN remote_access_granted BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN foundation_year INTEGER;
ALTER TABLE employees ADD COLUMN status_notes TEXT;
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(50);
ALTER TABLE tasks ADD COLUMN blocking_task_id INTEGER REFERENCES tasks(task_id);
ALTER TABLE task_comments ADD COLUMN priority_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN training_hours_completed INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(100);
ALTER TABLE employees ADD COLUMN disciplinary_record TEXT;
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN target_environment VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN related_url VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN clearance_date DATE;
ALTER TABLE departments ADD COLUMN website_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN referral_source VARCHAR(100);
ALTER TABLE projects ADD COLUMN legal_compliance_check BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN automated_test_result VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN metadata_json VARCHAR(2000);
ALTER TABLE project_assignments ADD COLUMN secondary_role VARCHAR(100);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(10);
ALTER TABLE projects ADD COLUMN final_approval_date DATE;
ALTER TABLE tasks ADD COLUMN error_log_path VARCHAR(500);
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN workspace_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN license_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN public_facing BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN effort_log_id VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN moderation_status VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN project_phase_limit VARCHAR(50);
ALTER TABLE departments ADD COLUMN compliance_officer_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE employees ADD COLUMN vaccination_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_size_category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN resolution_date DATE;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN assignment_type VARCHAR(50)