DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS company_meta;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS junior_developer;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE NOT NULL,
    salary INTEGER DEFAULT 0,
    status VARCHAR(50)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id),
    priority_level INTEGER DEFAULT 1
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    status VARCHAR(50) DEFAULT 'TODO'
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    comment_body TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE company_meta (
    meta_key VARCHAR(100) PRIMARY KEY,
    meta_value VARCHAR(500),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Human Resources', 100000.00);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 85000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Bob', 'Johnson', 'bob@company.com', 1, '2021-03-22', 75000);
INSERT INTO projects (project_name, start_date, manager_id, priority_level) VALUES ('Database Migration', '2023-09-01', 1, 5);
INSERT INTO tasks (project_id, task_description, assigned_to, due_date) VALUES (1, 'Setup schemas', 1, '2023-10-01');
INSERT INTO tasks (project_id, task_description, assigned_to, due_date) VALUES (1, 'Optimize queries', 2, '2023-10-15');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (1, 1, 'Schema design looks good.');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Backend Developer');
INSERT INTO company_meta (meta_key, meta_value) VALUES ('version', '1.0.0');
INSERT INTO company_meta (meta_key, meta_value) VALUES ('env', 'production');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN progress_percent INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER DEFAULT 1;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT ON tasks TO junior_developer;
GRANT SELECT ON projects TO junior_developer;
GRANT SELECT ON departments TO junior_developer;
REVOKE ALL PRIVILEGES ON TABLE task_comments FROM junior_developer;
CREATE INDEX idx_employee_email ON employees(email);
CREATE INDEX idx_task_project ON tasks(project_id);
CREATE INDEX idx_project_manager ON projects(manager_id);
CREATE INDEX idx_task_due ON tasks(due_date);
CREATE INDEX idx_dept_name ON departments(name);
CREATE INDEX idx_meta_key ON company_meta(meta_key);
CREATE INDEX idx_project_assignments_emp ON project_assignments(employee_id);
CREATE INDEX idx_tasks_status ON tasks(status);
CREATE INDEX idx_employees_status ON employees(status);
CREATE INDEX idx_projects_priority ON projects(priority_level);
ANALYZE departments;
ANALYZE employees;
ANALYZE projects;
ANALYZE tasks;
ANALYZE task_comments;
ANALYZE project_assignments;
ANALYZE company_meta;