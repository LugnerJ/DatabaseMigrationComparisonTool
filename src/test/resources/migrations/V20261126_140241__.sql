DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS task_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    joined_date DATE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE ROLE developer_role;
CREATE ROLE manager_role;
CREATE USER task_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO developer_role;
GRANT SELECT, INSERT, UPDATE ON employees TO developer_role;
GRANT SELECT, INSERT, UPDATE ON projects TO developer_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO developer_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_role;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT developer_role TO task_user;

INSERT INTO departments (department_id, name, location, budget) VALUES (1, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (2, 'Design', 'San Francisco', 200000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (3, 'HR', 'London', 100000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (4, 'Marketing', 'Berlin', 150000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (5, 'Sales', 'Tokyo', 300000.00);

INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, status) VALUES (1, 'John', 'Doe', 'john.doe@example.com', 1, '2020-01-10', 90000, 'Active');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, status) VALUES (2, 'Jane', 'Smith', 'jane.smith@example.com', 1, '2021-05-15', 95000, 'Active');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, status) VALUES (3, 'Alice', 'Johnson', 'alice.j@example.com', 2, '2019-03-20', 80000, 'Active');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, status) VALUES (4, 'Bob', 'Williams', 'bob.w@example.com', 2, '2022-07-01', 85000, 'Active');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, status) VALUES (5, 'Charlie', 'Brown', 'charlie.b@example.com', 3, '2018-11-11', 70000, 'Active');

INSERT INTO projects (project_id, project_name, department_id, start_date, end_date, priority, manager_id) VALUES (1, 'Cloud Migration', 1, '2023-01-01', '2023-12-31', 1, 1);
INSERT INTO projects (project_id, project_name, department_id, start_date, end_date, priority, manager_id) VALUES (2, 'UI Revamp', 2, '2023-02-01', '2023-08-01', 2, 3);
INSERT INTO projects (project_id, project_name, department_id, start_date, end_date, priority, manager_id) VALUES (3, 'Hiring Drive', 3, '2023-03-01', '2023-06-01', 3, 5);

INSERT INTO project_tasks (task_id, project_id, task_name, description, assigned_to, due_date, is_completed, estimated_hours) VALUES (1, 1, 'Setup VPC', 'Configure private network', 1, '2023-02-01', TRUE, 10);
INSERT INTO project_tasks (task_id, project_id, task_name, description, assigned_to, due_date, is_completed, estimated_hours) VALUES (2, 1, 'Database Migration', 'Migrate production DB', 2, '2023-03-01', FALSE, 40);
INSERT INTO project_tasks (task_id, project_id, task_name, description, assigned_to, due_date, is_completed, estimated_hours) VALUES (3, 2, 'Wireframe Design', 'Create initial layouts', 3, '2023-03-15', TRUE, 20);
INSERT INTO project_tasks (task_id, project_id, task_name, description, assigned_to, due_date, is_completed, estimated_hours) VALUES (4, 2, 'Color Palette', 'Finalize brand colors', 4, '2023-04-01', FALSE, 15);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(200);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE project_tasks ADD COLUMN created_by_user VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN updated_by_user VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN archival_date DATE;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_members ADD COLUMN assigned_role_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE departments ADD COLUMN website_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(100);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN educational_background TEXT;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE employees ADD COLUMN language_skills TEXT;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN office_seat_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN stakeholders TEXT;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE projects ADD COLUMN dev_ops_pipeline_link VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN ticket_reference_number VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN tag_list TEXT;
ALTER TABLE project_tasks ADD COLUMN feedback_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN resolution_date DATE;
ALTER TABLE project_tasks ADD COLUMN bug_severity VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN client_visible BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN project_phase VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN recurrence_interval VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN attachment_path TEXT;
ALTER TABLE project_tasks ADD COLUMN custom_metadata_json TEXT;
ALTER TABLE project_tasks ADD COLUMN last_updated_timestamp TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN created_timestamp TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN source_repository_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN commit_hash VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN branch_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN code_review_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN qa_passed_by VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN deploy_ready BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN production_deploy_date DATE;
ALTER TABLE project_tasks ADD COLUMN rollback_plan_needed BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN outage_impact_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN security_review_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN privacy_impact_assessment_ref VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN data_classification VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN resource_group_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN cloud_provider_region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN infrastructure_as_code_path VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN monitoring_alert_threshold NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN log_retention_days INTEGER;
ALTER TABLE project_tasks ADD COLUMN business_unit_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN legacy_system_ref VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN migration_priority VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN audit_trail_log_ref VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN training_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN internal_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN public_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN version_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN release_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_automated BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN test_coverage_percentage NUMERIC(5, 2);
ALTER TABLE project_tasks ADD COLUMN build_job_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN release_note_content TEXT;
ALTER TABLE project_tasks ADD COLUMN post_mortem_report_link VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN project_owner_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN active_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN sequence_order INTEGER;
ALTER TABLE project_tasks ADD COLUMN category_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN color_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN icon_name VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_template BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN parent_project_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN access_level_required VARCHAR(50)