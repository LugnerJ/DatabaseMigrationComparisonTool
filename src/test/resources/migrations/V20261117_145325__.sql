DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_logs;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS team_member;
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
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(20) DEFAULT 'planned'
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES employees(emp_id),
    deadline TIMESTAMP,
    status VARCHAR(20) DEFAULT 'open'
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    created_by INTEGER REFERENCES employees(emp_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_logs (
    log_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    change_summary VARCHAR(500),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50),
    assigned_at DATE DEFAULT CURRENT_DATE
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER team_member WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_logs TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;
GRANT SELECT ON departments TO team_member;
GRANT SELECT ON employees TO team_member;
GRANT SELECT ON projects TO team_member;
GRANT SELECT, UPDATE(status) ON tasks TO team_member;
GRANT SELECT, INSERT ON task_comments TO team_member;
GRANT SELECT ON project_assignments TO team_member;
INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('HR', 'London', 200000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Marketing', 'Berlin', 300000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Sales', 'Tokyo', 400000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Operations', 'Paris', 250000.00);
INSERT INTO employees (first_name, last_name, email, dept_id) VALUES ('Alice', 'Smith', 'alice@company.com', 1);
INSERT INTO employees (first_name, last_name, email, dept_id) VALUES ('Bob', 'Jones', 'bob@company.com', 1);
INSERT INTO employees (first_name, last_name, email, dept_id) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2);
INSERT INTO employees (first_name, last_name, email, dept_id) VALUES ('David', 'Wilson', 'david@company.com', 3);
INSERT INTO employees (first_name, last_name, email, dept_id) VALUES ('Eve', 'Davis', 'eve@company.com', 4);
INSERT INTO projects (project_name, manager_id, status) VALUES ('Apollo', 1, 'in-progress');
INSERT INTO projects (project_name, manager_id, status) VALUES ('Gemini', 2, 'planned');
INSERT INTO projects (project_name, manager_id, status) VALUES ('Mercury', 3, 'completed');
INSERT INTO tasks (project_id, title, assigned_to, status) VALUES (1, 'Setup DB', 1, 'open');
INSERT INTO tasks (project_id, title, assigned_to, status) VALUES (1, 'Design Schema', 2, 'open');
INSERT INTO tasks (project_id, title, assigned_to, status) VALUES (2, 'Market Research', 4, 'open');
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (1, 'Database schema finalized', 1);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (2, 'Need to review index usage', 2);
INSERT INTO project_assignments (project_id, emp_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_assignments (project_id, emp_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_assignments (project_id, emp_id, role) VALUES (2, 3, 'Coordinator');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours NUMERIC(6, 2);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE task_logs ADD COLUMN changed_by INTEGER REFERENCES employees(emp_id);
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE departments ADD COLUMN manager_emp_id INTEGER