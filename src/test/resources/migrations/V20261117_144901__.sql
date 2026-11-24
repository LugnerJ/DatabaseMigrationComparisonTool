DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS app_user_01;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    role_description TEXT
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    description TEXT,
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    details TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    assigned_to INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    content TEXT,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE analyst_role;
CREATE ROLE manager_role;
CREATE USER app_user_01 WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_role;
GRANT SELECT ON employees TO analyst_role;
GRANT SELECT ON projects TO analyst_role;
GRANT SELECT ON tasks TO analyst_role;
GRANT SELECT ON task_comments TO analyst_role;
GRANT SELECT ON project_assignments TO analyst_role;

GRANT ALL PRIVILEGES ON departments TO manager_role;
GRANT ALL PRIVILEGES ON employees TO manager_role;
GRANT ALL PRIVILEGES ON projects TO manager_role;
GRANT ALL PRIVILEGES ON tasks TO manager_role;
GRANT ALL PRIVILEGES ON task_comments TO manager_role;
GRANT ALL PRIVILEGES ON project_assignments TO manager_role;

GRANT analyst_role TO app_user_01;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'HR', 'Building B', 100000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'Finance', 'Building C', 250000.00);

INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary) VALUES (1, 1, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 85000.00);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary) VALUES (2, 1, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 92000.00);

INSERT INTO projects (project_id, name, start_date, end_date, status, priority, manager_id) VALUES (101, 'Migration', '2023-01-01', '2023-12-31', 'Active', 1, 1);
INSERT INTO projects (project_id, name, start_date, end_date, status, priority, manager_id) VALUES (102, 'Upgrade', '2024-01-01', '2024-06-30', 'Planned', 2, 2);

INSERT INTO tasks (task_id, project_id, title, details, estimated_hours, actual_hours, assigned_to) VALUES (1001, 101, 'DB Setup', 'Initialize PostgreSQL', 20, 15, 1);
INSERT INTO tasks (task_id, project_id, title, details, estimated_hours, actual_hours, assigned_to) VALUES (1002, 101, 'Schema Creation', 'Define tables', 40, 45, 2);

INSERT INTO task_comments (comment_id, task_id, author_id, content) VALUES (1, 1001, 1, 'Initial setup complete');
INSERT INTO task_comments (comment_id, task_id, author_id, content) VALUES (2, 1001, 2, 'Pending review');

INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name) VALUES (1, 101, 1, 'Lead');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name) VALUES (2, 101, 2, 'Developer');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN bio TEXT;
ALTER TABLE employees ADD COLUMN linkedin_profile VARCHAR(255);
ALTER TABLE employees ADD COLUMN github_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN slack_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE employees ADD COLUMN language_skills TEXT;

ALTER TABLE projects ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE projects ADD COLUMN deliverables_list TEXT;
ALTER TABLE projects ADD COLUMN tech_stack TEXT;
ALTER TABLE projects ADD COLUMN compliance_tags TEXT;
ALTER TABLE projects ADD COLUMN stakeholders TEXT;
ALTER TABLE projects ADD COLUMN client_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;

ALTER TABLE tasks ADD COLUMN severity_score INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_ids INTEGER[];
ALTER TABLE tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE tasks ADD COLUMN documentation_url VARCHAR(255);
ALTER TABLE tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE tasks ADD COLUMN qa_owner_id INTEGER;
ALTER TABLE tasks ADD COLUMN is_urgent BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN internal_notes TEXT;

ALTER TABLE departments ADD COLUMN division VARCHAR(100);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN cost_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_emp_id INTEGER;
ALTER TABLE departments ADD COLUMN working_hours_start TIME;
ALTER TABLE departments ADD COLUMN working_hours_end TIME;
ALTER TABLE departments ADD COLUMN internal_routing_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE departments ADD COLUMN operational_flag BOOLEAN;
ALTER TABLE departments ADD COLUMN regional_code VARCHAR(10);