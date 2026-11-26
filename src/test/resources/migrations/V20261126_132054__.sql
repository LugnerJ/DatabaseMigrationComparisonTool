DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(id),
    priority INTEGER DEFAULT 1,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    summary VARCHAR(500),
    details TEXT,
    deadline TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    progress_percentage INTEGER DEFAULT 0
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    content TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT ON employees TO developer_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 200000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Building C', 100000.00);
INSERT INTO departments (name, location, budget) VALUES ('Finance', 'Building C', 150000.00);
INSERT INTO departments (name, location, budget) VALUES ('Operations', 'Building A', 300000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000.00, 'Lead Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 85000.00, 'Developer');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 75000.00, 'Marketing Lead');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Diana', 'Prince', 'diana@company.com', 1, 90000.00, 'DevOps');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Edward', 'Norton', 'edward@company.com', 4, 80000.00, 'Accountant');
INSERT INTO projects (title, description, status, manager_id, priority) VALUES ('Cloud Migration', 'Migrate on-prem to AWS', 'In Progress', 1, 1);
INSERT INTO projects (title, description, status, manager_id, priority) VALUES ('Brand Refresh', 'New logo and branding', 'Planning', 3, 2);
INSERT INTO projects (title, description, status, manager_id, priority) VALUES ('Salary Audit', 'Comprehensive audit', 'Active', 5, 3);
INSERT INTO projects (title, description, status, manager_id, priority) VALUES ('Internal Portal', 'Employee self-service tool', 'In Progress', 1, 2);
INSERT INTO projects (title, description, status, manager_id, priority) VALUES ('Office Renovation', 'Redesign layouts', 'On Hold', 5, 5);
INSERT INTO tasks (project_id, assigned_to, summary, details, estimated_hours, progress_percentage) VALUES (1, 2, 'Setup VPC', 'Configure network VPC settings', 20, 100);
INSERT INTO tasks (project_id, assigned_to, summary, details, estimated_hours, progress_percentage) VALUES (1, 4, 'Setup DB', 'Provision RDS instance', 15, 80);
INSERT INTO tasks (project_id, assigned_to, summary, details, estimated_hours, progress_percentage) VALUES (4, 2, 'Create Login', 'Implement OAuth logic', 40, 20);
INSERT INTO tasks (project_id, assigned_to, summary, details, estimated_hours, progress_percentage) VALUES (4, 2, 'Create Dashboard', 'Design React components', 50, 0);
INSERT INTO tasks (project_id, assigned_to, summary, details, estimated_hours, progress_percentage) VALUES (2, 3, 'Create assets', 'Vector files', 30, 50);
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Looks good, proceeding to next step.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 2, 'Waiting on approval for credentials.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (3, 2, 'OAuth implementation is tricky.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (5, 3, 'Drafts submitted.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 2, 'Task completed.');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 1, 'Manager');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 4, 'DevOps');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (2, 3, 'Lead');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (4, 2, 'Developer');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN is_read BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10,2);
ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 1;
ALTER TABLE tasks ALTER COLUMN progress_percentage SET DEFAULT 0;
ALTER TABLE departments ALTER COLUMN budget SET DEFAULT 0.00;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'New';
ALTER TABLE tasks ALTER COLUMN severity_level SET DEFAULT 'Normal';
ALTER TABLE employees ALTER COLUMN hire_date SET DEFAULT CURRENT_DATE;
ALTER TABLE departments ALTER COLUMN name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN summary SET NOT NULL;
ALTER TABLE projects ALTER COLUMN title SET NOT NULL;
ALTER TABLE task_comments ALTER COLUMN content SET NOT NULL;
INSERT INTO departments (name, location) VALUES ('QA', 'Building A');
INSERT INTO employees (first_name, last_name, email) VALUES ('John', 'Doe', 'john@company.com');
INSERT INTO projects (title, status) VALUES ('Project X', 'New');
INSERT INTO tasks (project_id, summary) VALUES (1, 'Testing phase');
INSERT INTO task_comments (task_id, content) VALUES (1, 'Initial comment');
INSERT INTO project_assignments (project_id, employee_id) VALUES (1, 1);
UPDATE employees SET salary = 50000 WHERE id = 1;
UPDATE projects SET budget_estimate = 10000 WHERE id = 1;
UPDATE tasks SET actual_hours = 10 WHERE id = 1;
UPDATE departments SET internal_code = 'ENG01' WHERE id = 1;
UPDATE task_comments SET is_read = TRUE WHERE id = 1;
UPDATE project_assignments SET hourly_rate = 50.00 WHERE id = 1;
INSERT INTO departments (name, location) VALUES ('Sales', 'Building B');
INSERT INTO employees (first_name, last_name, email) VALUES ('Jane', 'Doe', 'jane@company.com');
INSERT INTO projects (title, status) VALUES ('Project Y', 'New');
INSERT INTO tasks (project_id, summary) VALUES (2, 'Sales planning');
INSERT INTO task_comments (task_id, content) VALUES (2, 'Sales meeting notes');
INSERT INTO project_assignments (project_id, employee_id) VALUES (2, 2);
UPDATE employees SET phone_number = '555-0101' WHERE id = 2;
UPDATE projects SET budget_estimate = 20000 WHERE id = 2;
UPDATE tasks SET severity_level = 'High' WHERE id = 2;
UPDATE departments SET internal_code = 'SLS01' WHERE id = 2;
UPDATE task_comments SET is_read = TRUE WHERE id = 2;
UPDATE project_assignments SET hourly_rate = 60.00 WHERE id = 2;
INSERT INTO departments (name, location) VALUES ('Legal', 'Building C');
INSERT INTO employees (first_name, last_name, email) VALUES ('Jack', 'Smith', 'jack@company.com');
INSERT INTO projects (title, status) VALUES ('Project Z', 'New');
INSERT INTO tasks (project_id, summary) VALUES (3, 'Review contract');
INSERT INTO task_comments (task_id, content) VALUES (3, 'Legal review pending');
INSERT INTO project_assignments (project_id, employee_id) VALUES (3, 3);
UPDATE employees SET address = '123 Main St' WHERE id = 3;
UPDATE projects SET budget_estimate = 30000 WHERE id = 3;
UPDATE tasks SET severity_level = 'Urgent' WHERE id = 3;
UPDATE departments SET internal_code = 'LEG01' WHERE id = 3;
UPDATE task_comments SET is_read = FALSE WHERE id = 3;
UPDATE project_assignments SET hourly_rate = 70.00 WHERE id = 3