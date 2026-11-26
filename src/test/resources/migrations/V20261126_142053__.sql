DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS analyst_user;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget_code VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary NUMERIC(15, 2),
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    role VARCHAR(50),
    is_manager BOOLEAN DEFAULT FALSE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    deadline DATE,
    status VARCHAR(50),
    priority INTEGER,
    owner_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    assigned_role VARCHAR(100)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    est_hours INTEGER,
    complexity_score INTEGER,
    phase_name VARCHAR(100)
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_body TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    allocation_percentage INTEGER
);

CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO developer_user;
GRANT SELECT ON projects TO developer_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 'ENG-001', TRUE, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Design', 'Building B', 'DES-002', TRUE, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (3, 'Human Resources', 'Building C', 'HR-003', TRUE, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (4, 'Marketing', 'Building D', 'MKT-004', TRUE, CURRENT_TIMESTAMP);

INSERT INTO employees VALUES (101, 'John', 'Doe', 'jdoe@corp.com', 85000, 1, '2020-01-15', 'Lead Dev', TRUE);
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jsmith@corp.com', 92000, 1, '2019-03-22', 'Architect', FALSE);
INSERT INTO employees VALUES (103, 'Alice', 'Brown', 'abrown@corp.com', 75000, 2, '2021-06-10', 'Designer', FALSE);

INSERT INTO projects VALUES (501, 'Cloud Migration', '2023-01-01', '2024-12-31', 'In Progress', 1, 101);
INSERT INTO projects VALUES (502, 'Mobile App Redesign', '2023-05-01', '2024-06-01', 'Planning', 2, 103);

INSERT INTO project_tasks VALUES (1001, 501, 'Provision Database Clusters', 101, 40, 8, 'Backend');
INSERT INTO project_tasks VALUES (1002, 501, 'Optimize API Endpoints', 102, 30, 7, 'Performance');
INSERT INTO project_tasks VALUES (1003, 502, 'Wireframe UI Components', 103, 20, 5, 'Design');

INSERT INTO task_comments VALUES (9001, 1001, 101, 'Started migration planning.', CURRENT_TIMESTAMP);
INSERT INTO task_comments VALUES (9002, 1002, 102, 'Refactoring existing service logic.', CURRENT_TIMESTAMP);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN is_urgent BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE project_members ADD COLUMN joined_at DATE DEFAULT CURRENT_DATE;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20) DEFAULT 'public';
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN remote_access_granted BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_members ADD COLUMN access_level INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN role_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN employee_rank INTEGER;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER REFERENCES project_tasks(task_id);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN complexity_multiplier NUMERIC(3, 2);
ALTER TABLE project_assignments ADD COLUMN billing_rate NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN fiscal_year_end VARCHAR(5);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN owner_department_id INTEGER REFERENCES departments(dept_id);
ALTER TABLE project_tasks ADD COLUMN environment VARCHAR(20);
ALTER TABLE departments ADD COLUMN department_head_email VARCHAR(255);
ALTER TABLE project_members ADD COLUMN work_hours_per_week INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN project_phase VARCHAR(50);
ALTER TABLE employees ADD COLUMN last_performance_review DATE;
ALTER TABLE projects ADD COLUMN stakeholder_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN ticket_system_link VARCHAR(500);
ALTER TABLE departments ADD COLUMN building_name VARCHAR(100);
ALTER TABLE project_members ADD COLUMN is_active_member BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE project_assignments ADD COLUMN approved_by INTEGER REFERENCES employees(emp_id);
ALTER TABLE employees ADD COLUMN skill_tags TEXT;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_start_date DATE;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN last_access_timestamp TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN flag_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN hourly_cost NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN bank_account_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_owner_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN implementation_engineer_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE departments ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE project_members ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE task_comments ADD COLUMN is_system_generated BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN contract_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN social_security_number_hash VARCHAR(255);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE project_members ADD COLUMN office_location_id INTEGER;
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN cost_allocation_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN revenue_projection NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN blocker_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN reporting_manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE task_comments ADD COLUMN word_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_contribution_id INTEGER;
ALTER TABLE employees ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN archival_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN office_capacity INTEGER;
ALTER TABLE project_members ADD COLUMN entry_badge_id VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN read_by_manager BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN task_segment_id INTEGER;
ALTER TABLE employees ADD COLUMN is_contractor BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE project_tasks ADD COLUMN technical_debt_points INTEGER;
ALTER TABLE departments ADD COLUMN sub_department_name VARCHAR(100);
ALTER TABLE project_members ADD COLUMN project_role_description TEXT;
ALTER TABLE task_comments ADD COLUMN mention_list TEXT;
ALTER TABLE project_assignments ADD COLUMN billable_hours_total NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN probation_end_date DATE;
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN test_coverage_percentage NUMERIC(5, 2);
ALTER TABLE departments ADD COLUMN department_color_code VARCHAR(7);
ALTER TABLE project_members ADD COLUMN badge_access_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN assignment_priority VARCHAR(20);
ALTER TABLE employees ADD COLUMN preferred_work_hours VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_logo_path VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE departments ADD COLUMN department_motto TEXT;
ALTER TABLE project_members ADD COLUMN weekly_report_required BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN billing_cycle VARCHAR(20);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN automated_testing_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN floor_map_path VARCHAR(500);
ALTER TABLE project_members ADD COLUMN last_training_date DATE;
ALTER TABLE task_comments ADD COLUMN user_agent_string TEXT;
ALTER TABLE project_assignments ADD COLUMN activity_category VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact_relation VARCHAR(50);
ALTER TABLE projects ADD COLUMN stakeholder_email_list TEXT;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE departments ADD COLUMN department_type VARCHAR(50)