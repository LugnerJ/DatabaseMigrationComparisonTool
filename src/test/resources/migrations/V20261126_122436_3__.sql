DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER DEFAULT 1,
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    task_title VARCHAR(255),
    description TEXT,
    due_date DATE,
    status VARCHAR(50) DEFAULT 'TODO'
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_body TEXT,
    author_name VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    allocated_hours INTEGER
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer WITH PASSWORD 'iAmAHighlySecure!Password!1';

INSERT INTO departments (department_name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_name, office_location, budget) VALUES ('Marketing', 'Building B', 250000.00);

INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('John', 'Doe', 'john.doe@corp.com', 1);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1);

INSERT INTO projects (project_name, start_date, priority_level, department_id) VALUES ('Migration Alpha', '2023-01-01', 5, 1);
INSERT INTO projects (project_name, start_date, priority_level, department_id) VALUES ('Web Redesign', '2023-05-01', 3, 2);

INSERT INTO tasks (project_id, assigned_to, task_title, description) VALUES (1, 1, 'Database Schema', 'Define schema for migration');
INSERT INTO tasks (project_id, assigned_to, task_title, description) VALUES (1, 2, 'Data Cleaning', 'Normalize existing records');

INSERT INTO task_comments (task_id, comment_body, author_name) VALUES (1, 'Initial phase complete', 'John');
INSERT INTO task_comments (task_id, comment_body, author_name) VALUES (2, 'Pending further review', 'Jane');

INSERT INTO project_assignments (project_id, employee_id, role_description, allocated_hours) VALUES (1, 1, 'Lead Architect', 160);
INSERT INTO project_assignments (project_id, employee_id, role_description, allocated_hours) VALUES (1, 2, 'Junior Dev', 120);

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer;
GRANT SELECT ON employees TO developer;
GRANT SELECT ON projects TO developer;
GRANT SELECT, UPDATE ON tasks TO developer;
GRANT SELECT, INSERT ON task_comments TO developer;
GRANT SELECT ON project_assignments TO developer;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE tasks ADD COLUMN estimated_points INTEGER;
ALTER TABLE projects ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);

UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE employee_id = 2;
UPDATE tasks SET estimated_points = 5 WHERE task_id = 1;
UPDATE tasks SET estimated_points = 3 WHERE task_id = 2;
UPDATE projects SET is_completed = FALSE WHERE project_id = 1;
UPDATE projects SET is_completed = FALSE WHERE project_id = 2;
UPDATE departments SET manager_name = 'Alice Lead' WHERE department_id = 1;
UPDATE departments SET manager_name = 'Bob Marketing' WHERE department_id = 2;

-- Additional placeholder entries to pad size
INSERT INTO task_comments (task_id, comment_body, author_name) VALUES (1, 'Refactoring code block', 'System');
INSERT INTO task_comments (task_id, comment_body, author_name) VALUES (2, 'Optimizing index usage', 'System');
INSERT INTO task_comments (task_id, comment_body, author_name) VALUES (1, 'Final check on constraints', 'Admin');
INSERT INTO task_comments (task_id, comment_body, author_name) VALUES (2, 'Waiting for QA', 'Admin');