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
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    status VARCHAR(50) DEFAULT 'active'
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    manager_id INTEGER REFERENCES employees(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO project_manager;
INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'London', 250000.00);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', 85000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'Jane', 'Smith', 'jane.smith@corp.com', 92000);
INSERT INTO projects (manager_id, title, description, priority) VALUES (1, 'Migration Project', 'Database migration to PG 16', 5);
INSERT INTO tasks (project_id, assigned_to, title, estimated_hours) VALUES (1, 2, 'Setup Tables', 10);
INSERT INTO tasks (project_id, assigned_to, title, estimated_hours) VALUES (1, 2, 'Create Users', 5);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Initial setup started');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Tables are created');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 1, 'Users need high privileges');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 2, 'Passwords assigned');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 1, 'Lead');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 2, 'Contributor');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(11);
ALTER TABLE employees ADD COLUMN active_project_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN complexity_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
INSERT INTO departments (name, location, budget, internal_code) VALUES ('HR', 'Tokyo', 150000.00, 'HR001');
INSERT INTO departments (name, location, budget, internal_code) VALUES ('Finance', 'Berlin', 300000.00, 'FI001');
INSERT INTO employees (department_id, first_name, last_name, email, salary, middle_name) VALUES (2, 'Alice', 'Brown', 'alice.b@corp.com', 75000, 'Marie');
INSERT INTO employees (department_id, first_name, last_name, email, salary, middle_name) VALUES (3, 'Bob', 'White', 'bob.w@corp.com', 80000, 'James');
INSERT INTO employees (department_id, first_name, last_name, email, salary, middle_name) VALUES (4, 'Charlie', 'Green', 'charlie.g@corp.com', 95000, 'Lee');
INSERT INTO projects (manager_id, title, description, priority, cost_center) VALUES (3, 'AI Research', 'Implementing LLMs', 10, 'RND-01');
INSERT INTO projects (manager_id, title, description, priority, cost_center) VALUES (4, 'Auditing', 'Q4 Financial Audit', 8, 'FIN-09');
INSERT INTO tasks (project_id, assigned_to, title, estimated_hours, severity_level) VALUES (2, 3, 'Data Cleaning', 40, 'High');
INSERT INTO tasks (project_id, assigned_to, title, estimated_hours, severity_level) VALUES (3, 4, 'Compliance Report', 20, 'Critical');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (3, 3, 'Data is messy');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (4, 4, 'Need files by EOD');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (2, 3, 'Researcher');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (3, 4, 'Lead Auditor');
UPDATE employees SET salary = salary * 1.05 WHERE status = 'active';
UPDATE projects SET progress_percentage = 50 WHERE is_active = TRUE;
UPDATE tasks SET completed = TRUE WHERE due_date < CURRENT_DATE;
COMMIT;