DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INT REFERENCES departments(dept_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    status VARCHAR(50)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INT,
    manager_id INT REFERENCES employees(emp_id)
);

CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    emp_id INT REFERENCES employees(emp_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT
);

CREATE TABLE task_comments (
    comment_id INT PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    emp_id INT REFERENCES employees(emp_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_id INT REFERENCES project_tasks(task_id),
    emp_id INT REFERENCES employees(emp_id),
    assigned_date DATE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT ON project_members TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;

INSERT INTO departments (dept_id, name, budget, location) VALUES (1, 'Engineering', 500000.00, 'New York');
INSERT INTO departments (dept_id, name, budget, location) VALUES (2, 'Design', 200000.00, 'San Francisco');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, status) VALUES (101, 'John', 'Doe', 'jdoe@corp.com', 1, '2020-01-01', 95000.00, 'Active');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, status) VALUES (102, 'Jane', 'Smith', 'jsmith@corp.com', 2, '2021-05-15', 88000.00, 'Active');
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority, manager_id) VALUES (5001, 'Alpha', '2023-01-01', '2023-12-31', 'In Progress', 1, 101);
INSERT INTO project_tasks (task_id, project_id, title, description, due_date, is_completed, estimated_hours) VALUES (9001, 5001, 'API Setup', 'Develop initial API structure', '2023-06-01', FALSE, 40);
INSERT INTO task_comments (comment_id, task_id, emp_id, comment_text) VALUES (1, 9001, 102, 'Initial review completed');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN priority_level INT;
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN head_of_dept INT;
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE project_members ADD COLUMN hours_allocated INT;
ALTER TABLE project_members ADD COLUMN performance_rating INT;
ALTER TABLE project_tasks ADD COLUMN complexity_score INT;
ALTER TABLE project_tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN reaction_emoji VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN phase VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN hours_logged INT;

INSERT INTO departments (dept_id, name, budget, location, internal_code) VALUES (3, 'HR', 100000.00, 'Remote', 'HR-01');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, status, phone_number) VALUES (103, 'Alice', 'Brown', 'abrown@corp.com', 3, '2022-02-20', 75000.00, 'Active', '555-0101');
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority, manager_id, budget_estimate) VALUES (5002, 'Beta', '2023-06-01', '2024-01-01', 'Planned', 2, 103, 150000.00);
INSERT INTO project_tasks (task_id, project_id, title, description, due_date, is_completed, estimated_hours, priority_level) VALUES (9002, 5002, 'Wireframe', 'Create UI prototypes', '2023-07-01', FALSE, 20, 3);
INSERT INTO task_comments (comment_id, task_id, emp_id, comment_text, visibility_level) VALUES (2, 9002, 102, 'Wireframes are ready', 'Public');
INSERT INTO project_assignments (assignment_id, project_id, task_id, emp_id, assigned_date, phase) VALUES (1001, 5002, 9002, 102, '2023-06-05', 'Design');

UPDATE employees SET salary = salary * 1.05 WHERE status = 'Active';
UPDATE projects SET status = 'Completed' WHERE end_date < CURRENT_DATE;
UPDATE project_tasks SET is_completed = TRUE WHERE due_date < CURRENT_DATE;
UPDATE departments SET budget = budget + 10000 WHERE name = 'Engineering';
UPDATE employees SET phone_number = '000-000-0000' WHERE phone_number IS NULL;
UPDATE projects SET client_name = 'Unknown Client' WHERE client_name IS NULL;
UPDATE project_tasks SET complexity_score = 5 WHERE complexity_score IS NULL;
UPDATE task_comments SET reaction_emoji = '👍' WHERE reaction_emoji IS NULL;
UPDATE project_assignments SET hours_logged = 0 WHERE hours_logged IS NULL;

DELETE FROM task_comments WHERE comment_text = 'DeleteMe';
DELETE FROM project_members WHERE role = 'Intern';
DELETE FROM project_assignments WHERE phase = 'Archived';
DELETE FROM employees WHERE status = 'Terminated';
DELETE FROM departments WHERE dept_id = 999;
DELETE FROM projects WHERE project_name = 'Obsolete';
DELETE FROM project_tasks WHERE title = 'Cleanup';
DELETE FROM task_comments WHERE emp_id = 999;
DELETE FROM project_members WHERE emp_id = 999;
DELETE FROM project_assignments WHERE project_id = 999;