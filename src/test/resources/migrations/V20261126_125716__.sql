DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS intern_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    priority INTEGER
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    status VARCHAR(50)
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(100),
    assigned_at DATE DEFAULT CURRENT_DATE
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER intern_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO developer_role;
GRANT SELECT ON project_assignments TO developer_role;

GRANT SELECT ON projects TO intern_user;
GRANT SELECT ON tasks TO intern_user;

INSERT INTO departments (department_id, name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 85000);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (2, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 75000);
INSERT INTO projects (project_id, project_name, start_date, department_id, priority) VALUES (1, 'Database Migration', '2023-01-01', 1, 1);
INSERT INTO tasks (task_id, project_id, title, description, assigned_to, status) VALUES (1, 1, 'Schema Creation', 'Build tables', 1, 'In Progress');
INSERT INTO task_comments (comment_id, task_id, author_id, content) VALUES (1, 1, 1, 'Started migration logic');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_name) VALUES (1, 1, 1, 'Lead Architect');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_name) VALUES (2, 1, 2, 'Backend Developer');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN severity VARCHAR(20);
ALTER TABLE tasks ADD COLUMN estimated_hours NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;

COMMENT ON TABLE employees IS 'Table for storing company staff data';
COMMENT ON COLUMN employees.salary IS 'Annual salary in USD';
COMMENT ON TABLE tasks IS 'Trackable work items';
COMMENT ON COLUMN tasks.status IS 'Status current state';
COMMENT ON TABLE departments IS 'Company department structure';
COMMENT ON TABLE projects IS 'Active company projects';
COMMENT ON TABLE project_assignments IS 'Linking table for projects and staff';
COMMENT ON TABLE task_comments IS 'Feedback loop for individual tasks';

INSERT INTO departments (department_id, name, location, budget, phone_number) VALUES (3, 'HR', 'Building C', 100000.00, '555-0101');
INSERT INTO departments (department_id, name, location, budget, phone_number) VALUES (4, 'Sales', 'Building D', 300000.00, '555-0102');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, active) VALUES (3, 'Charlie', 'Brown', 'charlie@company.com', 2, '2022-06-01', 60000, TRUE);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, active) VALUES (4, 'Diana', 'Prince', 'diana@company.com', 1, '2023-02-10', 95000, TRUE);
INSERT INTO projects (project_id, project_name, start_date, department_id, priority, is_archived) VALUES (2, 'Cloud Transition', '2023-05-01', 1, 2, FALSE);
INSERT INTO tasks (task_id, project_id, title, description, assigned_to, status, severity, estimated_hours) VALUES (2, 1, 'Review constraints', 'Audit foreign keys', 2, 'Pending', 'Medium', 10.5);
INSERT INTO tasks (task_id, project_id, title, description, assigned_to, status, severity, estimated_hours) VALUES (3, 2, 'Load Balance setup', 'Setup Nginx', 4, 'In Progress', 'High', 20.0);
INSERT INTO task_comments (comment_id, task_id, author_id, content, is_flagged) VALUES (2, 1, 2, 'Constraint audit complete', FALSE);
INSERT INTO task_comments (comment_id, task_id, author_id, content, is_flagged) VALUES (3, 2, 4, 'Ready for testing', FALSE);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_name, is_active) VALUES (3, 2, 4, 'DevOps Lead', TRUE);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_name, is_active) VALUES (4, 1, 3, 'Marketing Support', TRUE);