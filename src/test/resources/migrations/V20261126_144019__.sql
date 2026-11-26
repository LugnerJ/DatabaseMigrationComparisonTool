DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_items;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS app_manager;
DROP ROLE IF EXISTS app_user;
CREATE ROLE app_manager WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(12, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned'
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_type VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_items (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200) NOT NULL,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES task_items(task_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    content TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    task_id INTEGER REFERENCES task_items(task_id),
    hours_allocated INTEGER DEFAULT 0,
    is_billable BOOLEAN DEFAULT TRUE
);
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_items TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO app_manager;
GRANT SELECT ON departments TO app_user;
GRANT SELECT ON employees TO app_user;
GRANT SELECT ON projects TO app_user;
GRANT SELECT ON project_members TO app_user;
GRANT SELECT ON task_items TO app_user;
GRANT SELECT ON task_comments TO app_user;
GRANT SELECT ON project_assignments TO app_user;
INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 250000);
INSERT INTO employees (dept_id, first_name, last_name, email, salary) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 85000);
INSERT INTO employees (dept_id, first_name, last_name, email, salary) VALUES (1, 'Bob', 'Jones', 'bob@company.com', 92000);
INSERT INTO projects (name, description, status) VALUES ('Database Migration', 'Migrate legacy data to Postgres', 'active');
INSERT INTO task_items (project_id, title, priority) VALUES (1, 'Setup Tables', 1);
INSERT INTO project_members (project_id, emp_id, role_type) VALUES (1, 1, 'Lead');
INSERT INTO task_comments (task_id, emp_id, content) VALUES (1, 1, 'Initial migration schema created');
INSERT INTO project_assignments (emp_id, task_id, hours_allocated) VALUES (2, 1, 40);
INSERT INTO project_assignments (emp_id, task_id, hours_allocated) VALUES (1, 1, 20);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Building C', 100000);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Building D', 300000);
INSERT INTO employees (dept_id, first_name, last_name, email, salary) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', 60000);
INSERT INTO employees (dept_id, first_name, last_name, email, salary) VALUES (3, 'Diana', 'Prince', 'diana@company.com', 75000);
INSERT INTO projects (name, description, status) VALUES ('Q3 Campaign', 'Marketing strategy', 'planned');
INSERT INTO task_items (project_id, title, priority) VALUES (2, 'Draft Content', 2);
INSERT INTO project_members (project_id, emp_id, role_type) VALUES (2, 3, 'Support');
INSERT INTO task_comments (task_id, emp_id, content) VALUES (2, 3, 'Content draft pending');
INSERT INTO project_assignments (emp_id, task_id, hours_allocated) VALUES (3, 2, 10);
INSERT INTO departments (name, location, budget) VALUES ('Finance', 'Building E', 400000);
INSERT INTO departments (name, location, budget) VALUES ('Logistics', 'Building F', 150000);
INSERT INTO employees (dept_id, first_name, last_name, email, salary) VALUES (1, 'Eve', 'Adams', 'eve@company.com', 95000);
INSERT INTO employees (dept_id, first_name, last_name, email, salary) VALUES (4, 'Frank', 'Wright', 'frank@company.com', 70000);
INSERT INTO projects (name, description, status) VALUES ('Cloud Infra', 'Cloud setup', 'active');
INSERT INTO task_items (project_id, title, priority) VALUES (3, 'Backup config', 1);
INSERT INTO project_members (project_id, emp_id, role_type) VALUES (3, 4, 'Consultant');
INSERT INTO task_comments (task_id, emp_id, content) VALUES (3, 4, 'Backup configured successfully');
INSERT INTO project_assignments (emp_id, task_id, hours_allocated) VALUES (4, 3, 50);
INSERT INTO employees (dept_id, first_name, last_name, email, salary) VALUES (2, 'Grace', 'Hopper', 'grace@company.com', 120000);
INSERT INTO projects (name, description, status) VALUES ('Research', 'Market analysis', 'active');
INSERT INTO task_items (project_id, title, priority) VALUES (4, 'Data collection', 3);
INSERT INTO project_members (project_id, emp_id, role_type) VALUES (4, 2, 'Lead');
INSERT INTO task_comments (task_id, emp_id, content) VALUES (4, 2, 'Started collecting metrics');
INSERT INTO project_assignments (emp_id, task_id, hours_allocated) VALUES (2, 4, 15);