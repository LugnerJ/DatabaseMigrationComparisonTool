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
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(100),
    joined_date DATE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    details TEXT,
    due_date DATE,
    assigned_to INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(emp_id),
    posted_at TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    hours_allocated INTEGER,
    start_date DATE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON project_tasks TO developer_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'HR', 'Building B', 100000.00, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (101, 'John', 'Doe', 'jdoe@example.com', 1, '2023-01-15', 85000.00, TRUE);
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jsmith@example.com', 1, '2023-02-20', 92000.00, TRUE);
INSERT INTO projects VALUES (500, 'Cloud Migration', 'Migrating legacy systems to cloud', '2024-01-01', '2024-12-31', 1, 'In Progress');
INSERT INTO project_tasks VALUES (1001, 500, 'Database Setup', 'Initialize PostgreSQL clusters', '2024-03-01', 101);
INSERT INTO project_tasks VALUES (1002, 500, 'Frontend Setup', 'Design React dashboard', '2024-03-15', 102);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);

INSERT INTO task_comments VALUES (1, 1001, 'Initial setup complete', 101, CURRENT_TIMESTAMP);
INSERT INTO task_comments VALUES (2, 1002, 'Working on UI components', 102, CURRENT_TIMESTAMP);

UPDATE projects SET progress_percentage = 25 WHERE project_id = 500;
UPDATE employees SET salary = salary * 1.05 WHERE dept_id = 1;

-- Creating dummy indices for performance optimization
CREATE INDEX idx_emp_dept ON employees(dept_id);
CREATE INDEX idx_task_proj ON project_tasks(project_id);
CREATE INDEX idx_comment_task ON task_comments(task_id);
CREATE INDEX idx_member_proj ON project_members(project_id);

-- Inserting additional dummy rows for structural complexity
INSERT INTO project_assignments VALUES (1, 500, 101, 40, '2024-01-01');
INSERT INTO project_assignments VALUES (2, 500, 102, 30, '2024-01-01');
INSERT INTO project_members (project_id, emp_id, role, joined_date) VALUES (500, 101, 'Lead', '2024-01-01');
INSERT INTO project_members (project_id, emp_id, role, joined_date) VALUES (500, 102, 'Developer', '2024-01-01');

-- Adding more dummy entries
INSERT INTO departments VALUES (3, 'Finance', 'Building C', 200000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (4, 'Marketing', 'Building D', 150000.00, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (103, 'Bob', 'Brown', 'bbrown@example.com', 2, '2023-05-10', 60000.00, TRUE);
INSERT INTO employees VALUES (104, 'Alice', 'White', 'awhite@example.com', 3, '2023-06-12', 75000.00, TRUE);
INSERT INTO projects VALUES (501, 'Market Research', 'Analyzing quarterly trends', '2024-02-01', '2024-06-01', 2, 'Planning');
INSERT INTO project_tasks VALUES (1003, 501, 'Data Collection', 'Gather survey results', '2024-04-01', 103);
INSERT INTO project_tasks VALUES (1004, 501, 'Report Generation', 'Compile final PDF', '2024-05-01', 104);
INSERT INTO task_comments VALUES (3, 1003, 'Surveys are 50% done', 103, CURRENT_TIMESTAMP);
INSERT INTO task_comments VALUES (4, 1004, 'Pending data from survey team', 104, CURRENT_TIMESTAMP);
INSERT INTO project_assignments VALUES (3, 501, 103, 20, '2024-02-01');
INSERT INTO project_assignments VALUES (4, 501, 104, 25, '2024-02-01');
INSERT INTO project_members (project_id, emp_id, role, joined_date) VALUES (501, 103, 'Analyst', '2024-02-01');
INSERT INTO project_members (project_id, emp_id, role, joined_date) VALUES (501, 104, 'Manager', '2024-02-01');

-- Final cleanup checks
UPDATE projects SET status = 'Active' WHERE status = 'In Progress';
UPDATE projects SET status = 'Initiated' WHERE status = 'Planning';
UPDATE employees SET is_active = TRUE WHERE emp_id > 100;
UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 102;
UPDATE employees SET phone_number = '555-0103' WHERE emp_id = 103;
UPDATE employees SET phone_number = '555-0104' WHERE emp_id = 104;
UPDATE project_tasks SET priority_level = 'High' WHERE task_id = 1001;
UPDATE project_tasks SET priority_level = 'Medium' WHERE task_id = 1002;
UPDATE project_tasks SET priority_level = 'Low' WHERE task_id = 1003;
UPDATE project_tasks SET priority_level = 'High' WHERE task_id = 1004;
UPDATE departments SET manager_id = 101 WHERE dept_id = 1;
UPDATE departments SET manager_id = 103 WHERE dept_id = 2;
UPDATE departments SET manager_id = 104 WHERE dept_id = 3;
UPDATE projects SET progress_percentage = 40 WHERE project_id = 500;
UPDATE projects SET progress_percentage = 10 WHERE project_id = 501;
UPDATE employees SET salary = salary + 1000 WHERE salary < 70000;
UPDATE departments SET budget = budget + 50000 WHERE name = 'Engineering';
UPDATE departments SET budget = budget - 10000 WHERE name = 'Finance';
UPDATE task_comments SET comment_text = 'Updated: ' || comment_text WHERE comment_id < 5;
UPDATE project_members SET role = 'Lead Architect' WHERE emp_id = 101;
UPDATE project_members SET role = 'Lead Developer' WHERE emp_id = 102;
UPDATE project_assignments SET hours_allocated = hours_allocated + 5 WHERE emp_id = 101;
UPDATE project_assignments SET hours_allocated = hours_allocated - 5 WHERE emp_id = 102;
UPDATE projects SET end_date = end_date + INTERVAL '1 month' WHERE status = 'Active';
UPDATE employees SET hire_date = hire_date WHERE emp_id = 101;
UPDATE project_tasks SET due_date = due_date + INTERVAL '2 weeks' WHERE priority_level = 'High';
UPDATE task_comments SET posted_at = CURRENT_TIMESTAMP WHERE comment_id = 1;
UPDATE task_comments SET posted_at = CURRENT_TIMESTAMP WHERE comment_id = 2;
UPDATE task_comments SET posted_at = CURRENT_TIMESTAMP WHERE comment_id = 3;
UPDATE task_comments SET posted_at = CURRENT_TIMESTAMP WHERE comment_id = 4;
UPDATE employees SET email = 'jdoe.new@example.com' WHERE emp_id = 101;
UPDATE employees SET email = 'jsmith.new@example.com' WHERE emp_id = 102;
UPDATE departments SET location = 'Building E' WHERE dept_id = 1;
UPDATE departments SET location = 'Building F' WHERE dept_id = 2;