DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_code INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    salary INTEGER,
    hire_date DATE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    manager_id INTEGER REFERENCES employees(employee_id),
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER,
    budget_limit INTEGER
);
CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(255),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    status VARCHAR(50),
    estimated_hours INTEGER
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER,
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;
GRANT SELECT ON departments TO data_analyst_user;
GRANT SELECT ON employees TO data_analyst_user;
GRANT SELECT ON projects TO data_analyst_user;
GRANT SELECT ON project_tasks TO data_analyst_user;
INSERT INTO departments (name, office_location, budget_code) VALUES ('Engineering', 'Building A', 1001);
INSERT INTO departments (name, office_location, budget_code) VALUES ('Sales', 'Building B', 1002);
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (1, 'Alice', 'Smith', 'alice.smith@corp.com', 85000, '2020-01-15');
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (1, 'Bob', 'Jones', 'bob.jones@corp.com', 92000, '2019-05-20');
INSERT INTO projects (manager_id, title, start_date, status, priority_level, budget_limit) VALUES (1, 'System Migration', '2023-01-01', 'In Progress', 1, 50000);
INSERT INTO projects (manager_id, title, start_date, status, priority_level, budget_limit) VALUES (2, 'Sales CRM Integration', '2023-02-01', 'Planned', 2, 75000);
INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (1, 'Database Schema Design', '2023-03-01');
INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (1, 'Data Migration Test', '2023-04-01');
INSERT INTO project_tasks (project_id, task_description, assigned_to, status, estimated_hours) VALUES (1, 'Write migration scripts', 1, 'In Progress', 40);
INSERT INTO project_tasks (project_id, task_description, assigned_to, status, estimated_hours) VALUES (1, 'Verify data integrity', 2, 'Pending', 20);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Starting the migration script phase today.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Ensure all constraints are documented.');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Project Lead');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Database Administrator');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(50);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN capacity INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN deadline_date DATE;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN importance_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(50);
UPDATE departments SET capacity = 50 WHERE department_id = 1;
UPDATE departments SET capacity = 30 WHERE department_id = 2;
UPDATE projects SET category = 'Infrastructure' WHERE project_id = 1;
UPDATE projects SET category = 'Marketing' WHERE project_id = 2;
UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE employee_id = 2;
UPDATE project_tasks SET priority = 'High' WHERE task_id = 1;
UPDATE project_tasks SET priority = 'Medium' WHERE task_id = 2;
UPDATE task_comments SET importance_score = 5 WHERE comment_id = 1;
UPDATE task_comments SET importance_score = 3 WHERE comment_id = 2;
UPDATE project_assignments SET is_primary = TRUE WHERE assignment_id = 1;
UPDATE project_assignments SET is_primary = FALSE WHERE assignment_id = 2;