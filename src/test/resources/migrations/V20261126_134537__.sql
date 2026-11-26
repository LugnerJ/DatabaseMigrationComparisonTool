DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(50),
    department_id INTEGER REFERENCES departments(department_id),
    priority INTEGER DEFAULT 1
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    content TEXT NOT NULL,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer;
GRANT SELECT ON employees TO developer;
GRANT SELECT, INSERT ON tasks TO developer;
GRANT SELECT, INSERT ON task_comments TO developer;
GRANT SELECT ON projects TO developer;

INSERT INTO departments (department_id, name, location, budget) VALUES (1, 'Engineering', 'New York', 500000);
INSERT INTO departments (department_id, name, location, budget) VALUES (2, 'Marketing', 'San Francisco', 300000);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, 95000);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, 88000);
INSERT INTO projects (project_id, project_name, start_date, department_id) VALUES (10, 'Cloud Migration', '2023-01-01', 1);
INSERT INTO tasks (task_id, project_id, assigned_to, title) VALUES (1001, 10, 101, 'Setup VPC');
INSERT INTO tasks (task_id, project_id, assigned_to, title) VALUES (1002, 10, 102, 'Configure RDS');
INSERT INTO task_comments (comment_id, task_id, employee_id, content) VALUES (1, 1001, 101, 'Infrastructure ready');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_name) VALUES (500, 10, 101, 'Lead Engineer');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_name) VALUES (501, 10, 102, 'Backend Developer');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE tasks ADD COLUMN difficulty_level INTEGER;
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255)[];
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE employees ADD COLUMN certifications TEXT[];
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;

INSERT INTO departments (department_id, name, location, budget) VALUES (3, 'HR', 'Chicago', 150000);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary, phone_number) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 3, 70000, '555-0101');
INSERT INTO projects (project_id, project_name, start_date, department_id, internal_code) VALUES (11, 'Recruitment Drive', '2023-06-01', 3, 'HR-2023');
INSERT INTO tasks (task_id, project_id, title, estimated_hours) VALUES (1003, 11, 'Draft job descriptions', 20);
INSERT INTO task_comments (comment_id, task_id, employee_id, content) VALUES (2, 1003, 103, 'First batch done');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_name) VALUES (502, 11, 103, 'HR Coordinator');

ALTER TABLE tasks RENAME COLUMN difficulty_level TO task_complexity;
ALTER TABLE projects RENAME COLUMN project_name TO title;
ALTER TABLE employees RENAME COLUMN salary TO base_salary;
ALTER TABLE departments RENAME COLUMN name TO dept_name;