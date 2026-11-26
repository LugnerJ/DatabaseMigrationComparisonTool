DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_attachments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    status VARCHAR(20) DEFAULT 'active'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    manager_id INTEGER REFERENCES employees(emp_id),
    start_date DATE,
    end_date DATE,
    priority SMALLINT DEFAULT 1
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(emp_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_attachments (
    attachment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    file_path TEXT,
    file_type VARCHAR(20),
    uploaded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description TEXT
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON departments, employees, projects, tasks TO developer_user;

INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('HR', 'Building B', 100000.00);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('John', 'Doe', 'john.doe@example.com', 1, 80000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 1, 95000);
INSERT INTO projects (project_name, manager_id, start_date, priority) VALUES ('Cloud Migration', 2, '2023-01-01', 3);
INSERT INTO tasks (project_id, title, description, assigned_to) VALUES (1, 'Setup VPC', 'Configure network infrastructure', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Initial setup started', 2);
INSERT INTO project_assignments (project_id, emp_id, role_description) VALUES (1, 1, 'Lead Infrastructure');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE task_attachments ADD COLUMN uploaded_by INTEGER;
ALTER TABLE project_assignments ADD COLUMN assigned_date DATE DEFAULT CURRENT_DATE;

INSERT INTO departments (dept_name, location, budget, internal_code) VALUES ('DevOps', 'Building C', 200000.00, 'DOPS');
INSERT INTO employees (first_name, last_name, email, dept_id, salary, middle_name) VALUES ('Alice', 'Brown', 'alice.b@example.com', 2, 75000, 'Marie');
INSERT INTO projects (project_name, manager_id, start_date, priority, progress_percentage) VALUES ('Security Audit', 1, '2023-05-01', 5, 10);
INSERT INTO tasks (project_id, title, description, assigned_to, severity_level) VALUES (2, 'Port Scan', 'Perform full network scan', 2, 'High');
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (2, 'Scan complete, awaiting report', 1);
INSERT INTO project_assignments (project_id, emp_id, role_description) VALUES (2, 2, 'Security Engineer');

ALTER TABLE employees ALTER COLUMN status SET DEFAULT 'active';
ALTER TABLE tasks ALTER COLUMN is_completed SET DEFAULT false;
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 1;

UPDATE employees SET salary = salary + 5000 WHERE dept_id = 1;
UPDATE projects SET progress_percentage = 25 WHERE project_id = 1;
UPDATE tasks SET severity_level = 'Medium' WHERE severity_level IS NULL;

DELETE FROM task_comments WHERE comment_text LIKE 'Legacy%';
DELETE FROM project_assignments WHERE role_description = 'None';

ALTER TABLE employees ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(100);
ALTER TABLE tasks ADD COLUMN est_hours INTEGER;
ALTER TABLE projects ADD COLUMN description TEXT;

CREATE INDEX idx_emp_dept ON employees(dept_id);
CREATE INDEX idx_task_proj ON tasks(project_id);
CREATE INDEX idx_proj_mgr ON projects(manager_id);

INSERT INTO departments (dept_name, location, budget) VALUES ('Finance', 'Building D', 300000.00);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Bob', 'White', 'bob.w@example.com', 3, 90000);
INSERT INTO projects (project_name, manager_id, start_date) VALUES ('Budget Review', 3, '2023-06-01');
INSERT INTO tasks (project_id, title, assigned_to) VALUES (3, 'Review Quarterly Reports', 3);
INSERT INTO project_assignments (project_id, emp_id, role_description) VALUES (3, 3, 'Financial Analyst');

ALTER TABLE tasks ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);

COMMIT;