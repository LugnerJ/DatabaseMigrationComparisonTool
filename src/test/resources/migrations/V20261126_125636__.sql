DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_assignments;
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
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    priority INTEGER DEFAULT 1
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    status VARCHAR(50),
    due_date TIMESTAMP,
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    commenter_id INTEGER REFERENCES employees(id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_assignments (
    task_id INTEGER REFERENCES tasks(id),
    employee_id INTEGER REFERENCES employees(id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role VARCHAR(50),
    PRIMARY KEY (task_id, employee_id)
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    operation VARCHAR(50),
    target_id INTEGER,
    changed_by VARCHAR(100),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT ON audit_logs TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON task_assignments TO developer_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 150000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 200000.00, 'Building C');

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 85000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 70000);

INSERT INTO projects (title, description, manager_id, priority) VALUES ('Database Migration', 'Migrate legacy data', 1, 1);
INSERT INTO projects (title, description, manager_id, priority) VALUES ('Cloud Infrastructure', 'Deploy AWS', 2, 2);

INSERT INTO tasks (project_id, title, status, estimated_hours) VALUES (1, 'Schema Design', 'Completed', 20);
INSERT INTO tasks (project_id, title, status, estimated_hours) VALUES (1, 'Data Migration', 'In Progress', 40);

INSERT INTO task_assignments (task_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO task_assignments (task_id, employee_id, role) VALUES (2, 2, 'Developer');

INSERT INTO task_comments (task_id, commenter_id, content) VALUES (1, 1, 'Initial schema design finalized.');
INSERT INTO task_comments (task_id, commenter_id, content) VALUES (2, 2, 'Staging environment setup complete.');

INSERT INTO audit_logs (table_name, operation, target_id, changed_by) VALUES ('employees', 'INSERT', 1, 'admin');
INSERT INTO audit_logs (table_name, operation, target_id, changed_by) VALUES ('employees', 'INSERT', 2, 'admin');
INSERT INTO audit_logs (table_name, operation, target_id, changed_by) VALUES ('employees', 'INSERT', 3, 'admin');
INSERT INTO audit_logs (table_name, operation, target_id, changed_by) VALUES ('projects', 'INSERT', 1, 'admin');
INSERT INTO audit_logs (table_name, operation, target_id, changed_by) VALUES ('projects', 'INSERT', 2, 'admin');
INSERT INTO audit_logs (table_name, operation, target_id, changed_by) VALUES ('tasks', 'INSERT', 1, 'admin');
INSERT INTO audit_logs (table_name, operation, target_id, changed_by) VALUES ('tasks', 'INSERT', 2, 'admin');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE tasks ADD COLUMN severity INTEGER;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);

UPDATE employees SET phone_number = '555-0101' WHERE id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE id = 3;
UPDATE projects SET budget_estimate = 50000.00 WHERE id = 1;
UPDATE projects SET budget_estimate = 75000.00 WHERE id = 2;
UPDATE tasks SET severity = 1 WHERE id = 1;
UPDATE tasks SET severity = 2 WHERE id = 2;
UPDATE departments SET contact_email = 'hr@company.com' WHERE id = 2;

CREATE INDEX idx_emp_email ON employees(email);
CREATE INDEX idx_task_project ON tasks(project_id);
CREATE INDEX idx_task_status ON tasks(status);
CREATE INDEX idx_project_manager ON projects(manager_id);

ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE tasks ALTER COLUMN status SET DEFAULT 'Pending';

COMMIT;