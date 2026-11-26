DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS auditor_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(50),
    manager_id INTEGER
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    status VARCHAR(20),
    dept_id INTEGER REFERENCES departments(dept_id),
    description TEXT,
    allocated_hours INTEGER,
    is_billable BOOLEAN
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200) NOT NULL,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP,
    completion_percentage INTEGER DEFAULT 0,
    severity_rank INTEGER,
    notes TEXT,
    created_by VARCHAR(50)
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    author_id INTEGER REFERENCES employees(emp_id),
    is_internal BOOLEAN
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(50),
    hours_worked INTEGER,
    assignment_date DATE
);

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_user;

GRANT SELECT ON departments TO auditor_user;
GRANT SELECT ON employees TO auditor_user;
GRANT SELECT ON projects TO auditor_user;
GRANT SELECT ON project_tasks TO auditor_user;
GRANT SELECT ON task_comments TO auditor_user;
GRANT SELECT ON project_assignments TO auditor_user;

INSERT INTO departments (dept_id, dept_name, office_location, budget_limit) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget_limit) VALUES (2, 'Marketing', 'Building B', 200000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget_limit) VALUES (3, 'HR', 'Building C', 100000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id, job_title) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 85000, 1, 'Lead Dev');
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id, job_title) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 75000, 1, 'Junior Dev');
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id, job_title) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 65000, 2, 'Marketing Lead');

INSERT INTO projects (project_id, project_name, start_date, status, dept_id, allocated_hours, is_billable) VALUES (1, 'Cloud Migration', '2023-01-01', 'Active', 1, 1000, TRUE);
INSERT INTO projects (project_id, project_name, start_date, status, dept_id, allocated_hours, is_billable) VALUES (2, 'Brand Refresh', '2023-02-01', 'Planning', 2, 500, FALSE);

INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, severity_rank) VALUES (1001, 1, 'Setup AWS', 101, 1);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, severity_rank) VALUES (1002, 1, 'Refactor DB', 102, 2);

INSERT INTO task_comments (comment_id, task_id, comment_text, author_id, is_internal) VALUES (5001, 1001, 'Infrastructure is ready', 101, FALSE);

INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name, hours_worked, assignment_date) VALUES (9001, 1, 101, 'Architect', 40, '2023-01-05');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name, hours_worked, assignment_date) VALUES (9002, 1, 102, 'Developer', 35, '2023-01-05');

ALTER TABLE departments ADD COLUMN description VARCHAR(255);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN urgency_flag BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN approved_by VARCHAR(50);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE employees ADD COLUMN remote_work BOOLEAN;
ALTER TABLE projects ADD COLUMN risk_factor INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimate_days INTEGER;
ALTER TABLE task_comments ADD COLUMN visible_to_client BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN skill_level INTEGER;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE task_comments ADD COLUMN sentiment_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN contract_type VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN financial_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN iteration_number INTEGER;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN billing_rate NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN facility_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN citizenship VARCHAR(50);
ALTER TABLE projects ADD COLUMN completion_target_date DATE;
ALTER TABLE project_tasks ADD COLUMN environment_type VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN attachment_flag BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN team_lead_id INTEGER;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN medical_clearance DATE;
ALTER TABLE projects ADD COLUMN business_unit VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE task_comments ADD COLUMN word_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN bonus_tier INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_type VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN hourly_cost NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN access_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE projects ADD COLUMN approval_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependency_type VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN read_by_everyone BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN resource_group VARCHAR(50)