DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS db_user_alpha;
DROP ROLE IF EXISTS db_user_beta;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget_code VARCHAR(50),
    headcount_limit INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary_grade INTEGER,
    status VARCHAR(20),
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    lead_emp_id INTEGER REFERENCES employees(emp_id),
    total_budget NUMERIC(15, 2),
    is_internal BOOLEAN,
    region_code VARCHAR(10)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    assigned_emp_id INTEGER REFERENCES employees(emp_id),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    severity_rating INTEGER,
    tags VARCHAR(255)
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_emp_id INTEGER REFERENCES employees(emp_id),
    comment_body TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_public BOOLEAN
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(50),
    allocation_percentage INTEGER,
    start_date DATE,
    end_date DATE
);

CREATE ROLE manager_role;
CREATE ROLE analyst_role;

CREATE USER db_user_alpha WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER db_user_beta WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments, employees, projects, tasks, task_comments, project_assignments TO manager_role;
GRANT INSERT, UPDATE, DELETE ON tasks, task_comments, project_assignments TO manager_role;
GRANT SELECT ON departments, employees, projects, tasks TO analyst_role;

GRANT manager_role TO db_user_alpha;
GRANT analyst_role TO db_user_beta;

INSERT INTO departments (dept_id, dept_name, location, budget_code, headcount_limit) VALUES (1, 'Engineering', 'New York', 'ENG-001', 50);
INSERT INTO departments (dept_id, dept_name, location, budget_code, headcount_limit) VALUES (2, 'Marketing', 'London', 'MKT-002', 30);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary_grade, status, is_active, access_level) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 5, 'Full-time', TRUE, 3);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary_grade, status, is_active, access_level) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 2, '2021-03-22', 4, 'Full-time', TRUE, 2);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, lead_emp_id, total_budget, is_internal, region_code) VALUES (1, 'Data Migration', '2023-01-01', '2023-12-31', 1, 101, 50000.00, TRUE, 'US');
INSERT INTO tasks (task_id, project_id, title, assigned_emp_id, estimated_hours, actual_hours, deadline, is_completed, severity_rating, tags) VALUES (1, 1, 'Schema Design', 101, 40, 35, '2023-02-01', TRUE, 5, 'backend,db');
INSERT INTO tasks (task_id, project_id, title, assigned_emp_id, estimated_hours, actual_hours, deadline, is_completed, severity_rating, tags) VALUES (2, 1, 'API Integration', 102, 60, 0, '2023-03-01', FALSE, 4, 'frontend,api');
INSERT INTO task_comments (comment_id, task_id, author_emp_id, comment_body, created_at, is_public) VALUES (1, 1, 101, 'Initial design complete.', CURRENT_TIMESTAMP, TRUE);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name, allocation_percentage, start_date, end_date) VALUES (1, 1, 101, 'Lead', 100, '2023-01-01', '2023-12-31');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name, allocation_percentage, start_date, end_date) VALUES (2, 1, 102, 'Developer', 50, '2023-01-01', '2023-06-30');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE projects ADD COLUMN project_manager_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE departments ADD COLUMN active_status BOOLEAN;
ALTER TABLE tasks ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN note TEXT;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN tech_stack VARCHAR(255);
ALTER TABLE tasks ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN quarterly_goal_id INTEGER;
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE departments ADD COLUMN building_number VARCHAR(10);
ALTER TABLE tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE projects ADD COLUMN external_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE departments ADD COLUMN regional_manager_id INTEGER;
ALTER TABLE tasks ADD COLUMN category_id INTEGER;
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(20);
ALTER TABLE employees ADD COLUMN certification_list TEXT;
ALTER TABLE departments ADD COLUMN email_alias VARCHAR(100);
ALTER TABLE tasks ADD COLUMN resolution_summary TEXT;
ALTER TABLE projects ADD COLUMN budget_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_seat_number VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE tasks ADD COLUMN archival_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN slack_channel_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN skills_summary TEXT;
ALTER TABLE departments ADD COLUMN annual_audit_date DATE;
ALTER TABLE tasks ADD COLUMN verification_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN repo_link VARCHAR(255);
ALTER TABLE employees ADD COLUMN vacation_days_accrued INTEGER;
ALTER TABLE departments ADD COLUMN server_cluster_id VARCHAR(20);
ALTER TABLE tasks ADD COLUMN flag_status VARCHAR(10);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN performance_rating_history TEXT;
ALTER TABLE departments ADD COLUMN tax_id_number VARCHAR(20);
ALTER TABLE tasks ADD COLUMN recurrence_rule VARCHAR(100);
ALTER TABLE projects ADD COLUMN phase_id INTEGER;
ALTER TABLE employees ADD COLUMN preferred_pronouns VARCHAR(20);
ALTER TABLE departments ADD COLUMN public_facing_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN priority_override BOOLEAN;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(50);
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_wiki_url VARCHAR(255);
ALTER TABLE tasks ADD COLUMN milestone_id INTEGER;
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(20);
ALTER TABLE employees ADD COLUMN gender VARCHAR(20);
ALTER TABLE departments ADD COLUMN printer_ip_address VARCHAR(20);
ALTER TABLE tasks ADD COLUMN owner_group_id INTEGER;
ALTER TABLE projects ADD COLUMN primary_language VARCHAR(20);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN safety_rating_index INTEGER;
ALTER TABLE tasks ADD COLUMN feedback_score INTEGER;
ALTER TABLE projects ADD COLUMN launch_phase VARCHAR(20);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE departments ADD COLUMN printer_model VARCHAR(50);
ALTER TABLE tasks ADD COLUMN status_history TEXT;
ALTER TABLE projects ADD COLUMN business_unit_id INTEGER;
ALTER TABLE employees ADD COLUMN home_country VARCHAR(50);
ALTER TABLE departments ADD COLUMN fire_safety_contact_id INTEGER;
ALTER TABLE tasks ADD COLUMN related_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN revenue_projection NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN employee_type VARCHAR(20);
ALTER TABLE departments ADD COLUMN cleaning_schedule_frequency VARCHAR(20);
ALTER TABLE tasks ADD COLUMN issue_type_id INTEGER;
ALTER TABLE projects ADD COLUMN target_audience_segment VARCHAR(50);
ALTER TABLE employees ADD COLUMN entry_permit_number VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE tasks ADD COLUMN priority_sequence_id INTEGER;
ALTER TABLE projects ADD COLUMN regulatory_compliance_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN driver_license_number VARCHAR(50);
ALTER TABLE departments ADD COLUMN visitor_parking_spaces INTEGER;
ALTER TABLE tasks ADD COLUMN custom_meta_data TEXT;
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE employees ADD COLUMN retirement_fund_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN wifi_ssid VARCHAR(50);
ALTER TABLE tasks ADD COLUMN board_column_id INTEGER;
ALTER TABLE projects ADD COLUMN sustainability_score INTEGER;
ALTER TABLE employees ADD COLUMN library_card_number VARCHAR(50);
ALTER TABLE departments ADD COLUMN energy_rating_class VARCHAR(5);
ALTER TABLE tasks ADD COLUMN audit_trail_log TEXT;
ALTER TABLE projects ADD COLUMN stakeholders_list TEXT;
ALTER TABLE employees ADD COLUMN access_card_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN waste_disposal_bin_count INTEGER;
ALTER TABLE tasks ADD COLUMN impact_analysis_report TEXT;
ALTER TABLE projects ADD COLUMN marketing_campaign_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN locker_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN parking_gate_access_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN quality_assurance_pass BOOLEAN;
ALTER TABLE projects ADD COLUMN project_health_indicator VARCHAR(10);
ALTER TABLE employees ADD COLUMN gym_membership_number VARCHAR(50);
ALTER TABLE departments ADD COLUMN climate_control_zone_id VARCHAR(10)