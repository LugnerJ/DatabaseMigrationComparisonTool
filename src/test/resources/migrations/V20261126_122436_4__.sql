DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_updates;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS company_roles;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS team_lead;
CREATE TABLE company_roles (
    role_id INTEGER PRIMARY KEY,
    role_name VARCHAR(255) NOT NULL,
    role_level INTEGER NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget_code VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    role_id INTEGER REFERENCES company_roles(role_id),
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    status VARCHAR(50)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(50),
    priority_level INTEGER
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    task_description TEXT,
    due_date DATE,
    completion_percentage INTEGER DEFAULT 0
);
CREATE TABLE task_updates (
    update_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    updated_by INTEGER REFERENCES employees(emp_id),
    update_text TEXT,
    update_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_body TEXT,
    is_private BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    assignment_role VARCHAR(100),
    hours_allocated INTEGER
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER team_lead WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT ON task_updates TO project_manager;
GRANT SELECT ON employees TO project_manager;
GRANT SELECT ON company_roles TO project_manager;
GRANT SELECT ON departments TO project_manager;
GRANT SELECT, UPDATE ON tasks TO team_lead;
GRANT SELECT, INSERT ON task_comments TO team_lead;
GRANT SELECT ON projects TO team_lead;
GRANT SELECT ON project_assignments TO team_lead;
INSERT INTO company_roles (role_id, role_name, role_level) VALUES (1, 'Director', 10);
INSERT INTO company_roles (role_id, role_name, role_level) VALUES (2, 'Manager', 8);
INSERT INTO company_roles (role_id, role_name, role_level) VALUES (3, 'Developer', 5);
INSERT INTO departments (dept_id, dept_name, location, budget_code) VALUES (10, 'Engineering', 'Building A', 'ENG-001');
INSERT INTO departments (dept_id, dept_name, location, budget_code) VALUES (20, 'Product', 'Building B', 'PRD-001');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, role_id, dept_id, salary) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 1, 10, 150000);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, role_id, dept_id, salary) VALUES (2, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 2, 20, 120000);
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, status, priority_level) VALUES (100, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 'In Progress', 1);
INSERT INTO tasks (task_id, project_id, assigned_to, task_description, due_date, completion_percentage) VALUES (500, 100, 2, 'Setup Infrastructure', '2023-06-01', 50);
INSERT INTO task_comments (comment_id, task_id, author_id, comment_body, is_private) VALUES (900, 500, 1, 'Ensure security headers are applied', FALSE);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, assignment_role, hours_allocated) VALUES (1, 100, 2, 'Lead Architect', 400);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE projects ADD COLUMN confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE company_roles ADD COLUMN bonus_eligibility BOOLEAN DEFAULT TRUE;
ALTER TABLE company_roles ADD COLUMN description TEXT;
ALTER TABLE project_assignments ADD COLUMN start_date DATE DEFAULT CURRENT_DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE task_comments ADD COLUMN reply_to_comment_id INTEGER;
ALTER TABLE task_updates ADD COLUMN status_change VARCHAR(50);
ALTER TABLE task_updates ADD COLUMN complexity_score INTEGER;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN archive_status BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN linkedin_profile VARCHAR(255);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE departments ADD COLUMN department_head VARCHAR(100);
ALTER TABLE departments ADD COLUMN contact_extension INTEGER;
ALTER TABLE company_roles ADD COLUMN certification_required BOOLEAN DEFAULT FALSE;
ALTER TABLE company_roles ADD COLUMN base_hours_per_week INTEGER DEFAULT 40;
ALTER TABLE project_assignments ADD COLUMN billing_rate_multiplier NUMERIC(3,2) DEFAULT 1.00;
ALTER TABLE project_assignments ADD COLUMN is_primary_assignment BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN sentiment_score INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_updates ADD COLUMN impact_summary TEXT;
ALTER TABLE task_updates ADD COLUMN resource_utilized_hours INTEGER;