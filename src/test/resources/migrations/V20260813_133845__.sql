DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100),
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255),
    priority INTEGER,
    status VARCHAR(50),
    assigned_to INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    assigned_hours INTEGER
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT ON departments TO project_manager;

GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;

INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 85000);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Bob', 'Jones', 'bob@company.com', 75000);
INSERT INTO departments (dept_name, manager_id) VALUES ('Engineering', 1);
INSERT INTO projects (project_name, budget, dept_id) VALUES ('Alpha', 500000.00, 1);
INSERT INTO project_tasks (project_id, task_title, priority, status) VALUES (1, 'Setup DB', 1, 'In Progress');
INSERT INTO project_tasks (project_id, task_title, priority, status) VALUES (1, 'Refactor UI', 2, 'Pending');
INSERT INTO task_comments (task_id, comment_text) VALUES (1, 'Initial migration setup');
INSERT INTO task_comments (task_id, comment_text) VALUES (2, 'Waiting for design assets');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_assignments (project_id, employee_id, assigned_hours) VALUES (1, 1, 40);
INSERT INTO project_assignments (project_id, employee_id, assigned_hours) VALUES (1, 2, 80);

ALTER TABLE employees ADD COLUMN department_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN office_location VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN complexity_level INTEGER;
ALTER TABLE projects ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN budget_allocation NUMERIC(15, 2);
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN budget SET DEFAULT 0;
ALTER TABLE project_tasks ALTER COLUMN status SET DEFAULT 'Open';
ALTER TABLE task_comments ALTER COLUMN comment_text SET NOT NULL;
ALTER TABLE employees ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_members ADD COLUMN joined_at DATE DEFAULT CURRENT_DATE;
ALTER TABLE project_assignments ADD COLUMN assigned_date DATE DEFAULT CURRENT_DATE;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN suffix VARCHAR(10);
ALTER TABLE projects ADD COLUMN project_lead INTEGER;
ALTER TABLE project_tasks ADD COLUMN severity_score INTEGER;
ALTER TABLE employees RENAME COLUMN email TO contact_email;
ALTER TABLE projects RENAME COLUMN project_name TO title;
ALTER TABLE project_tasks RENAME COLUMN task_title TO summary;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE project_members ADD COLUMN clearance_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN billable_rate NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN remote_status BOOLEAN;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE project_members ADD COLUMN is_primary BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN is_approved BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN last_reviewed_at TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN author_id INTEGER;
ALTER TABLE employees ADD COLUMN language_pref VARCHAR(20);
ALTER TABLE employees ADD COLUMN timezone VARCHAR(50);
ALTER TABLE projects ADD COLUMN currency VARCHAR(5);
ALTER TABLE departments ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE project_members ADD COLUMN performance_rating NUMERIC(3, 2);
ALTER TABLE project_assignments ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN is_internal BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN start_time TIME;
ALTER TABLE employees ADD COLUMN end_time TIME;
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE departments ADD COLUMN head_count_limit INTEGER;
ALTER TABLE project_members ADD COLUMN vacation_days INTEGER;
ALTER TABLE project_assignments ADD COLUMN task_category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN progress_pct INTEGER;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN skills_list TEXT;
ALTER TABLE employees ADD COLUMN education_level VARCHAR(100);
ALTER TABLE projects ADD COLUMN tags VARCHAR(255);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE project_members ADD COLUMN security_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN invoice_number VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN blockers TEXT;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0