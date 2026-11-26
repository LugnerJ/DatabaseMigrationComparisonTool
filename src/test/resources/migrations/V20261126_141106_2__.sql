DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS report_generator;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location_code INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    manager_id INTEGER REFERENCES employees(employee_id),
    total_estimated_hours INTEGER
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    status VARCHAR(50),
    due_date DATE,
    complexity_score INTEGER
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(employee_id),
    posted_at TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_description VARCHAR(255),
    allocation_percentage INTEGER
);

CREATE USER report_generator WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO report_generator;
GRANT SELECT ON employees TO report_generator;
GRANT SELECT ON projects TO report_generator;
GRANT SELECT ON tasks TO report_generator;
GRANT SELECT ON task_comments TO report_generator;
GRANT SELECT ON project_assignments TO report_generator;

GRANT SELECT, INSERT, UPDATE ON tasks TO data_analyst;
GRANT SELECT, INSERT, UPDATE ON task_comments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_phone VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(50);
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE employees ADD COLUMN certifications TEXT;

ALTER TABLE projects ADD COLUMN project_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_internal BOOLEAN;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;

ALTER TABLE tasks ADD COLUMN created_by_user VARCHAR(100);
ALTER TABLE tasks ADD COLUMN updated_by_user VARCHAR(100);

INSERT INTO departments (department_name, budget, location_code) VALUES ('Engineering', 5000000, 101);
INSERT INTO departments (department_name, budget, location_code) VALUES ('Human Resources', 1200000, 102);
INSERT INTO departments (department_name, budget, location_code) VALUES ('Marketing', 2500000, 103);

INSERT INTO employees (first_name, last_name, email, department_id, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, job_title) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 'Junior Developer');

INSERT INTO projects (project_name, priority_level, total_estimated_hours) VALUES ('Migration Alpha', 1, 1000);

INSERT INTO tasks (project_id, task_description, status, complexity_score) VALUES (1, 'Setup DB Schema', 'In Progress', 5);

INSERT INTO task_comments (task_id, comment_text, author_id, posted_at) VALUES (1, 'Initial migration script prepared', 1, CURRENT_TIMESTAMP);

INSERT INTO project_assignments (employee_id, project_id, role_description, allocation_percentage) VALUES (1, 1, 'Lead', 100);

UPDATE employees SET salary = 95000 WHERE employee_id = 1;
UPDATE projects SET end_date = '2025-12-31' WHERE project_id = 1;
UPDATE tasks SET status = 'Completed' WHERE task_id = 1;

DELETE FROM task_comments WHERE comment_id = 9999;
DELETE FROM project_assignments WHERE assignment_id = 9999;