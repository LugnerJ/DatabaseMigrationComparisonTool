DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employee_details (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(department_id)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employee_details(employee_id)
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employee_details(employee_id),
    role_description VARCHAR(200),
    hours_allocated INTEGER
);
INSERT INTO departments (department_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_id, dept_name, location, budget) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO employee_details (employee_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 95000, 1);
INSERT INTO employee_details (employee_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 85000, 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, manager_id) VALUES (500, 'Migration X', '2023-01-01', '2023-12-31', 'Active', 101);
INSERT INTO project_tasks (task_id, project_id, task_description, priority, is_completed) VALUES (1001, 500, 'Database Schema Setup', 1, TRUE);
INSERT INTO project_tasks (task_id, project_id, task_description, priority, is_completed) VALUES (1002, 500, 'Data Migration Script', 2, FALSE);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, hours_allocated) VALUES (5001, 500, 102, 'Developer', 40);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
ALTER TABLE employee_details ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN status_code VARCHAR(10);
ALTER TABLE employee_details ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employee_details ADD COLUMN performance_rating INTEGER;
ALTER TABLE employee_details ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT TRUE;
ALTER TABLE employee_details ADD COLUMN department_head_id INTEGER;
ALTER TABLE employee_details ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employee_details ADD COLUMN years_of_service INTEGER;
ALTER TABLE employee_details ADD COLUMN internal_rank INTEGER;
ALTER TABLE employee_details ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE employee_details ADD COLUMN has_parking_permit BOOLEAN;
ALTER TABLE employee_details ADD COLUMN primary_language VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN tax_id_number VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN work_station_id VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN certification_count INTEGER;
ALTER TABLE employee_details ADD COLUMN travel_limit_amount INTEGER;
ALTER TABLE employee_details ADD COLUMN project_lead_status BOOLEAN;
ALTER TABLE employee_details ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE projects ADD COLUMN complexity_score INTEGER;
ALTER TABLE projects ADD COLUMN client_feedback_score INTEGER;
ALTER TABLE projects ADD COLUMN risk_assessment_level INTEGER;
ALTER TABLE projects ADD COLUMN sustainability_index NUMERIC(5,2);
ALTER TABLE projects ADD COLUMN maintenance_mode BOOLEAN;
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN dependency_graph_path VARCHAR(500);
ALTER TABLE projects ADD COLUMN last_audit_date DATE;
ALTER TABLE projects ADD COLUMN architecture_type VARCHAR(100);
ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(50);
ALTER TABLE projects ADD COLUMN data_classification_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN deployment_region VARCHAR(50);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE projects ADD COLUMN failover_strategy VARCHAR(100);
ALTER TABLE projects ADD COLUMN backup_frequency VARCHAR(50);
ALTER TABLE projects ADD COLUMN uptime_sla_percentage NUMERIC(5,2);
ALTER TABLE projects ADD COLUMN max_concurrency_users INTEGER;
ALTER TABLE projects ADD COLUMN performance_benchmark_score INTEGER;
ALTER TABLE projects ADD COLUMN documentation_completeness_percent INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN task_category VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN complexity_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN assignee_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocking_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN deadline_extension_date DATE;
ALTER TABLE project_tasks ADD COLUMN review_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN verification_step_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN technical_debt_points INTEGER;
ALTER TABLE project_tasks ADD COLUMN requirement_reference_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN change_request_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN validation_environment VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN automated_testing_enabled BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN manual_qa_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN resource_dependency_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_adjustment_log TEXT;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN version_tag VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN notes TEXT;