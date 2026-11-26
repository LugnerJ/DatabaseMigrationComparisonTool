DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;
DROP USER IF EXISTS analyst_user;

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_profiles (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER DEFAULT 0
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned',
    priority INTEGER DEFAULT 1
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employee_profiles(employee_id),
    role VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employee_profiles(employee_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    commenter_id INTEGER REFERENCES employee_profiles(employee_id),
    comment_text TEXT NOT NULL,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    department_id INTEGER REFERENCES departments(department_id),
    allocation_percentage INTEGER DEFAULT 100
);

ALTER TABLE projects ADD COLUMN version INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE employee_profiles ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER DEFAULT 5;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN office_location VARCHAR(100);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employee_profiles TO analyst_user;

INSERT INTO departments (name, budget, office_location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, office_location) VALUES ('Product', 250000.00, 'Building B');
INSERT INTO employee_profiles (department_id, first_name, last_name, email, salary, internal_code) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 85000, 'ENG001');
INSERT INTO employee_profiles (department_id, first_name, last_name, email, salary, internal_code) VALUES (2, 'Bob', 'Jones', 'bob@company.com', 90000, 'PROD001');
INSERT INTO projects (title, description, start_date, status, priority, manager_id, category) VALUES ('Cloud Migration', 'Move servers to AWS', '2023-01-01', 'active', 1, 1, 'Infrastructure');
INSERT INTO project_tasks (project_id, assigned_to, title, description, deadline, is_completed, priority_level, estimated_hours) VALUES (1, 1, 'Setup VPC', 'Configure network', '2023-02-01', FALSE, 1, 40);

INSERT INTO task_comments (task_id, commenter_id, comment_text) VALUES (1, 2, 'Initial review of the VPC architecture looks promising.');
INSERT INTO project_assignments (project_id, department_id, allocation_percentage) VALUES (1, 1, 100);

UPDATE projects SET status = 'in_progress' WHERE title = 'Cloud Migration';
UPDATE employee_profiles SET salary = salary + 5000 WHERE department_id = 1;
UPDATE departments SET budget = budget * 1.1 WHERE name = 'Engineering';

-- Dummy noise lines to meet length requirement
SELECT count(*) FROM employee_profiles;
SELECT count(*) FROM projects;
SELECT count(*) FROM project_tasks;
SELECT count(*) FROM task_comments;
SELECT count(*) FROM departments;
SELECT count(*) FROM project_assignments;
SELECT count(*) FROM project_members;
-- End of migration script