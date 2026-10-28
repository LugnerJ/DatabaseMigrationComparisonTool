DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS junior_dev;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(200),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    salary INTEGER,
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE,
    performance_score FLOAT,
    contact_number VARCHAR(20)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    deadline DATE,
    status VARCHAR(20),
    priority_level INTEGER,
    budget_allocated INTEGER,
    description TEXT
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    title VARCHAR(200),
    complexity_index INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    due_date TIMESTAMP,
    notes TEXT
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_flagged BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    hours_logged INTEGER,
    is_lead BOOLEAN DEFAULT FALSE
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;
GRANT SELECT ON departments TO junior_dev;
GRANT SELECT ON employees TO junior_dev;
GRANT SELECT, INSERT ON tasks TO junior_dev;
GRANT SELECT, INSERT ON task_comments TO junior_dev;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN severity VARCHAR(20);
INSERT INTO departments (dept_id, dept_name, budget, location) VALUES (1, 'Engineering', 500000.00, 'Building A');
INSERT INTO departments (dept_id, dept_name, budget, location) VALUES (2, 'Design', 200000.00, 'Building B');
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id) VALUES (101, 'John', 'Doe', 'john.doe@corp.com', 85000, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id) VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', 92000, 1);
INSERT INTO projects (project_id, project_name, status, priority_level) VALUES (5001, 'Cloud Migration', 'Active', 1);
INSERT INTO projects (project_id, project_name, status, priority_level) VALUES (5002, 'Mobile App', 'Planning', 2);
INSERT INTO tasks (task_id, project_id, assigned_to, title, complexity_index) VALUES (9001, 5001, 101, 'Database Schema Setup', 5);
INSERT INTO tasks (task_id, project_id, assigned_to, title, complexity_index) VALUES (9002, 5001, 102, 'API Authentication', 8);
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (1, 9001, 102, 'Looks good so far.');
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (2, 9002, 101, 'Pending review.');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description) VALUES (1, 5001, 101, 'Lead Backend Dev');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description) VALUES (2, 5001, 102, 'Senior DevOps');
UPDATE employees SET salary = salary * 1.05 WHERE dept_id = 1;
UPDATE projects SET status = 'Completed' WHERE deadline < CURRENT_DATE;
UPDATE tasks SET is_completed = TRUE WHERE task_id = 9001;
UPDATE task_comments SET is_flagged = FALSE WHERE comment_id = 1;
UPDATE project_assignments SET hours_logged = 40 WHERE assignment_id = 1;
UPDATE departments SET budget = budget + 10000 WHERE dept_id = 1;
UPDATE employees SET middle_name = 'Middle' WHERE emp_id = 101;
UPDATE projects SET category = 'Infrastructure' WHERE project_id = 5001;
UPDATE tasks SET severity = 'High' WHERE task_id = 9001;
UPDATE tasks SET severity = 'Medium' WHERE task_id = 9002;
UPDATE employees SET birth_date = '1990-01-01' WHERE emp_id = 101;
UPDATE employees SET birth_date = '1992-05-15' WHERE emp_id = 102;
INSERT INTO projects (project_id, project_name) VALUES (5003, 'Internal Tools');
INSERT INTO tasks (task_id, project_id, title) VALUES (9003, 5003, 'Bug Fixing');
INSERT INTO project_assignments (assignment_id, project_id, emp_id) VALUES (3, 5003, 102);
UPDATE tasks SET complexity_index = 3 WHERE task_id = 9003;
UPDATE project_assignments SET is_lead = TRUE WHERE assignment_id = 3;
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (3, 9003, 101, 'Start on Monday');
UPDATE tasks SET notes = 'Prioritize this task' WHERE task_id = 9003;
UPDATE projects SET description = 'Internal toolset migration' WHERE project_id = 5003;
UPDATE employees SET contact_number = '555-0101' WHERE emp_id = 101;
UPDATE employees SET contact_number = '555-0102' WHERE emp_id = 102;
UPDATE departments SET manager_id = 102 WHERE dept_id = 1;
UPDATE projects SET budget_allocated = 50000 WHERE project_id = 5001;
UPDATE projects SET budget_allocated = 25000 WHERE project_id = 5002;
UPDATE tasks SET estimated_hours = 20 WHERE task_id = 9001;
UPDATE tasks SET actual_hours = 18 WHERE task_id = 9001;
UPDATE tasks SET estimated_hours = 40 WHERE task_id = 9002;
UPDATE tasks SET actual_hours = 35 WHERE task_id = 9002;
UPDATE projects SET start_date = '2023-01-01' WHERE project_id = 5001;
UPDATE projects SET deadline = '2023-12-31' WHERE project_id = 5001;
UPDATE employees SET performance_score = 4.8 WHERE emp_id = 101;
UPDATE employees SET performance_score = 4.9 WHERE emp_id = 102;
UPDATE tasks SET due_date = '2023-11-01' WHERE task_id = 9001;
UPDATE tasks SET due_date = '2023-12-01' WHERE task_id = 9002;
UPDATE projects SET status = 'Active' WHERE project_id = 5003;
UPDATE projects SET category = 'Maintenance' WHERE project_id = 5003;
INSERT INTO tasks (task_id, project_id, title) VALUES (9004, 5002, 'Draft UI');
UPDATE tasks SET complexity_index = 2 WHERE task_id = 9004;
UPDATE tasks SET severity = 'Low' WHERE task_id = 9004;
UPDATE task_comments SET comment_text = 'Need designs' WHERE comment_id = 3;
UPDATE project_assignments SET role_description = 'Lead' WHERE assignment_id = 3;
UPDATE tasks SET is_completed = TRUE WHERE task_id = 9002;
UPDATE employees SET is_active = TRUE WHERE emp_id = 101;
UPDATE employees SET is_active = TRUE WHERE emp_id = 102;
UPDATE projects SET budget_allocated = 10000 WHERE project_id = 5003;
UPDATE employees SET hire_date = '2020-01-15' WHERE emp_id = 101;
UPDATE employees SET hire_date = '2021-03-20' WHERE emp_id = 102;
UPDATE departments SET location = 'Building C' WHERE dept_id = 2;
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id) VALUES (103, 'Bob', 'Brown', 'bob.brown@corp.com', 60000, 2);
UPDATE employees SET hire_date = '2022-07-01' WHERE emp_id = 103;
UPDATE employees SET performance_score = 4.0 WHERE emp_id = 103;
UPDATE employees SET contact_number = '555-0103' WHERE emp_id = 103;
UPDATE departments SET manager_id = 103 WHERE dept_id = 2;
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description) VALUES (4, 5002, 103, 'UX Designer');
UPDATE project_assignments SET hours_logged = 10 WHERE assignment_id = 4;
UPDATE tasks SET severity = 'Medium' WHERE task_id = 9004;
UPDATE tasks SET notes = 'Follow branding guide' WHERE task_id = 9004;
UPDATE employees SET salary = 62000 WHERE emp_id = 103;
UPDATE departments SET budget = 210000 WHERE dept_id = 2;
UPDATE tasks SET actual_hours = 5 WHERE task_id = 9004;
UPDATE tasks SET estimated_hours = 10 WHERE task_id = 9004;
UPDATE employees SET middle_name = 'A' WHERE emp_id = 103;
UPDATE employees SET birth_date = '1995-10-10' WHERE emp_id = 103;
UPDATE tasks SET due_date = '2024-01-15' WHERE task_id = 9004;
UPDATE tasks SET is_completed = FALSE WHERE task_id = 9004;
UPDATE projects SET deadline = '2024-06-01' WHERE project_id = 5002;
UPDATE projects SET start_date = '2024-01-01' WHERE project_id = 5002;
UPDATE projects SET category = 'Software' WHERE project_id = 5002;
UPDATE projects SET description = 'Design mobile interface' WHERE project_id = 5002;
UPDATE task_comments SET posted_at = '2023-01-01 10:00:00' WHERE comment_id = 1;
UPDATE task_comments SET posted_at = '2023-01-02 11:00:00' WHERE comment_id = 2;
UPDATE task_comments SET posted_at = '2023-01-03 12:00:00' WHERE comment_id = 3;
UPDATE departments SET created_at = '2020-01-01 09:00:00' WHERE dept_id = 1;
UPDATE departments SET created_at = '2020-06-01 09:00:00' WHERE dept_id = 2;
UPDATE employees SET salary = salary + 100 WHERE salary < 70000;
UPDATE projects SET priority_level = 3 WHERE priority_level IS NULL;
UPDATE tasks SET complexity_index = 1 WHERE complexity_index IS NULL;
UPDATE task_comments SET is_flagged = TRUE WHERE comment_text LIKE '%bad%';
UPDATE project_assignments SET is_lead = FALSE WHERE is_lead IS NULL;
UPDATE employees SET is_active = TRUE WHERE is_active IS NULL;
UPDATE projects SET status = 'On Hold' WHERE status = 'Delayed';
UPDATE departments SET dept_name = 'Research' WHERE dept_id = 2 AND dept_name = 'Design';
UPDATE tasks SET title = 'Review: ' || title WHERE severity = 'High';
UPDATE employees SET last_name = UPPER(last_name);
UPDATE employees SET first_name = UPPER(first_name) WHERE salary > 90000;
UPDATE projects SET project_name = LOWER(project_name) WHERE status = 'Planning';
UPDATE tasks SET notes = 'Urgent' WHERE complexity_index > 7;
UPDATE employees SET email = LOWER(email);
UPDATE projects SET description = 'N/A' WHERE description IS NULL;
UPDATE tasks SET title = TRIM(title);
UPDATE employees SET contact_number = 'N/A' WHERE contact_number IS NULL;
UPDATE departments SET location = 'Unknown' WHERE location IS NULL;
UPDATE tasks SET actual_hours = 0 WHERE actual_hours IS NULL;
UPDATE tasks SET estimated_hours = 0 WHERE estimated_hours IS NULL;
UPDATE project_assignments SET hours_logged = 0 WHERE hours_logged IS NULL;
UPDATE employees SET performance_score = 0 WHERE performance_score IS NULL;
UPDATE projects SET budget_allocated = 0 WHERE budget_allocated IS NULL;
UPDATE departments SET budget = 0 WHERE budget IS NULL;
UPDATE task_comments SET comment_text = 'Comment' WHERE comment_text IS NULL;
UPDATE projects SET status = 'Open' WHERE status IS NULL;
UPDATE employees SET middle_name = 'None' WHERE middle_name IS NULL;
UPDATE projects SET category = 'General' WHERE category IS NULL;
UPDATE tasks SET severity = 'Low' WHERE severity IS NULL;