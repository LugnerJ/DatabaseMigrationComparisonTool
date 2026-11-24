DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_attachments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS junior_dev;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INT REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary_level INT DEFAULT 1,
    office_floor INT,
    emergency_contact VARCHAR(255)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    status VARCHAR(50) DEFAULT 'planned',
    priority INT DEFAULT 3,
    start_date DATE,
    end_date DATE,
    manager_id INT REFERENCES employees(id),
    description TEXT,
    tags TEXT[]
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    assignee_id INT REFERENCES employees(id),
    due_date TIMESTAMP,
    estimated_hours INT,
    actual_hours INT,
    status VARCHAR(50) DEFAULT 'open',
    complexity_score INT,
    notes TEXT
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(id),
    author_id INT REFERENCES employees(id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_attachments (
    id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(id),
    file_path TEXT NOT NULL,
    file_type VARCHAR(50),
    uploaded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    project_id INT REFERENCES projects(id),
    employee_id INT REFERENCES employees(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_attachments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;
GRANT SELECT ON departments TO junior_dev;
GRANT SELECT, UPDATE(status, actual_hours, notes) ON tasks TO junior_dev;
GRANT SELECT, INSERT ON task_comments TO junior_dev;
GRANT SELECT ON projects TO junior_dev;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS location VARCHAR(255);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS manager_id INT;
ALTER TABLE employees ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS skype_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS budget_allocated NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS dependencies INT[];
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS blocker_reason TEXT;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS is_internal BOOLEAN DEFAULT FALSE;
ALTER TABLE task_attachments ADD COLUMN IF NOT EXISTS file_size_bytes BIGINT;
ALTER TABLE task_attachments ADD COLUMN IF NOT EXISTS checksum VARCHAR(64);
INSERT INTO departments (name, code, budget) VALUES ('Engineering', 'ENG', 500000.00);
INSERT INTO departments (name, code, budget) VALUES ('Human Resources', 'HR', 100000.00);
INSERT INTO departments (name, code, budget) VALUES ('Marketing', 'MKT', 200000.00);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Alice', 'Smith', 'alice@company.com', 1);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Bob', 'Jones', 'bob@company.com', 1);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2);
INSERT INTO projects (name, status, priority, manager_id) VALUES ('Database Migration', 'active', 1, 1);
INSERT INTO projects (name, status, priority, manager_id) VALUES ('Legacy Cleanup', 'planned', 2, 1);
INSERT INTO tasks (project_id, title, assignee_id, status) VALUES (1, 'Setup Schema', 2, 'in_progress');
INSERT INTO tasks (project_id, title, assignee_id, status) VALUES (1, 'Migrate Data', 2, 'open');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Ensure all constraints are valid.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 2, 'Working on the base tables now.');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (2, 2, 'Developer');