DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(50)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_code VARCHAR(50) UNIQUE NOT NULL,
    title VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    manager_id INTEGER REFERENCES employees(id)
);
CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255),
    description TEXT,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    author_id INTEGER REFERENCES employees(id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    employee_id INTEGER REFERENCES employees(id),
    hours_allocated INTEGER,
    comments TEXT
);
CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO manager_role;
GRANT ALL PRIVILEGES ON TABLE task_comments TO manager_role;
GRANT manager_role TO analyst_user;
INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 150000, 'Chicago');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 300000, 'San Francisco');
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15', 85000);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, '2021-03-22', 92000);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Bob', 'Johnson', 'bob.johnson@corp.com', 2, '2019-11-05', 75000);
INSERT INTO projects (project_code, title, start_date, priority, manager_id) VALUES ('P001', 'Cloud Migration', '2023-05-01', 1, 1);
INSERT INTO projects (project_code, title, start_date, priority, manager_id) VALUES ('P002', 'HR Portal Update', '2023-06-01', 2, 3);
INSERT INTO projects (project_code, title, start_date, priority, manager_id) VALUES ('P003', 'Q4 Marketing Campaign', '2023-07-01', 3, 2);
INSERT INTO project_tasks (project_id, task_name, description, deadline) VALUES (1, 'Server Setup', 'Configure dev environment', '2023-05-20 17:00:00');
INSERT INTO project_tasks (project_id, task_name, description, deadline) VALUES (1, 'Database Migration', 'Migrate production data', '2023-06-15 17:00:00');
INSERT INTO project_tasks (project_id, task_name, description, deadline) VALUES (2, 'Design UI', 'Create wireframes', '2023-06-20 17:00:00');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Backend Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 3, 'HR Consultant');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Everything seems to be on track.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 2, 'Need more resources for migration.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (3, 3, 'First draft ready for review.');
INSERT INTO project_assignments (task_id, employee_id, hours_allocated) VALUES (1, 1, 40);
INSERT INTO project_assignments (task_id, employee_id, hours_allocated) VALUES (2, 2, 80);
INSERT INTO project_assignments (task_id, employee_id, hours_allocated) VALUES (3, 3, 20);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate INTEGER;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN tags TEXT;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(100);
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
UPDATE projects SET status = 'In Progress' WHERE id = 1;
UPDATE projects SET status = 'Planning' WHERE id = 2;
UPDATE projects SET status = 'Not Started' WHERE id = 3;
UPDATE employees SET phone_number = '555-0101' WHERE id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE id = 3;
UPDATE departments SET contact_email = 'eng@corp.com' WHERE id = 1;
UPDATE departments SET contact_email = 'hr@corp.com' WHERE id = 2;
UPDATE departments SET contact_email = 'marketing@corp.com' WHERE id = 3;
UPDATE project_tasks SET priority_level = 1 WHERE id = 1;
UPDATE project_tasks SET priority_level = 2 WHERE id = 2;
UPDATE project_tasks SET priority_level = 3 WHERE id = 3;
UPDATE projects SET tags = 'Infrastructure,Cloud' WHERE id = 1;
UPDATE projects SET tags = 'Internal,Software' WHERE id = 2;
UPDATE projects SET tags = 'Public,Campaign' WHERE id = 3;
UPDATE employees SET office_building = 'Building A' WHERE id = 1;
UPDATE employees SET office_building = 'Building A' WHERE id = 2;
UPDATE employees SET office_building = 'Building B' WHERE id = 3;
UPDATE employees SET skill_set = 'Java,SQL,Postgres' WHERE id = 1;
UPDATE employees SET skill_set = 'Python,React' WHERE id = 2;
UPDATE employees SET skill_set = 'Excel,Communication' WHERE id = 3;
UPDATE departments SET region = 'North' WHERE id = 1;
UPDATE departments SET region = 'North' WHERE id = 2;
UPDATE departments SET region = 'South' WHERE id = 3;
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary, phone_number, office_building) VALUES ('Alice', 'Williams', 'alice.w@corp.com', 3, '2022-01-10', 65000, '555-0999', 'Building C');
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary, phone_number, office_building) VALUES ('Charlie', 'Brown', 'charlie.b@corp.com', 1, '2023-02-15', 70000, '555-0888', 'Building A');
INSERT INTO projects (project_code, title, start_date, priority, manager_id, status, budget_estimate) VALUES ('P004', 'AI Research', '2023-08-01', 1, 1, 'Initiated', 200000);
INSERT INTO project_tasks (project_id, task_name, description, deadline, priority_level) VALUES (4, 'Algorithm Design', 'Researching new models', '2023-09-01 17:00:00', 1);
INSERT INTO task_comments (task_id, author_id, content, is_flagged) VALUES (4, 4, 'Starting phase 1.', FALSE);
INSERT INTO project_assignments (task_id, employee_id, hours_allocated) VALUES (4, 4, 120);
UPDATE projects SET budget_estimate = 50000 WHERE id = 1;
UPDATE projects SET budget_estimate = 25000 WHERE id = 2;
UPDATE projects SET budget_estimate = 10000 WHERE id = 3;
UPDATE projects SET budget_estimate = 200000 WHERE id = 4;
INSERT INTO departments (name, budget, location, contact_email, region) VALUES ('Legal', 200000, 'New York', 'legal@corp.com', 'North');
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary, phone_number, office_building, skill_set) VALUES ('David', 'Miller', 'david.m@corp.com', 4, '2023-04-01', 110000, '555-0777', 'Building A', 'Contract Law');
INSERT INTO projects (project_code, title, start_date, priority, manager_id, status, budget_estimate, tags) VALUES ('P005', 'Compliance Audit', '2023-09-01', 1, 5, 'Planning', 15000, 'Audit,Legal');
INSERT INTO project_tasks (project_id, task_name, description, deadline, priority_level) VALUES (5, 'Document Review', 'Review all internal policies', '2023-10-01 17:00:00', 1);
INSERT INTO project_assignments (task_id, employee_id, hours_allocated) VALUES (5, 5, 200);
UPDATE employees SET skill_set = 'Java,SQL,Postgres,Management' WHERE id = 1;
UPDATE employees SET skill_set = 'Python,React,UI Design' WHERE id = 2;
UPDATE employees SET skill_set = 'Excel,Communication,Planning' WHERE id = 3;
UPDATE employees SET skill_set = 'Data Analysis,Statistics' WHERE id = 4;
UPDATE employees SET skill_set = 'Contract Law,Mediation' WHERE id = 5;
UPDATE departments SET budget = 600000 WHERE id = 1;
UPDATE departments SET budget = 160000 WHERE id = 2;
UPDATE departments SET budget = 350000 WHERE id = 3;
UPDATE departments SET budget = 250000 WHERE id = 4;
UPDATE projects SET status = 'Active' WHERE id = 1;
UPDATE projects SET status = 'Active' WHERE id = 2;
UPDATE projects SET status = 'Active' WHERE id = 3;
UPDATE projects SET status = 'Active' WHERE id = 4;
UPDATE projects SET status = 'Active' WHERE id = 5;
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary, phone_number, office_building, skill_set) VALUES ('Eve', 'Davis', 'eve.d@corp.com', 3, '2023-05-10', 55000, '555-0666', 'Building B', 'Social Media');
INSERT INTO project_members (project_id, employee_id, role) VALUES (3, 6, 'Marketing Associate');
INSERT INTO project_assignments (task_id, employee_id, hours_allocated) VALUES (3, 6, 60);
UPDATE project_tasks SET is_completed = TRUE WHERE id = 1;
UPDATE task_comments SET content = 'Task completed successfully.' WHERE id = 1;
UPDATE projects SET tags = 'Infrastructure,Cloud,Production' WHERE id = 1;
UPDATE projects SET tags = 'Internal,Software,Portal' WHERE id = 2;
UPDATE projects SET tags = 'Public,Campaign,Social' WHERE id = 3;
UPDATE projects SET tags = 'Research,AI' WHERE id = 4;
UPDATE projects SET tags = 'Audit,Legal,Compliance' WHERE id = 5;
UPDATE employees SET status = 'Full-time' WHERE id = 1;
UPDATE employees SET status = 'Full-time' WHERE id = 2;
UPDATE employees SET status = 'Full-time' WHERE id = 3;
UPDATE employees SET status = 'Full-time' WHERE id = 4;
UPDATE employees SET status = 'Full-time' WHERE id = 5;
UPDATE employees SET status = 'Part-time' WHERE id = 6;
UPDATE employees SET status = 'Full-time' WHERE id = 7;
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary, status) VALUES ('Frank', 'Wilson', 'frank.w@corp.com', 2, '2023-06-01', 45000, 'Intern');
UPDATE employees SET phone_number = '555-0555', office_building = 'Building B', skill_set = 'Data Entry' WHERE id = 7;
SELECT count(*) FROM employees;
SELECT sum(salary) FROM employees;
SELECT avg(budget) FROM departments;
SELECT * FROM projects WHERE priority < 3;
SELECT * FROM project_tasks WHERE deadline > CURRENT_TIMESTAMP;