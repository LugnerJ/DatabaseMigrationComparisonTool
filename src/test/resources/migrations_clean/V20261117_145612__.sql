DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_departments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_employees;
DROP USER IF EXISTS service_user_app;
DROP USER IF EXISTS report_viewer_user;

CREATE USER service_user_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE company_employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(255),
    last_name VARCHAR(255),
    email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    manager_id INTEGER,
    CONSTRAINT fk_manager FOREIGN KEY (manager_id) REFERENCES company_employees(employee_id)
);

CREATE TABLE project_departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) UNIQUE,
    head_employee_id INTEGER,
    office_location VARCHAR(255),
    CONSTRAINT fk_head FOREIGN KEY (head_employee_id) REFERENCES company_employees(employee_id)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES company_employees(employee_id),
    role_description TEXT,
    assignment_start_date DATE,
    hours_allocated INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES company_employees(employee_id),
    task_title VARCHAR(500),
    priority_level INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    deadline TIMESTAMP,
    notes TEXT,
    created_by VARCHAR(100),
    modified_by VARCHAR(100),
    is_billable BOOLEAN DEFAULT TRUE,
    external_ref_id VARCHAR(100)
);

INSERT INTO company_employees (employee_id, first_name, last_name, email, salary) VALUES (1, 'Alice', 'Smith', 'alice.smith@example.com', 95000.00);
INSERT INTO company_employees (employee_id, first_name, last_name, email, salary) VALUES (2, 'Bob', 'Johnson', 'bob.johnson@example.com', 82000.00);
INSERT INTO company_employees (employee_id, first_name, last_name, email, salary) VALUES (3, 'Charlie', 'Brown', 'charlie.b@example.com', 75000.00);

INSERT INTO projects (project_id, project_name, start_date, end_date, budget, status, manager_id) VALUES (101, 'Alpha Project', '2023-01-01', '2024-01-01', 500000.00, 'IN_PROGRESS', 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, budget, status, manager_id) VALUES (102, 'Beta Project', '2023-06-01', '2024-06-01', 250000.00, 'PLANNING', 2);

INSERT INTO project_departments (department_id, department_name, head_employee_id, office_location) VALUES (1, 'Engineering', 1, 'Building A');
INSERT INTO project_departments (department_id, department_name, head_employee_id, office_location) VALUES (2, 'Sales', 2, 'Building B');

INSERT INTO project_tasks (task_id, project_id, assigned_to, task_title, priority_level, estimated_hours) VALUES (1, 101, 2, 'Database Schema Design', 1, 40);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_title, priority_level, estimated_hours) VALUES (2, 101, 3, 'API Integration', 2, 80);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_title, priority_level, estimated_hours) VALUES (3, 102, 1, 'Market Research', 3, 20);

ALTER TABLE company_employees ADD COLUMN department_id INTEGER;
ALTER TABLE company_employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE company_employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE company_employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE company_employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE company_employees ADD COLUMN remote_work_status BOOLEAN DEFAULT FALSE;
ALTER TABLE company_employees ADD COLUMN internal_rank INTEGER DEFAULT 1;
ALTER TABLE company_employees ADD COLUMN last_performance_review DATE;
ALTER TABLE company_employees ADD COLUMN professional_certifications TEXT;
ALTER TABLE company_employees ADD COLUMN job_title VARCHAR(100);

ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN region_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN confidentiality_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN internal_notes TEXT;
ALTER TABLE projects ADD COLUMN is_funded BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN primary_technology_stack TEXT;
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE projects ADD COLUMN jira_link VARCHAR(500);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_viewer_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_user_app;

ALTER TABLE company_employees ADD COLUMN extra_data_field_a TEXT;
ALTER TABLE company_employees ADD COLUMN extra_data_field_b TEXT;
ALTER TABLE company_employees ADD COLUMN extra_data_field_c TEXT;
ALTER TABLE company_employees ADD COLUMN extra_data_field_d TEXT;
ALTER TABLE company_employees ADD COLUMN extra_data_field_e TEXT;
ALTER TABLE company_employees ADD COLUMN extra_data_field_f TEXT;
ALTER TABLE company_employees ADD COLUMN extra_data_field_g TEXT;
ALTER TABLE company_employees ADD COLUMN extra_data_field_h TEXT;
ALTER TABLE company_employees ADD COLUMN extra_data_field_i TEXT;
ALTER TABLE company_employees ADD COLUMN extra_data_field_j TEXT;

ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN resolution_summary TEXT;
ALTER TABLE project_tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN client_approval_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN sprint_identifier VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN story_points INTEGER;
ALTER TABLE project_tasks ADD COLUMN time_logged_sum NUMERIC(10, 2);

ALTER TABLE project_members ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE project_members ADD COLUMN is_primary_contact BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN reporting_manager_id INTEGER;
ALTER TABLE project_members ADD COLUMN total_time_spent NUMERIC(10, 2);
ALTER TABLE project_members ADD COLUMN is_full_time BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN project_allocation_percentage NUMERIC(5, 2);
ALTER TABLE project_members ADD COLUMN office_desk_id VARCHAR(20);
ALTER TABLE project_members ADD COLUMN emergency_access_granted BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN training_status VARCHAR(50);
ALTER TABLE project_members ADD COLUMN personal_bio TEXT;

GRANT USAGE ON SCHEMA public TO report_viewer_user;
GRANT USAGE ON SCHEMA public TO service_user_app;