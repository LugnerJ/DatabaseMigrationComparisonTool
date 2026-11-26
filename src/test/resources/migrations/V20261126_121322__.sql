DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS service_app_user;
CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    status VARCHAR(50),
    due_date TIMESTAMP WITH TIME ZONE
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    content TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    entity_type VARCHAR(50),
    entity_id INTEGER,
    action_type VARCHAR(50),
    performed_by VARCHAR(100),
    timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    allocation_percentage INTEGER,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO service_app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_app_user;
INSERT INTO departments (name, code, budget) VALUES ('Engineering', 'ENG', 500000.00);
INSERT INTO departments (name, code, budget) VALUES ('Human Resources', 'HR', 100000.00);
INSERT INTO departments (name, code, budget) VALUES ('Marketing', 'MKT', 250000.00);
INSERT INTO departments (name, code, budget) VALUES ('Finance', 'FIN', 300000.00);
INSERT INTO departments (name, code, budget) VALUES ('Sales', 'SLS', 400000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Smith', 'alice.smith@corp.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Jones', 'bob.jones@corp.com', 1, 85000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Charlie', 'Brown', 'charlie.b@corp.com', 2, 60000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('David', 'Davis', 'david.davis@corp.com', 3, 75000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Eve', 'Evans', 'eve.evans@corp.com', 4, 110000);
INSERT INTO projects (title, description, manager_id) VALUES ('Migration Alpha', 'Database Migration Project', 1);
INSERT INTO projects (title, description, manager_id) VALUES ('Q4 Marketing', 'Q4 Campaign', 4);
INSERT INTO projects (title, description, manager_id) VALUES ('Budget Review', 'Annual Budget Cleanup', 5);
INSERT INTO projects (title, description, manager_id) VALUES ('HR Portal', 'Employee self service', 3);
INSERT INTO projects (title, description, manager_id) VALUES ('Security Audit', 'Reviewing compliance', 1);
INSERT INTO tasks (project_id, title, priority, status) VALUES (1, 'Backup old DB', 5, 'Completed');
INSERT INTO tasks (project_id, title, priority, status) VALUES (1, 'Schema Creation', 5, 'In Progress');
INSERT INTO tasks (project_id, title, priority, status) VALUES (2, 'Ad Campaign', 3, 'Pending');
INSERT INTO tasks (project_id, title, priority, status) VALUES (3, 'Analyze spend', 4, 'In Progress');
INSERT INTO tasks (project_id, title, priority, status) VALUES (4, 'Update policies', 2, 'Pending');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Initial backup successful');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 2, 'Working on table definitions');
INSERT INTO task_comments (task_id, author_id, content) VALUES (4, 5, 'Need more data');
INSERT INTO task_comments (task_id, author_id, content) VALUES (5, 3, 'Drafting HR policies');
INSERT INTO task_comments (task_id, author_id, content) VALUES (3, 4, 'Marketing push started');
INSERT INTO project_assignments (project_id, employee_id, allocation_percentage) VALUES (1, 1, 100);
INSERT INTO project_assignments (project_id, employee_id, allocation_percentage) VALUES (1, 2, 50);
INSERT INTO project_assignments (project_id, employee_id, allocation_percentage) VALUES (2, 4, 80);
INSERT INTO project_assignments (project_id, employee_id, allocation_percentage) VALUES (3, 5, 100);
INSERT INTO project_assignments (project_id, employee_id, allocation_percentage) VALUES (4, 3, 75);
INSERT INTO audit_logs (entity_type, entity_id, action_type, performed_by) VALUES ('project', 1, 'CREATE', 'admin');
INSERT INTO audit_logs (entity_type, entity_id, action_type, performed_by) VALUES ('employee', 1, 'UPDATE', 'admin');
INSERT INTO audit_logs (entity_type, entity_id, action_type, performed_by) VALUES ('task', 1, 'COMPLETE', 'alice.smith');
INSERT INTO audit_logs (entity_type, entity_id, action_type, performed_by) VALUES ('department', 1, 'UPDATE', 'admin');
INSERT INTO audit_logs (entity_type, entity_id, action_type, performed_by) VALUES ('project_member', 1, 'INSERT', 'admin');