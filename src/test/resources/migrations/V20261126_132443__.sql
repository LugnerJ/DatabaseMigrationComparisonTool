DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users_audit_log;
DROP USER IF EXISTS report_manager;
DROP USER IF EXISTS data_entry_clerk;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    location_code VARCHAR(50),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_details (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary_grade INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employee_details(employee_id),
    priority_level INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    estimated_hours INTEGER,
    status VARCHAR(50),
    assigned_to INTEGER REFERENCES employee_details(employee_id)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employee_details(employee_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    assignment_date DATE,
    role_title VARCHAR(100)
);

CREATE TABLE users_audit_log (
    log_id SERIAL PRIMARY KEY,
    username VARCHAR(100),
    action_performed TEXT,
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45)
);

CREATE USER report_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_entry_clerk WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_manager;
GRANT INSERT, UPDATE, SELECT ON project_tasks TO data_entry_clerk;
GRANT INSERT, UPDATE, SELECT ON project_assignments TO data_entry_clerk;

INSERT INTO departments (department_id, department_name, location_code, budget_allocation) VALUES (1, 'Engineering', 'NYC-01', 500000.00);
INSERT INTO departments (department_id, department_name, location_code, budget_allocation) VALUES (2, 'Marketing', 'SF-02', 250000.00);
INSERT INTO departments (department_id, department_name, location_code, budget_allocation) VALUES (3, 'Human Resources', 'CHI-03', 150000.00);
INSERT INTO departments (department_id, department_name, location_code, budget_allocation) VALUES (4, 'Finance', 'NYC-01', 300000.00);
INSERT INTO departments (department_id, department_name, location_code, budget_allocation) VALUES (5, 'Operations', 'SEA-04', 400000.00);

INSERT INTO employee_details (employee_id, first_name, last_name, email, department_id, hire_date, salary_grade) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 5);
INSERT INTO employee_details (employee_id, first_name, last_name, email, department_id, hire_date, salary_grade) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 2, '2021-03-22', 4);
INSERT INTO employee_details (employee_id, first_name, last_name, email, department_id, hire_date, salary_grade) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 1, '2019-11-05', 6);
INSERT INTO employee_details (employee_id, first_name, last_name, email, department_id, hire_date, salary_grade) VALUES (104, 'Diana', 'Prince', 'diana@company.com', 3, '2022-07-10', 3);
INSERT INTO employee_details (employee_id, first_name, last_name, email, department_id, hire_date, salary_grade) VALUES (105, 'Evan', 'Wright', 'evan@company.com', 5, '2018-05-20', 7);

INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, priority_level) VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 101, 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, priority_level) VALUES (2, 'Brand Awareness', '2023-02-01', '2023-08-01', 102, 2);
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, priority_level) VALUES (3, 'System Audit', '2023-06-01', '2024-01-01', 105, 1);

INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, status, assigned_to) VALUES (1, 1, 'Database Schema Refactor', 40, 'In Progress', 101);
INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, status, assigned_to) VALUES (2, 1, 'API Documentation', 20, 'Pending', 103);
INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, status, assigned_to) VALUES (3, 2, 'Social Media Campaign', 100, 'Not Started', 102);
INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, status, assigned_to) VALUES (4, 3, 'Security Scan', 60, 'In Progress', 105);
INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, status, assigned_to) VALUES (5, 3, 'Patch Implementation', 80, 'Not Started', 101);

INSERT INTO project_assignments (assignment_id, employee_id, task_id, assignment_date, role_title) VALUES (1, 101, 1, '2023-01-05', 'Lead Developer');
INSERT INTO project_assignments (assignment_id, employee_id, task_id, assignment_date, role_title) VALUES (2, 103, 2, '2023-01-10', 'Technical Writer');
INSERT INTO project_assignments (assignment_id, employee_id, task_id, assignment_date, role_title) VALUES (3, 102, 3, '2023-02-05', 'Marketing Specialist');
INSERT INTO project_assignments (assignment_id, employee_id, task_id, assignment_date, role_title) VALUES (4, 105, 4, '2023-06-15', 'Systems Analyst');
INSERT INTO project_assignments (assignment_id, employee_id, task_id, assignment_date, role_title) VALUES (5, 101, 5, '2023-07-01', 'Security Lead');

