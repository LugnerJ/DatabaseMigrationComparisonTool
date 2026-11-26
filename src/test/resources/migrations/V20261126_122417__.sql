DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_history;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS dev_user_01;
DROP USER IF EXISTS dev_user_02;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget_code VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary_grade INTEGER,
    status VARCHAR(50)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    manager_id INTEGER REFERENCES employees(emp_id),
    description TEXT
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    category VARCHAR(100)
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    commenter_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_history (
    history_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    changed_by INTEGER REFERENCES employees(emp_id),
    old_status VARCHAR(50),
    new_status VARCHAR(50),
    change_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(255),
    allocation_percentage INTEGER,
    start_date DATE,
    end_date DATE
);
CREATE USER dev_user_01 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER dev_user_02 WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO dev_user_01;
GRANT SELECT ON employees TO dev_user_01;
GRANT SELECT ON projects TO dev_user_01;
GRANT SELECT ON tasks TO dev_user_01;
GRANT SELECT, INSERT, UPDATE ON task_comments TO dev_user_01;
GRANT SELECT, INSERT, UPDATE ON task_history TO dev_user_01;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO dev_user_02;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO dev_user_02;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO dev_user_02;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(30);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE task_comments ADD COLUMN visibility_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE task_history ADD COLUMN comment_summary TEXT;
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
INSERT INTO departments (dept_id, dept_name, location) VALUES (1, 'Engineering', 'Building A');
INSERT INTO departments (dept_id, dept_name, location) VALUES (2, 'Marketing', 'Building B');
INSERT INTO departments (dept_id, dept_name, location) VALUES (3, 'HR', 'Building C');
INSERT INTO departments (dept_id, dept_name, location) VALUES (4, 'Sales', 'Building D');
INSERT INTO departments (dept_id, dept_name, location) VALUES (5, 'Operations', 'Building E');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id) VALUES (101, 'John', 'Doe', 'jdoe@example.com', 1);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id) VALUES (102, 'Jane', 'Smith', 'jsmith@example.com', 1);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id) VALUES (103, 'Bob', 'Brown', 'bbrown@example.com', 2);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id) VALUES (104, 'Alice', 'White', 'awhite@example.com', 2);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id) VALUES (105, 'Charlie', 'Black', 'cblack@example.com', 3);
INSERT INTO projects (project_id, project_name, manager_id) VALUES (1, 'Cloud Migration', 101);
INSERT INTO projects (project_id, project_name, manager_id) VALUES (2, 'Website Redesign', 103);
INSERT INTO projects (project_id, project_name, manager_id) VALUES (3, 'Database Upgrade', 101);
INSERT INTO tasks (task_id, project_id, title, priority) VALUES (1001, 1, 'Setup Server', 1);
INSERT INTO tasks (task_id, project_id, title, priority) VALUES (1002, 1, 'Configure Load Balancer', 2);
INSERT INTO tasks (task_id, project_id, title, priority) VALUES (1003, 2, 'Design Homepage', 1);
INSERT INTO tasks (task_id, project_id, title, priority) VALUES (1004, 2, 'Update CSS Framework', 3);
INSERT INTO tasks (task_id, project_id, title, priority) VALUES (1005, 3, 'Backup Database', 1);
INSERT INTO tasks (task_id, project_id, title, priority) VALUES (1006, 3, 'Test Migration Script', 2);
INSERT INTO task_comments (comment_id, task_id, commenter_id, comment_text) VALUES (501, 1001, 101, 'Initial server setup complete.');
INSERT INTO task_comments (comment_id, task_id, commenter_id, comment_text) VALUES (502, 1001, 102, 'Acknowledged.');
INSERT INTO task_comments (comment_id, task_id, commenter_id, comment_text) VALUES (503, 1003, 103, 'Needs more contrast.');
INSERT INTO task_comments (comment_id, task_id, commenter_id, comment_text) VALUES (504, 1005, 101, 'Backup stored on S3.');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description) VALUES (1, 1, 101, 'Lead Engineer');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description) VALUES (2, 1, 102, 'Support Engineer');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description) VALUES (3, 2, 103, 'Project Manager');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description) VALUES (4, 3, 101, 'Database Admin');
COMMIT;