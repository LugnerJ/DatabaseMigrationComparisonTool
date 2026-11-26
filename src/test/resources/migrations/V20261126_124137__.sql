DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS intern_user;

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER intern_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2)
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2)
);

CREATE TABLE employee_profiles (
    profile_id SERIAL PRIMARY KEY,
    employee_id INTEGER UNIQUE REFERENCES employees(employee_id),
    bio TEXT,
    skills TEXT[],
    linkedin_url VARCHAR(255)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    priority INTEGER,
    status VARCHAR(50)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_assigned VARCHAR(100)
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_role;
GRANT SELECT ON employees TO intern_user;

INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Marketing', 'London', 250000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('HR', 'Berlin', 150000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Sales', 'Tokyo', 300000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Research', 'Paris', 400000.00);

INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 85000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Bob', 'Jones', 'bob@company.com', 72000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Charlie', 'Brown', 'charlie@company.com', 65000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('David', 'Wilson', 'david@company.com', 95000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Eve', 'Davis', 'eve@company.com', 78000.00);

INSERT INTO projects (project_name, start_date, dept_id) VALUES ('Apollo', '2023-01-01', 1);
INSERT INTO projects (project_name, start_date, dept_id) VALUES ('Zephyr', '2023-02-15', 1);
INSERT INTO projects (project_name, start_date, dept_id) VALUES ('Horizon', '2023-03-10', 2);
INSERT INTO projects (project_name, start_date, dept_id) VALUES ('Velocity', '2023-04-05', 4);
INSERT INTO projects (project_name, start_date, dept_id) VALUES ('Nimbus', '2023-05-20', 5);

INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Setup DB', 1, 'Completed');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'API Design', 2, 'In Progress');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (2, 'UI Prototyping', 1, 'Pending');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (3, 'Campaign Launch', 3, 'Pending');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (4, 'Client Meeting', 2, 'Completed');

INSERT INTO project_assignments (employee_id, project_id, role_assigned) VALUES (1, 1, 'Lead');
INSERT INTO project_assignments (employee_id, project_id, role_assigned) VALUES (2, 1, 'Developer');
INSERT INTO project_assignments (employee_id, project_id, role_assigned) VALUES (3, 2, 'Designer');
INSERT INTO project_assignments (employee_id, project_id, role_assigned) VALUES (4, 3, 'Manager');
INSERT INTO project_assignments (employee_id, project_id, role_assigned) VALUES (5, 4, 'Sales Rep');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN office_id INTEGER;
ALTER TABLE employees ADD COLUMN access_level INTEGER;
ALTER TABLE employees ADD COLUMN remote_work BOOLEAN;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE employees ADD COLUMN gender VARCHAR(20);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN probation_end DATE;
ALTER TABLE employees ADD COLUMN years_experience INTEGER;
ALTER TABLE employees ADD COLUMN education_level VARCHAR(100);
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE employees ADD COLUMN login_attempts INTEGER;
ALTER TABLE employees ADD COLUMN account_locked BOOLEAN;
ALTER TABLE projects ADD COLUMN status VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN risk_factor VARCHAR(50);
ALTER TABLE projects ADD COLUMN external_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN documentation_path TEXT;
ALTER TABLE projects ADD COLUMN git_repo_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN meeting_link VARCHAR(255);
ALTER TABLE projects ADD COLUMN slack_channel VARCHAR(100);
ALTER TABLE projects ADD COLUMN jira_project_key VARCHAR(20);
ALTER TABLE projects ADD COLUMN confluence_space VARCHAR(100);
ALTER TABLE projects ADD COLUMN architecture_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(50);
ALTER TABLE projects ADD COLUMN tech_stack TEXT[];
ALTER TABLE projects ADD COLUMN testing_framework VARCHAR(100);
ALTER TABLE projects ADD COLUMN code_review_policy VARCHAR(255);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE projects ADD COLUMN data_classification VARCHAR(50);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE departments ADD COLUMN functional_area VARCHAR(100);
ALTER TABLE departments ADD COLUMN head_of_department INTEGER;
ALTER TABLE departments ADD COLUMN internal_mail_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN fiscal_year_start INTEGER;
ALTER TABLE departments ADD COLUMN office_floor INTEGER;
ALTER TABLE departments ADD COLUMN building_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN security_zone VARCHAR(20);
ALTER TABLE departments ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE departments ADD COLUMN work_policy VARCHAR(50);
ALTER TABLE departments ADD COLUMN facility_manager_id INTEGER;
ALTER TABLE departments ADD COLUMN maintenance_schedule VARCHAR(255);
ALTER TABLE departments ADD COLUMN capacity_limit INTEGER;
ALTER TABLE departments ADD COLUMN public_facing BOOLEAN;
ALTER TABLE departments ADD COLUMN branding_template VARCHAR(100);
ALTER TABLE departments ADD COLUMN wiki_link VARCHAR(255);
ALTER TABLE departments ADD COLUMN org_chart_id INTEGER;
ALTER TABLE departments ADD COLUMN board_representative_id INTEGER;
ALTER TABLE task_comments ADD COLUMN author_id INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN pinned BOOLEAN;
ALTER TABLE task_comments ADD COLUMN importance_score INTEGER;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE task_comments ADD COLUMN reply_to_comment_id INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE task_comments ADD COLUMN category VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN internal_only BOOLEAN;
ALTER TABLE task_comments ADD COLUMN flag_count INTEGER;
ALTER TABLE task_comments ADD COLUMN resolution_status VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN source_ip VARCHAR(45);
ALTER TABLE task_comments ADD COLUMN browser_info VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN device_type VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN session_id VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN validation_code VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN audit_timestamp TIMESTAMP;