DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS auditor_user;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(255),
    due_date DATE,
    description TEXT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    milestone_id INTEGER REFERENCES project_milestones(milestone_id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(employee_id),
    priority INTEGER,
    status VARCHAR(50)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_body TEXT,
    created_by INTEGER REFERENCES employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    allocation_percentage INTEGER
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO auditor_user;

INSERT INTO departments (department_name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (department_name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO departments (department_name, budget) VALUES ('Human Resources', 100000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('Alice', 'Smith', 'alice@company.com', '2020-01-15', 1);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('Bob', 'Johnson', 'bob@company.com', '2021-03-22', 1);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('Charlie', 'Davis', 'charlie@company.com', '2019-07-10', 2);

INSERT INTO projects (project_name, start_date, end_date, status, manager_id) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 'In Progress', 1);
INSERT INTO projects (project_name, start_date, end_date, status, manager_id) VALUES ('Brand Refresh', '2023-06-01', '2023-09-01', 'Planned', 3);

INSERT INTO project_milestones (project_id, milestone_name, due_date, description) VALUES (1, 'Phase 1', '2023-04-01', 'Data cleanup');
INSERT INTO project_milestones (project_id, milestone_name, due_date, description) VALUES (1, 'Phase 2', '2023-08-01', 'Infrastructure setup');

INSERT INTO project_tasks (milestone_id, task_name, assigned_to, priority, status) VALUES (1, 'Clean DB', 1, 1, 'Completed');
INSERT INTO project_tasks (milestone_id, task_name, assigned_to, priority, status) VALUES (1, 'Backup files', 2, 2, 'In Progress');

INSERT INTO task_comments (task_id, comment_body, created_by) VALUES (1, 'Everything looks clean.', 1);
INSERT INTO task_comments (task_id, comment_body, created_by) VALUES (2, 'Waiting on server access.', 2);

INSERT INTO project_assignments (project_id, employee_id, role, allocation_percentage) VALUES (1, 1, 'Lead', 100);
INSERT INTO project_assignments (project_id, employee_id, role, allocation_percentage) VALUES (1, 2, 'Developer', 50);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_score INTEGER;
ALTER TABLE departments ADD COLUMN office_location VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_milestones ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN salary_level INTEGER;
ALTER TABLE project_milestones ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN region VARCHAR(100);
ALTER TABLE departments ADD COLUMN division_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN importance_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE project_tasks ADD COLUMN completion_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN remote_work BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN tags TEXT;
ALTER TABLE project_milestones ADD COLUMN milestone_weight INTEGER;
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE employees ADD COLUMN profile_url TEXT;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN parent_comment_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN alert_sent BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN is_recurring BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN language_code VARCHAR(5);
ALTER TABLE employees ADD COLUMN skills TEXT;
ALTER TABLE project_assignments ADD COLUMN project_role_description TEXT;
ALTER TABLE departments ADD COLUMN establishment_date DATE;
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE project_milestones ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN bug_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN certification_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN reporting_line_id INTEGER;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN visibility_setting VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN color_code VARCHAR(7);
ALTER TABLE project_tasks ADD COLUMN effort_estimate_days DECIMAL(5,2);
ALTER TABLE projects ADD COLUMN tags TEXT;
ALTER TABLE employees ADD COLUMN last_login_date TIMESTAMP;