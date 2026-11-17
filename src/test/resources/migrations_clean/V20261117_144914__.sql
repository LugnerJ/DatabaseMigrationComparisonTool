DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_attachments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(20)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    title VARCHAR(255),
    description TEXT,
    priority INTEGER,
    deadline TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_attachments (
    attachment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    file_name VARCHAR(255),
    file_path VARCHAR(500),
    uploaded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_role;
GRANT manager_role TO analyst_user;
INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'New York', 5000000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Human Resources', 'London', 1200000.00);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 95000.00);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Bob', 'Johnson', 'bob@company.com', 1, '2021-03-22', 88000.00);
INSERT INTO projects (project_name, start_date, end_date, manager_id, status) VALUES ('Cloud Migration', '2023-06-01', '2024-06-01', 1, 'In Progress');
INSERT INTO tasks (project_id, assigned_to, title, description, priority, deadline) VALUES (1, 2, 'Setup VPC', 'Configure network infrastructure', 1, '2023-08-01 17:00:00');
INSERT INTO tasks (project_id, assigned_to, title, description, priority, deadline) VALUES (1, 1, 'Security Review', 'Conduct internal audit', 2, '2023-09-01 17:00:00');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Ensure subnets are isolated.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 2, 'Audit documentation ready.');
INSERT INTO task_attachments (task_id, file_name, file_path) VALUES (1, 'network_diag.pdf', '/storage/docs/net.pdf');
INSERT INTO project_assignments (project_id, emp_id, role_description) VALUES (1, 1, 'Project Lead');
INSERT INTO project_assignments (project_id, emp_id, role_description) VALUES (1, 2, 'Cloud Architect');
UPDATE employees SET salary = salary * 1.05 WHERE dept_id = 1;
UPDATE projects SET status = 'Completed' WHERE project_id = 1 AND end_date < CURRENT_DATE;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE task_attachments ADD COLUMN file_size_bytes INTEGER;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE employees ADD COLUMN seniority_level VARCHAR(50);
ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE employees ALTER COLUMN hire_date SET DEFAULT CURRENT_DATE;
ALTER TABLE task_comments ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ALTER COLUMN assigned_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ADD COLUMN head_of_dept INTEGER;
ALTER TABLE tasks ADD COLUMN tags TEXT[];
ALTER TABLE projects ADD COLUMN tags TEXT[];
ALTER TABLE employees ADD COLUMN tags TEXT[];
ALTER TABLE projects ADD COLUMN department_id INTEGER REFERENCES departments(dept_id);
ALTER TABLE employees ADD COLUMN profile_picture_url TEXT;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE tasks ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN budget_total NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE task_attachments ADD COLUMN mime_type VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE tasks ADD COLUMN approval_required BOOLEAN;
ALTER TABLE departments ADD COLUMN active_status BOOLEAN;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE employees ADD COLUMN skills TEXT;
ALTER TABLE departments ADD COLUMN manager_emp_id INTEGER;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_work_eligible BOOLEAN;
ALTER TABLE tasks ADD COLUMN resolution_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN is_template BOOLEAN;
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE tasks ADD COLUMN feedback_summary TEXT;
ALTER TABLE projects ADD COLUMN total_tasks INTEGER;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE tasks ADD COLUMN recurring_pattern TEXT;
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE employees ADD COLUMN certification_status BOOLEAN;
ALTER TABLE tasks ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN access_group_id INTEGER;
ALTER TABLE employees ADD COLUMN direct_manager_id INTEGER;
ALTER TABLE tasks ADD COLUMN created_by_user INTEGER;
ALTER TABLE projects ADD COLUMN archival_status BOOLEAN;
ALTER TABLE employees ADD COLUMN access_level INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_cost NUMERIC(12, 2);
ALTER TABLE projects ADD COLUMN external_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE tasks ADD COLUMN next_action_date DATE;
ALTER TABLE projects ADD COLUMN revenue_projection NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN vacation_days_left INTEGER;
ALTER TABLE tasks ADD COLUMN template_id INTEGER;
ALTER TABLE projects ADD COLUMN category_id INTEGER;
ALTER TABLE employees ADD COLUMN disciplinary_record TEXT;
ALTER TABLE tasks ADD COLUMN checklist_items TEXT;
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(30)