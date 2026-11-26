DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS office_locations;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE office_locations (
    location_id INTEGER PRIMARY KEY,
    city VARCHAR(100) NOT NULL,
    country VARCHAR(100) NOT NULL,
    floor_count INTEGER DEFAULT 1,
    building_code VARCHAR(20) UNIQUE
);

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    office_id INTEGER REFERENCES office_locations(location_id),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(50),
    priority_level SMALLINT
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    task_description TEXT,
    due_date TIMESTAMP,
    completion_percentage SMALLINT DEFAULT 0
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_body TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(200),
    hours_allocated INTEGER
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO manager_user;
GRANT SELECT, INSERT ON task_comments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

GRANT SELECT ON office_locations TO developer_user;
GRANT SELECT ON departments TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON employees TO developer_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN created_by_user VARCHAR(100);
ALTER TABLE office_locations ADD COLUMN square_footage INTEGER;
ALTER TABLE office_locations ADD COLUMN needs_renovation BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE office_locations ADD COLUMN parking_capacity INTEGER;
ALTER TABLE project_assignments ADD COLUMN skill_required VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN performance_rating SMALLINT;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);

INSERT INTO office_locations (location_id, city, country, building_code, square_footage) VALUES (1, 'New York', 'USA', 'NY-01', 50000);
INSERT INTO departments (dept_id, dept_name, office_id, budget, internal_code) VALUES (10, 'Engineering', 1, 1000000.00, 'ENG-01');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, job_title) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', 10, 85000, 'Lead Engineer');
INSERT INTO projects (project_id, project_name, dept_id, status, priority_level) VALUES (100, 'Migration Project', 10, 'Active', 1);
INSERT INTO tasks (task_id, project_id, assigned_to, task_description, severity_level) VALUES (500, 100, 1, 'Initial Setup', 'High');
INSERT INTO task_comments (comment_id, task_id, author_id, comment_body) VALUES (9001, 500, 1, 'Starting the migration process now.');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description) VALUES (1001, 100, 1, 'Primary Backend');

UPDATE employees SET phone_number = '555-0199' WHERE emp_id = 1;
UPDATE projects SET client_name = 'Global Logistics' WHERE project_id = 100;
UPDATE departments SET department_head_id = 1 WHERE dept_id = 10;
UPDATE office_locations SET parking_capacity = 200 WHERE location_id = 1;
UPDATE tasks SET is_blocked = FALSE WHERE task_id = 500;
UPDATE task_comments SET is_pinned = TRUE WHERE comment_id = 9001;
UPDATE projects SET is_confidential = TRUE WHERE project_id = 100;
UPDATE employees SET emergency_contact = 'Jane Doe' WHERE emp_id = 1;
UPDATE office_locations SET needs_renovation = FALSE WHERE location_id = 1;
UPDATE project_assignments SET skill_required = 'SQL' WHERE assignment_id = 1001;
UPDATE tasks SET completion_percentage = 10 WHERE task_id = 500;
UPDATE departments SET budget = 1200000.00 WHERE dept_id = 10;
UPDATE employees SET middle_name = 'Q' WHERE emp_id = 1;
UPDATE projects SET project_lead_id = 1 WHERE project_id = 100;
UPDATE task_comments SET visibility_level = 'Public' WHERE comment_id = 9001;
UPDATE project_assignments SET performance_rating = 5 WHERE assignment_id = 1001;
UPDATE tasks SET created_by_user = 'admin' WHERE task_id = 500;
UPDATE employees SET home_address = '123 Main St' WHERE emp_id = 1;
UPDATE employees SET personal_email = 'john.d@email.com' WHERE emp_id = 1;
UPDATE projects SET status = 'In Progress' WHERE project_id = 100;
UPDATE office_locations SET floor_count = 5 WHERE location_id = 1;
UPDATE tasks SET due_date = CURRENT_DATE + 30 WHERE task_id = 500;
UPDATE departments SET internal_code = 'ENG-02' WHERE dept_id = 10;
UPDATE employees SET is_active = TRUE WHERE emp_id = 1;
UPDATE projects SET priority_level = 2 WHERE project_id = 100;
UPDATE office_locations SET city = 'New York City' WHERE location_id = 1;
UPDATE tasks SET task_description = 'Updated migration tasks' WHERE task_id = 500;
UPDATE task_comments SET comment_body = 'Updating progress...' WHERE comment_id = 9001;
UPDATE project_assignments SET hours_allocated = 40 WHERE assignment_id = 1001;
UPDATE employees SET job_title = 'Senior Lead Engineer' WHERE emp_id = 1;