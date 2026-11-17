DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_app;
DROP USER IF EXISTS data_analyst_app;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    deadline TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_text TEXT,
    author_name VARCHAR(255)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_app WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_app;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_app;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_app;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager_app;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager_app;

GRANT SELECT ON departments TO data_analyst_app;
GRANT SELECT ON employees TO data_analyst_app;
GRANT SELECT ON projects TO data_analyst_app;
GRANT SELECT ON project_tasks TO data_analyst_app;
GRANT SELECT ON task_comments TO data_analyst_app;
GRANT SELECT ON project_assignments TO data_analyst_app;

INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (1, 'Engineering', 'Building A', 5000000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (2, 'Marketing', 'Building B', 2000000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (3, 'HR', 'Building C', 1000000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (101, 'John', 'Doe', 'j.doe@company.com', 1, '2020-01-15', 95000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (102, 'Jane', 'Smith', 'j.smith@company.com', 1, '2021-03-22', 98000);
INSERT INTO projects (project_id, project_name, start_date, end_date, status) VALUES (500, 'Cloud Migration', '2023-01-01', '2023-12-31', 'In Progress');
INSERT INTO projects (project_id, project_name, start_date, end_date, status) VALUES (501, 'Internal Portal', '2023-06-01', '2023-09-01', 'Pending');
INSERT INTO project_tasks (task_id, project_id, task_description, priority, deadline) VALUES (1001, 500, 'Setup Database', 1, '2023-02-01 10:00:00');
INSERT INTO project_tasks (task_id, project_id, task_description, priority, deadline) VALUES (1002, 500, 'Configure Network', 2, '2023-03-01 12:00:00');
INSERT INTO task_comments (comment_id, task_id, comment_text, author_name) VALUES (9001, 1001, 'Database initialized', 'John Doe');
INSERT INTO project_assignments (assignment_id, emp_id, project_id) VALUES (8001, 101, 500);
INSERT INTO project_assignments (assignment_id, emp_id, project_id) VALUES (8002, 102, 500);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(50);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER REFERENCES departments(dept_id);
ALTER TABLE departments ADD COLUMN head_of_dept_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE project_assignments ADD COLUMN role_description VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN hours_allocated NUMERIC(5, 2);