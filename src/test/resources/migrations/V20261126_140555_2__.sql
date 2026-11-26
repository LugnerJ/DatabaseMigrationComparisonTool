DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    lead_emp_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(50)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    title VARCHAR(255),
    description TEXT,
    priority INTEGER,
    due_date DATE
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    created_by INTEGER REFERENCES employees(emp_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN bio TEXT;
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;

ALTER TABLE projects ADD COLUMN cost_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_score INTEGER;
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE projects ADD COLUMN project_manager_notes TEXT;
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);

ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE tasks ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE tasks ADD COLUMN completion_percentage INTEGER;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'HR', 'Building B', 100000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 1, 90000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (2, 'Bob', 'Jones', 'bob@company.com', 2, 60000);
INSERT INTO projects (project_id, project_name, lead_emp_id) VALUES (101, 'Migration Alpha', 1);
INSERT INTO tasks (task_id, project_id, assigned_to, title) VALUES (1001, 101, 1, 'Setup DB');
INSERT INTO task_comments (comment_id, task_id, comment_text, created_by) VALUES (1, 1001, 'Started migration.', 1);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name) VALUES (1, 101, 1, 'Lead');

UPDATE employees SET middle_name = 'Jane' WHERE emp_id = 1;
UPDATE projects SET risk_level = 'Low' WHERE project_id = 101;
UPDATE tasks SET estimated_hours = 40 WHERE task_id = 1001;
UPDATE departments SET budget = 550000.00 WHERE dept_id = 1;
UPDATE tasks SET completion_percentage = 10 WHERE task_id = 1001;
UPDATE employees SET office_room = '101A' WHERE emp_id = 1;
UPDATE projects SET objective = 'System Upgrade' WHERE project_id = 101;
UPDATE tasks SET actual_hours = 5 WHERE task_id = 1001;
UPDATE employees SET bio = 'Senior Engineer' WHERE emp_id = 1;
UPDATE departments SET location = 'Building A Wing 2' WHERE dept_id = 1;
UPDATE employees SET is_remote = TRUE WHERE emp_id = 2;
UPDATE projects SET priority_score = 10 WHERE project_id = 101;
UPDATE tasks SET acceptance_criteria = 'Database running' WHERE task_id = 1001;
UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 1;
UPDATE departments SET updated_at = CURRENT_TIMESTAMP WHERE dept_id = 1;