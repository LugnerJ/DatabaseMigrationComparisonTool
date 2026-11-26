DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_staff;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS service_manager;
DROP USER IF EXISTS analyst_user;

CREATE USER service_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE department_staff (
    assignment_id SERIAL PRIMARY KEY,
    dept_id INTEGER NOT NULL REFERENCES departments(dept_id),
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    role_title VARCHAR(100),
    joined_date DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    assignment_role VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    due_date DATE,
    assigned_to INTEGER REFERENCES employees(employee_id),
    estimated_hours INTEGER,
    progress_percentage INTEGER
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    author_id INTEGER NOT NULL REFERENCES employees(employee_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    pa_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    assignment_meta VARCHAR(500)
);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN office_phone VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN;

GRANT SELECT, INSERT, UPDATE ON employees TO service_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO service_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO service_manager;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
GRANT SELECT ON projects TO analyst_user;

INSERT INTO employees (first_name, last_name, email) VALUES ('John', 'Doe', 'john.doe@corp.com');
INSERT INTO employees (first_name, last_name, email) VALUES ('Jane', 'Smith', 'jane.smith@corp.com');
INSERT INTO departments (dept_name, location) VALUES ('Engineering', 'Building A');
INSERT INTO departments (dept_name, location) VALUES ('Operations', 'Building B');
INSERT INTO projects (project_name, status, priority) VALUES ('Cloud Migration', 'In Progress', 1);
INSERT INTO projects (project_name, status, priority) VALUES ('Data Analytics', 'Planning', 2);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Refactor DB', 40);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Update API', 20);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (2, 'Dashboard Design', 80);

UPDATE employees SET salary = 75000.00 WHERE first_name = 'John';
UPDATE employees SET salary = 85000.00 WHERE first_name = 'Jane';
UPDATE projects SET description = 'Moving all legacy apps to cloud' WHERE project_name = 'Cloud Migration';
UPDATE projects SET description = 'Building new executive dashboard' WHERE project_name = 'Data Analytics';

DELETE FROM project_tasks WHERE estimated_hours < 5;
DELETE FROM employees WHERE first_name = 'Placeholder';

CREATE INDEX idx_emp_email ON employees(email);
CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_task_due ON project_tasks(due_date);
CREATE INDEX idx_dept_manager ON departments(manager_id);
CREATE INDEX idx_staff_dept ON department_staff(dept_id);

ALTER TABLE employees RENAME COLUMN office_phone TO contact_number;
ALTER TABLE departments RENAME COLUMN dept_name TO department_label;
ALTER TABLE projects RENAME COLUMN client_name TO primary_client;
ALTER TABLE project_tasks RENAME COLUMN task_name TO task_title;

COMMENT ON TABLE employees IS 'Core employee directory';
COMMENT ON TABLE projects IS 'Active business projects';
COMMENT ON COLUMN employees.salary IS 'Annual base salary in USD';
COMMENT ON COLUMN projects.priority IS '1-5 scale of importance';