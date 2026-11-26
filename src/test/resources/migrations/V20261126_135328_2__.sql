DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id),
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date DATE,
    assigned_to INTEGER REFERENCES employees(employee_id),
    estimated_hours INTEGER DEFAULT 0
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT NOT NULL,
    created_by INTEGER REFERENCES employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    hours_allocated INTEGER
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT ON departments TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE tasks ADD COLUMN severity VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;

INSERT INTO departments (department_id, name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (2, 'Design', 'Building B', 250000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (3, 'HR', 'Building C', 100000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (4, 'Sales', 'Building D', 300000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (5, 'Marketing', 'Building E', 200000.00);

INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary) VALUES (101, 'John', 'Doe', 'john.doe@corp.com', 1, 95000);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary) VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', 1, 98000);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary) VALUES (103, 'Alice', 'Brown', 'alice.brown@corp.com', 2, 85000);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary) VALUES (104, 'Bob', 'Wilson', 'bob.wilson@corp.com', 3, 75000);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary) VALUES (105, 'Charlie', 'Davis', 'charlie.davis@corp.com', 4, 80000);

INSERT INTO projects (project_id, project_name, start_date, manager_id, status, priority) VALUES (501, 'Migration Alpha', '2023-01-01', 101, 'active', 2);
INSERT INTO projects (project_id, project_name, start_date, manager_id, status, priority) VALUES (502, 'Redesign Beta', '2023-02-15', 103, 'active', 1);
INSERT INTO projects (project_id, project_name, start_date, manager_id, status, priority) VALUES (503, 'Q3 Outreach', '2023-03-10', 105, 'planned', 3);

INSERT INTO tasks (task_id, project_id, title, description, due_date, assigned_to, estimated_hours) VALUES (1001, 501, 'Database Schema', 'Normalize tables', '2023-04-01', 101, 40);
INSERT INTO tasks (task_id, project_id, title, description, due_date, assigned_to, estimated_hours) VALUES (1002, 501, 'API Security', 'Add JWT', '2023-04-15', 102, 30);
INSERT INTO tasks (task_id, project_id, title, description, due_date, assigned_to, estimated_hours) VALUES (1003, 502, 'UI Mockups', 'Create wireframes', '2023-05-01', 103, 50);

INSERT INTO task_comments (comment_id, task_id, comment_text, created_by) VALUES (1, 1001, 'Starting schema work', 101);
INSERT INTO task_comments (comment_id, task_id, comment_text, created_by) VALUES (2, 1001, 'Reviewing constraints', 102);

INSERT INTO project_assignments (assignment_id, project_id, employee_id, role, hours_allocated) VALUES (1, 501, 101, 'Lead', 100);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role, hours_allocated) VALUES (2, 501, 102, 'Dev', 80);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role, hours_allocated) VALUES (3, 502, 103, 'Designer', 60);

ALTER TABLE employees ALTER COLUMN phone_number SET DEFAULT 'N/A';
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'pending';
ALTER TABLE tasks ALTER COLUMN severity SET DEFAULT 'medium';
ALTER TABLE task_comments ALTER COLUMN is_flagged SET DEFAULT FALSE;

CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_task_proj ON tasks(project_id);
CREATE INDEX idx_task_assigned ON tasks(assigned_to);
CREATE INDEX idx_proj_manager ON projects(manager_id);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_user;
GRANT USAGE ON SCHEMA public TO developer_user;