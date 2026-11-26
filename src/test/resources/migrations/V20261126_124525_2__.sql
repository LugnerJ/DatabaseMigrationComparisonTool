DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    status VARCHAR(50) DEFAULT 'active'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id),
    priority_level INTEGER
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    task_description TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
    created_on TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    assignment_start DATE
);

CREATE ROLE manager_role;
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT manager_role TO developer_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('HR', 100000.00, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Finance', 300000.00, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Operations', 400000.00, 'Building E');

INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('John', 'Doe', 'john.doe@company.com', 1);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Jane', 'Smith', 'jane.smith@company.com', 1);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Bob', 'Brown', 'bob.brown@company.com', 2);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Alice', 'Davis', 'alice.davis@company.com', 2);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Charlie', 'Wilson', 'charlie.wilson@company.com', 3);

INSERT INTO projects (project_name, start_date, manager_id, priority_level) VALUES ('Alpha', '2023-01-01', 1, 1);
INSERT INTO projects (project_name, start_date, manager_id, priority_level) VALUES ('Beta', '2023-02-01', 2, 2);
INSERT INTO projects (project_name, start_date, manager_id, priority_level) VALUES ('Gamma', '2023-03-01', 1, 3);
INSERT INTO projects (project_name, start_date, manager_id, priority_level) VALUES ('Delta', '2023-04-01', 3, 1);
INSERT INTO projects (project_name, start_date, manager_id, priority_level) VALUES ('Epsilon', '2023-05-01', 4, 2);

INSERT INTO tasks (project_id, assigned_to, task_description, due_date) VALUES (1, 1, 'Architecture Design', '2023-06-01');
INSERT INTO tasks (project_id, assigned_to, task_description, due_date) VALUES (1, 2, 'API Implementation', '2023-07-01');
INSERT INTO tasks (project_id, assigned_to, task_description, due_date) VALUES (2, 3, 'Market Research', '2023-06-15');
INSERT INTO tasks (project_id, assigned_to, task_description, due_date) VALUES (3, 4, 'UI/UX Mockups', '2023-08-01');
INSERT INTO tasks (project_id, assigned_to, task_description, due_date) VALUES (4, 5, 'Policy Update', '2023-09-01');

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Initial phase complete');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 2, 'Working on endpoints');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (3, 3, 'Data gathered');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (4, 4, 'Drafting designs');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (5, 5, 'Legal review pending');

INSERT INTO project_assignments (project_id, employee_id, role_description, assignment_start) VALUES (1, 1, 'Lead', '2023-01-01');
INSERT INTO project_assignments (project_id, employee_id, role_description, assignment_start) VALUES (1, 2, 'Dev', '2023-01-01');
INSERT INTO project_assignments (project_id, employee_id, role_description, assignment_start) VALUES (2, 3, 'Analyst', '2023-02-01');
INSERT INTO project_assignments (project_id, employee_id, role_description, assignment_start) VALUES (3, 4, 'Designer', '2023-03-01');
INSERT INTO project_assignments (project_id, employee_id, role_description, assignment_start) VALUES (4, 5, 'Coordinator', '2023-04-01');

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN status VARCHAR(20) DEFAULT 'planned';
ALTER TABLE tasks ADD COLUMN severity INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN is_private BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE tasks ADD COLUMN effort_hours INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE employees ADD COLUMN skill_level INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN verification_required BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN assignment_end DATE;
ALTER TABLE employees ADD COLUMN office_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE tasks ADD COLUMN labels VARCHAR(255);
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(100);