DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_user;

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(255),
    manager_id INT REFERENCES employees(employee_id),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    dept_id INT REFERENCES departments(dept_id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INT,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INT REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    task_details TEXT,
    completion_percentage INT DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id INT PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    author_id INT REFERENCES employees(employee_id),
    comment_text TEXT,
    comment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_public BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    hours_allocated INT,
    assigned_date DATE DEFAULT CURRENT_DATE
);

CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO app_admin;

GRANT SELECT ON employees TO app_user;
GRANT SELECT ON departments TO app_user;
GRANT SELECT ON projects TO app_user;
GRANT SELECT ON project_tasks TO app_user;
GRANT SELECT ON task_comments TO app_user;
GRANT SELECT ON project_assignments TO app_user;

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'John', 'Doe', 'john.doe@example.com', '2020-01-01', 75000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (2, 'Jane', 'Smith', 'jane.smith@example.com', '2021-03-15', 82000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (3, 'Bob', 'Johnson', 'bob.j@example.com', '2022-07-20', 68000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (4, 'Alice', 'Brown', 'alice.b@example.com', '2023-01-10', 95000.00);

INSERT INTO departments (dept_id, dept_name, location, manager_id, budget) VALUES (10, 'Engineering', 'Building A', 4, 500000.00);
INSERT INTO departments (dept_id, dept_name, location, manager_id, budget) VALUES (20, 'Sales', 'Building B', 2, 300000.00);

INSERT INTO projects (project_id, project_name, dept_id, start_date, status, priority, description) VALUES (100, 'Cloud Migration', 10, '2023-06-01', 'In Progress', 1, 'Migrating core services to AWS');
INSERT INTO projects (project_id, project_name, dept_id, start_date, status, priority, description) VALUES (101, 'Quarterly Audit', 20, '2023-09-01', 'Planned', 2, 'Financial audit for Q3');

INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, task_details, completion_percentage) VALUES (1000, 100, 'Setup VPC', 1, '2023-07-01', 'Configure Networking', 50);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, task_details, completion_percentage) VALUES (1001, 100, 'Data Sync', 3, '2023-08-01', 'Run initial data dump', 10);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, task_details, completion_percentage) VALUES (1002, 101, 'Collect Invoices', 2, '2023-09-15', 'Gather all paper receipts', 0);

INSERT INTO task_comments (comment_id, task_id, author_id, comment_text, is_public) VALUES (500, 1000, 1, 'Working on subnetting.', TRUE);
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text, is_public) VALUES (501, 1000, 4, 'Ensure ACLs are strict.', FALSE);

INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, hours_allocated) VALUES (1, 100, 1, 'Lead Engineer', 160);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, hours_allocated) VALUES (2, 100, 3, 'Developer', 120);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, hours_allocated) VALUES (3, 101, 2, 'Coordinator', 40);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_lead_id INT REFERENCES employees(employee_id);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN priority_level INT;
ALTER TABLE task_comments ADD COLUMN last_edited TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN status_flag VARCHAR(20);
ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Not Started';
ALTER TABLE departments ALTER COLUMN budget SET DEFAULT 0.00;
ALTER TABLE project_tasks ALTER COLUMN task_name SET DATA TYPE VARCHAR(500);
ALTER TABLE task_comments ALTER COLUMN comment_text SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN hours_allocated SET DEFAULT 0;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN description SET DATA TYPE VARCHAR(1000);
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN completion_percentage SET DEFAULT 0;
ALTER TABLE task_comments ALTER COLUMN comment_date SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ALTER COLUMN assigned_date SET DEFAULT CURRENT_DATE;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0.00;
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE departments ALTER COLUMN location SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_details SET DATA TYPE TEXT;
ALTER TABLE task_comments ALTER COLUMN is_public SET DEFAULT FALSE;
ALTER TABLE project_assignments ALTER COLUMN role_description SET NOT NULL;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE employees ADD COLUMN department_id INT REFERENCES departments(dept_id);
ALTER TABLE task_comments ADD COLUMN urgency_level INT DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN project_phase VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE departments ADD COLUMN parent_dept_id INT REFERENCES departments(dept_id);
ALTER TABLE project_tasks ADD COLUMN dependency_id INT REFERENCES project_tasks(task_id);
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN skill_required VARCHAR(100);
ALTER TABLE employees ALTER COLUMN hire_date SET DEFAULT CURRENT_DATE;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE departments ALTER COLUMN manager_id SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN assigned_to SET NOT NULL;
ALTER TABLE task_comments ALTER COLUMN author_id SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN employee_id SET NOT NULL;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN established_date DATE;
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN moderation_status VARCHAR(20) DEFAULT 'Pending';
ALTER TABLE project_assignments ADD COLUMN billing_rate NUMERIC(10, 2);
ALTER TABLE employees ALTER COLUMN email SET NOT NULL;
ALTER TABLE projects ALTER COLUMN start_date SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN project_id SET NOT NULL;
ALTER TABLE task_comments ALTER COLUMN task_id SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN project_id SET NOT NULL;
ALTER TABLE employees DROP COLUMN IF EXISTS middle_name;
ALTER TABLE projects DROP COLUMN IF EXISTS client_name;
ALTER TABLE departments DROP COLUMN IF EXISTS established_date;
ALTER TABLE project_tasks DROP COLUMN IF EXISTS is_archived;
ALTER TABLE task_comments DROP COLUMN IF EXISTS moderation_status;
ALTER TABLE project_assignments DROP COLUMN IF EXISTS billing_rate;
ALTER TABLE employees ALTER COLUMN phone_number SET DEFAULT '000-000-0000';
ALTER TABLE projects ALTER COLUMN category SET DEFAULT 'General';
ALTER TABLE departments ALTER COLUMN parent_dept_id DROP DEFAULT;
ALTER TABLE project_tasks ALTER COLUMN dependency_id DROP DEFAULT;
ALTER TABLE task_comments ALTER COLUMN attachment_path DROP DEFAULT;
ALTER TABLE project_assignments ALTER COLUMN skill_required DROP DEFAULT;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN completion_date TIMESTAMP;
ALTER TABLE departments ADD COLUMN head_office_id INT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE task_comments ADD COLUMN read_by_manager BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ALTER COLUMN last_login SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ALTER COLUMN completion_date DROP DEFAULT;
ALTER TABLE departments ALTER COLUMN head_office_id DROP DEFAULT;
ALTER TABLE project_tasks ALTER COLUMN estimated_hours SET DEFAULT 0;
ALTER TABLE task_comments ALTER COLUMN read_by_manager SET DEFAULT FALSE;
ALTER TABLE project_assignments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE employees RENAME COLUMN email TO contact_email;
ALTER TABLE projects RENAME COLUMN project_name TO title;
ALTER TABLE departments RENAME COLUMN dept_name TO name;
ALTER TABLE project_tasks RENAME COLUMN task_name TO summary;
ALTER TABLE task_comments RENAME COLUMN comment_text TO content;
ALTER TABLE project_assignments RENAME COLUMN role_description TO job_role