ALTER TABLE projects ADD COLUMN project_status VARCHAR(20) DEFAULT 'Active';
ALTER TABLE departments ADD COLUMN internal_code CHAR(10);
ALTER TABLE employee_details ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN priority_weight INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN department_id INTEGER REFERENCES departments(department_id);
ALTER TABLE projects ADD COLUMN total_budget NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_details ADD COLUMN certification_level INTEGER;
ALTER TABLE employee_details ADD COLUMN last_login TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN efficiency_score NUMERIC(5, 2);
ALTER TABLE project_assignments ADD COLUMN hours_spent INTEGER;
ALTER TABLE users_audit_log ADD COLUMN session_id VARCHAR(100);
ALTER TABLE users_audit_log ADD COLUMN query_executed TEXT;
ALTER TABLE departments ADD COLUMN regional_head_id INTEGER;
ALTER TABLE projects ADD COLUMN site_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contractual_terms TEXT;
ALTER TABLE employee_details ADD COLUMN supervisor_id INTEGER;
ALTER TABLE employee_details ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN deadline_date DATE;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN feedback_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE users_audit_log ADD COLUMN error_code VARCHAR(20);
ALTER TABLE users_audit_log ADD COLUMN affected_rows INTEGER;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_rating VARCHAR(10);
ALTER TABLE projects ADD COLUMN regulatory_compliance BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN client_contact_name VARCHAR(255);
ALTER TABLE employee_details ADD COLUMN education_degree VARCHAR(255);
ALTER TABLE employee_details ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_graph TEXT;
ALTER TABLE project_tasks ADD COLUMN review_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN verification_date TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN approved_by VARCHAR(100);
ALTER TABLE users_audit_log ADD COLUMN client_version VARCHAR(50);
ALTER TABLE users_audit_log ADD COLUMN execution_time_ms INTEGER;
ALTER TABLE departments ADD COLUMN fiscal_year_end DATE;
ALTER TABLE departments ADD COLUMN head_count_limit INTEGER;
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN architecture_type VARCHAR(100);
ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN office_building_number INTEGER;
ALTER TABLE employee_details ADD COLUMN parking_spot_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN task_category VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN resource_requirements TEXT;
ALTER TABLE project_tasks ADD COLUMN automation_script_path TEXT;
ALTER TABLE project_assignments ADD COLUMN overtime_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN tax_deduction_rate NUMERIC(5, 4);
ALTER TABLE users_audit_log ADD COLUMN auth_method VARCHAR(50);
ALTER TABLE users_audit_log ADD COLUMN request_source VARCHAR(255);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN slack_channel_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_code_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN business_unit_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE employee_details ADD COLUMN security_badge_id VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN pension_plan_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN validation_logic TEXT;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN git_branch_name VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN bonus_percentage NUMERIC(5, 2);
ALTER TABLE project_assignments ADD COLUMN peer_review_score INTEGER;
ALTER TABLE users_audit_log ADD COLUMN user_agent TEXT;
ALTER TABLE users_audit_log ADD COLUMN db_node_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN building_access_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN operating_hours_start TIME;
ALTER TABLE projects ADD COLUMN internal_project_manager VARCHAR(255);
ALTER TABLE projects ADD COLUMN stakeholder_email_list TEXT;
ALTER TABLE projects ADD COLUMN primary_technology_stack TEXT;
ALTER TABLE employee_details ADD COLUMN health_insurance_id VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN union_membership_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN testing_framework VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN documentation_link TEXT;
ALTER TABLE project_assignments ADD COLUMN equipment_id_assigned VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN access_rights_level VARCHAR(50);
ALTER TABLE users_audit_log ADD COLUMN database_name VARCHAR(100);
ALTER TABLE users_audit_log ADD COLUMN transaction_id BIGINT;
ALTER TABLE departments ADD COLUMN operating_hours_end TIME;
ALTER TABLE departments ADD COLUMN maintenance_day_of_week INTEGER;
ALTER TABLE projects ADD COLUMN maintenance_window_start TIMESTAMP;
ALTER TABLE projects ADD COLUMN maintenance_window_end TIMESTAMP;
ALTER TABLE projects ADD COLUMN audit_trail_required BOOLEAN DEFAULT TRUE;
ALTER TABLE employee_details ADD COLUMN emergency_contact_phone VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN emergency_contact_relation VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN effort_variance NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN volatility_index NUMERIC(5, 2);
ALTER TABLE project_assignments ADD COLUMN timesheet_submitted_date TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN payroll_processed_date TIMESTAMP;
ALTER TABLE users_audit_log ADD COLUMN application_name VARCHAR(100);
ALTER TABLE users_audit_log ADD COLUMN server_cluster_id VARCHAR(50)