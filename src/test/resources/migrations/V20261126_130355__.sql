DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS junior_dev_role;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS junior_dev_user;

CREATE ROLE manager_role;
CREATE ROLE junior_dev_role;

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT manager_role TO manager_user;
GRANT junior_dev_role TO junior_dev_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    performance_rating INTEGER,
    emergency_contact_name VARCHAR(255)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(50),
    priority_level INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    notes TEXT
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_description VARCHAR(255),
    assigned_on TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE ON departments, employees, projects, project_tasks, project_assignments TO manager_role;
GRANT SELECT ON departments, employees, projects, project_tasks TO junior_dev_role;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'HR', 'Building B', 100000.00, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (101, 'John', 'Doe', 'john.doe@corp.com', 1, 90000, '2020-01-01', TRUE, 5, 'Jane Doe');
INSERT INTO employees VALUES (102, 'Alice', 'Smith', 'alice.smith@corp.com', 1, 85000, '2021-06-15', TRUE, 4, 'Bob Smith');
INSERT INTO projects VALUES (501, 'Data Migration', 'Migrate DB to Postgres 16', '2023-01-01', '2024-01-01', 101, 'In Progress', 1);
INSERT INTO project_tasks VALUES (1001, 501, 'Schema Design', 102, '2023-02-01', 40, 35, TRUE, 'Completed ahead of schedule');
INSERT INTO project_assignments VALUES (9001, 102, 501, 'Lead Developer', CURRENT_TIMESTAMP);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN tax_id_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN slack_handle VARCHAR(100);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN work_anniversary DATE;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER;

ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_total NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_manager_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN repo_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN jira_link VARCHAR(500);
ALTER TABLE projects ADD COLUMN slack_channel VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE projects ADD COLUMN launch_date DATE;

ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN peer_reviewer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN quality_assurance_pass BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN hours_remaining INTEGER;
ALTER TABLE project_tasks ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN sprint_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN category_tag VARCHAR(50);

ALTER TABLE departments ADD COLUMN regional_manager VARCHAR(255);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN security_access_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE departments ADD COLUMN requires_ppe BOOLEAN;
ALTER TABLE departments ADD COLUMN primary_software VARCHAR(100);
ALTER TABLE departments ADD COLUMN vendor_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(50);
ALTER TABLE departments ADD COLUMN meeting_room_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN archive_folder_path VARCHAR(500);

ALTER TABLE project_assignments ADD COLUMN skill_set_used TEXT;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_temporary BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN onboarding_completed BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN training_required BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN approval_manager_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN weekly_checkin_day VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN performance_review_date DATE;
ALTER TABLE project_assignments ADD COLUMN mentor_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN comment_field TEXT;