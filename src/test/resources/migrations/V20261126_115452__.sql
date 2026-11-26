DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2)
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER,
    owner_id INTEGER REFERENCES employees(id)
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER,
    assigned_to INTEGER REFERENCES employees(id),
    status VARCHAR(50) DEFAULT 'todo'
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employee_tasks (
    employee_id INTEGER REFERENCES employees(id),
    task_id INTEGER REFERENCES tasks(id),
    hours_logged INTEGER DEFAULT 0,
    PRIMARY KEY (employee_id, task_id)
);
CREATE TABLE project_assignments (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employee_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT, INSERT, UPDATE ON employee_tasks TO developer_user;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN last_updated_by INTEGER REFERENCES employees(id);
ALTER TABLE tasks ADD COLUMN complexity_level INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN tags TEXT[];
ALTER TABLE tasks ADD COLUMN review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN reviewer_id INTEGER REFERENCES employees(id);
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(id);
ALTER TABLE departments ADD COLUMN location VARCHAR(255);
ALTER TABLE departments ADD COLUMN office_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN visibility VARCHAR(20) DEFAULT 'public';
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN termination_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER DEFAULT 100;
ALTER TABLE employees ALTER COLUMN first_name SET DATA TYPE VARCHAR(150);
ALTER TABLE employees ALTER COLUMN last_name SET DATA TYPE VARCHAR(150);
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'not_started';
ALTER TABLE tasks ALTER COLUMN status SET DEFAULT 'open';
ALTER TABLE tasks ALTER COLUMN estimated_hours SET DEFAULT 0;
ALTER TABLE task_comments ALTER COLUMN comment_text SET NOT NULL;
ALTER TABLE employee_tasks ALTER COLUMN hours_logged SET DEFAULT 0;
INSERT INTO departments (name, code, budget) VALUES ('Engineering', 'ENG', 500000.00);
INSERT INTO departments (name, code, budget) VALUES ('Human Resources', 'HR', 100000.00);
INSERT INTO departments (name, code, budget) VALUES ('Marketing', 'MKT', 250000.00);
INSERT INTO employees (first_name, last_name, email, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', 'CTO');
INSERT INTO employees (first_name, last_name, email, job_title) VALUES ('Bob', 'Jones', 'bob@company.com', 'Developer');
INSERT INTO projects (title, status, priority) VALUES ('Cloud Migration', 'in_progress', 1);
INSERT INTO tasks (project_id, title, estimated_hours) VALUES (1, 'Setup AWS environment', 40);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Initial setup started');
INSERT INTO employee_tasks (employee_id, task_id, hours_logged) VALUES (2, 1, 10);
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Lead Backend Engineer');