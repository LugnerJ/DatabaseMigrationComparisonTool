DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    location_city VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    status VARCHAR(50),
    priority INTEGER,
    description TEXT
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completion_percentage INTEGER
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    commenter_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    assigned_date DATE
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON projects, tasks, task_comments TO manager_role;
GRANT manager_role TO analyst_user;

INSERT INTO departments (department_id, department_name, location_city, budget) VALUES (1, 'Engineering', 'New York', 5000000);
INSERT INTO departments (department_id, department_name, location_city, budget) VALUES (2, 'HR', 'San Francisco', 1000000);
INSERT INTO departments (department_id, department_name, location_city, budget) VALUES (3, 'Finance', 'Chicago', 2500000);
INSERT INTO departments (department_id, department_name, location_city, budget) VALUES (4, 'Marketing', 'Seattle', 1500000);

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, salary, job_title) VALUES (1, 'John', 'Doe', 'john.doe@example.com', '2020-01-01', 1, 95000, 'Software Engineer');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, salary, job_title) VALUES (2, 'Jane', 'Smith', 'jane.smith@example.com', '2019-05-15', 1, 105000, 'Senior Engineer');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, salary, job_title) VALUES (3, 'Alice', 'Johnson', 'alice.j@example.com', '2021-03-10', 2, 80000, 'HR Manager');

INSERT INTO projects (project_id, project_name, start_date, end_date, department_id, status, priority, description) VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 'In Progress', 1, 'Migrating on-prem servers to AWS');
INSERT INTO projects (project_id, project_name, start_date, end_date, department_id, status, priority, description) VALUES (2, 'Website Revamp', '2023-06-01', '2023-09-01', 4, 'Planned', 2, 'Redesigning public marketing site');

INSERT INTO tasks (task_id, project_id, task_name, assigned_to, due_date, estimated_hours, actual_hours, completion_percentage) VALUES (1, 1, 'Setup VPC', 1, '2023-02-01', 40, 35, 100);
INSERT INTO tasks (task_id, project_id, task_name, assigned_to, due_date, estimated_hours, actual_hours, completion_percentage) VALUES (2, 1, 'Database Migration', 2, '2023-04-01', 80, 0, 50);

INSERT INTO task_comments (comment_id, task_id, commenter_id, comment_text) VALUES (1, 1, 2, 'Looks good to go');
INSERT INTO task_comments (comment_id, task_id, commenter_id, comment_text) VALUES (2, 2, 1, 'Waiting on DBA access');

INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, assigned_date) VALUES (1, 1, 1, 'Lead Developer', '2023-01-01');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, assigned_date) VALUES (2, 1, 2, 'Architect', '2023-01-01');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN version_code INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN is_visible BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE tasks ADD COLUMN complexity_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN owner_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN importance_score INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE employees ADD COLUMN access_level INTEGER DEFAULT 1;