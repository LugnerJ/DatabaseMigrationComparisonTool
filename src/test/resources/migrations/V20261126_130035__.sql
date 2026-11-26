DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    manager_id INTEGER REFERENCES employees(emp_id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(255),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    description TEXT,
    priority INTEGER,
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(255)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_milestones TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT ON project_milestones TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Design', 'Building B', 250000.00);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary) VALUES (1, 1, 'John', 'Doe', 'john.doe@example.com', 90000.00);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary) VALUES (2, 2, 'Jane', 'Smith', 'jane.smith@example.com', 85000.00);
INSERT INTO projects (project_id, project_name, manager_id, start_date, status) VALUES (101, 'Alpha Project', 1, '2023-01-01', 'In Progress');
INSERT INTO project_milestones (milestone_id, project_id, milestone_name, due_date) VALUES (1, 101, 'Phase 1 Completion', '2023-06-01');
INSERT INTO project_tasks (task_id, project_id, assigned_to, description, priority, estimated_hours) VALUES (1001, 101, 2, 'Design wireframes', 1, 40);
INSERT INTO task_comments (comment_id, task_id, comment_text) VALUES (1, 1001, 'Started working on the layout.');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description) VALUES (1, 101, 2, 'UI Designer');

ALTER TABLE employees ADD COLUMN hire_date DATE;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN external_reference_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN internal_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE task_comments ADD COLUMN author_name VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN is_internal BOOLEAN;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(512);

ALTER TABLE departments ALTER COLUMN dept_name SET DATA TYPE VARCHAR(500);
ALTER TABLE departments ALTER COLUMN location SET DATA TYPE VARCHAR(500);
ALTER TABLE employees ALTER COLUMN first_name SET DATA TYPE VARCHAR(255);
ALTER TABLE employees ALTER COLUMN last_name SET DATA TYPE VARCHAR(255);
ALTER TABLE projects ALTER COLUMN status SET DATA TYPE VARCHAR(100);
ALTER TABLE projects ALTER COLUMN client_name SET DATA TYPE VARCHAR(500);
ALTER TABLE project_tasks ALTER COLUMN description SET DATA TYPE VARCHAR(1000);
ALTER TABLE task_comments ALTER COLUMN comment_text SET DATA TYPE VARCHAR(2000);
ALTER TABLE project_assignments ALTER COLUMN role_description SET DATA TYPE VARCHAR(500);

ALTER TABLE employees RENAME COLUMN salary TO base_salary;
ALTER TABLE departments RENAME COLUMN budget TO annual_budget;
ALTER TABLE projects RENAME COLUMN project_name TO title;
ALTER TABLE project_milestones RENAME COLUMN milestone_name TO phase_name;
ALTER TABLE task_comments RENAME COLUMN comment_text TO body;
ALTER TABLE project_tasks RENAME COLUMN estimated_hours TO planned_hours;
ALTER TABLE employees RENAME TO staff_members;
ALTER TABLE projects RENAME TO initiatives;
ALTER TABLE project_tasks RENAME TO tasks;
ALTER TABLE task_comments RENAME TO notes;

UPDATE staff_members SET years_of_experience = 5 WHERE emp_id = 1;
UPDATE initiatives SET priority_level = 'High' WHERE project_id = 101;
UPDATE tasks SET completion_percentage = 10 WHERE task_id = 1001;
UPDATE notes SET is_internal = TRUE WHERE comment_id = 1;
UPDATE staff_members SET base_salary = 95000.00 WHERE emp_id = 1;
UPDATE initiatives SET budget_estimate = 100000.00 WHERE project_id = 101;
UPDATE tasks SET complexity_score = 3 WHERE task_id = 1001;
UPDATE notes SET author_name = 'Admin' WHERE comment_id = 1;
UPDATE staff_members SET hire_date = '2020-01-01' WHERE emp_id = 1;
UPDATE initiatives SET internal_notes = 'High priority initiative' WHERE project_id = 101;
UPDATE tasks SET is_flagged = FALSE WHERE task_id = 1001;
UPDATE notes SET attachment_path = '/tmp/doc.pdf' WHERE comment_id = 1;
UPDATE staff_members SET office_number = 'A101' WHERE emp_id = 1;
UPDATE initiatives SET client_name = 'Global Corp' WHERE project_id = 101;
UPDATE tasks SET actual_hours = 5 WHERE task_id = 1001;
UPDATE notes SET body = 'Updated comment text' WHERE comment_id = 1;
UPDATE staff_members SET emergency_contact = 'None' WHERE emp_id = 1;
UPDATE initiatives SET vendor_name = 'Vendor Inc' WHERE project_id = 101;
UPDATE tasks SET blocker_reason = 'None' WHERE task_id = 1001;
UPDATE notes SET author_name = 'System' WHERE comment_id = 1;