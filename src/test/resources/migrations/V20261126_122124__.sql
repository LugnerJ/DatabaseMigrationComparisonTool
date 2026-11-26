DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS application_user_read;
DROP USER IF EXISTS application_user_write;

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary_grade INT DEFAULT 1,
    office_location VARCHAR(100) DEFAULT 'HQ'
);

CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    manager_id INT REFERENCES employees(employee_id),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'PLANNED',
    priority INT DEFAULT 3,
    description TEXT
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    milestone_name VARCHAR(150),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    milestone_id INT REFERENCES project_milestones(milestone_id),
    task_description VARCHAR(500),
    assigned_to INT REFERENCES employees(employee_id),
    estimated_hours INT DEFAULT 0,
    actual_hours INT DEFAULT 0
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    comment_text TEXT,
    author_name VARCHAR(100),
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role_description VARCHAR(100),
    assignment_start DATE
);

CREATE USER application_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER application_user_write WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON employees TO application_user_read;
GRANT SELECT ON company_departments TO application_user_read;
GRANT SELECT ON projects TO application_user_read;
GRANT SELECT ON project_milestones TO application_user_read;
GRANT SELECT ON project_tasks TO application_user_read;
GRANT SELECT ON task_comments TO application_user_read;
GRANT SELECT ON project_assignments TO application_user_read;

GRANT SELECT, INSERT, UPDATE ON employees TO application_user_write;
GRANT SELECT, INSERT, UPDATE ON company_departments TO application_user_write;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user_write;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO application_user_write;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_user_write;
GRANT SELECT, INSERT, UPDATE ON task_comments TO application_user_write;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO application_user_write;

INSERT INTO employees (first_name, last_name, email) VALUES ('Alice', 'Smith', 'alice@company.com');
INSERT INTO employees (first_name, last_name, email) VALUES ('Bob', 'Jones', 'bob@company.com');
INSERT INTO projects (project_name, start_date) VALUES ('Alpha Deployment', '2023-01-01');
INSERT INTO company_departments (department_name) VALUES ('Engineering');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(200);
ALTER TABLE projects ADD COLUMN contract_value NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN difficulty_score INT;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_milestones ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE company_departments ADD COLUMN floor_number INT;
ALTER TABLE company_departments ADD COLUMN requires_security_clearance BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INT;
ALTER TABLE project_assignments ADD COLUMN is_primary_project BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20) DEFAULT 'INTERNAL';
ALTER TABLE task_comments ADD COLUMN reaction_count INT DEFAULT 0;
ALTER TABLE employees ADD COLUMN certification_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE projects ADD COLUMN region_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN is_paused BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN deadline_timestamp TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INT;
ALTER TABLE project_milestones ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE company_departments ADD COLUMN operational_cost_center VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN start_timestamp TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN end_timestamp TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN is_edited BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE employees ADD COLUMN employment_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN manager_id INT;
ALTER TABLE projects ADD COLUMN industry_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN currency_type VARCHAR(3);
ALTER TABLE project_tasks ADD COLUMN tag_list TEXT;
ALTER TABLE project_tasks ADD COLUMN dependencies_list TEXT;
ALTER TABLE project_milestones ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE project_milestones ADD COLUMN gate_keeper_name VARCHAR(100);
ALTER TABLE company_departments ADD COLUMN head_count_limit INT;
ALTER TABLE company_departments ADD COLUMN is_virtual BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN project_role_id INT;
ALTER TABLE project_assignments ADD COLUMN reporting_line_manager_id INT;
ALTER TABLE task_comments ADD COLUMN attachment_exists BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN editor_username VARCHAR(100);