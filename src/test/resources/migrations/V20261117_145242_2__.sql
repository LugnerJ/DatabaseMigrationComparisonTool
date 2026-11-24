DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS report_generator;
DROP USER IF EXISTS data_analyst;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_name VARCHAR(255),
    cost_center_code VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    office_number INTEGER
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    address VARCHAR(255),
    date_of_birth DATE,
    status VARCHAR(50)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget_allocated INTEGER,
    status VARCHAR(50),
    lead_id INTEGER REFERENCES employees(emp_id),
    priority_level INTEGER,
    description TEXT,
    client_name VARCHAR(255),
    external_ref VARCHAR(100)
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP,
    completion_percentage INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    task_notes TEXT,
    phase_name VARCHAR(50)
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(255),
    assignment_date DATE
);
CREATE USER report_generator WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO report_generator;
GRANT SELECT ON employees TO report_generator;
GRANT SELECT ON projects TO report_generator;
GRANT SELECT ON tasks TO report_generator;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO data_analyst;
GRANT SELECT, INSERT ON task_comments TO data_analyst;
ALTER TABLE departments ADD COLUMN internal_notes TEXT;
ALTER TABLE departments ADD COLUMN revision_number INTEGER DEFAULT 1;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE projects ADD COLUMN region_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN blocker_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
INSERT INTO departments (dept_id, dept_name, location) VALUES (1, 'Engineering', 'Building A');
INSERT INTO departments (dept_id, dept_name, location) VALUES (2, 'Marketing', 'Building B');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id) VALUES (101, 'John', 'Doe', 'john.doe@corp.com', 1);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id) VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', 2);
INSERT INTO projects (project_id, project_name, lead_id) VALUES (500, 'Cloud Migration', 101);
INSERT INTO tasks (task_id, project_id, task_name, assigned_to) VALUES (1001, 500, 'Data Backup', 101);
INSERT INTO tasks (task_id, project_id, task_name, assigned_to) VALUES (1002, 500, 'Network Setup', 101);
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (1, 1001, 101, 'Started backup process');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description) VALUES (1, 500, 101, 'Technical Lead');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description) VALUES (2, 500, 102, 'Marketing Liaison');
UPDATE employees SET salary = 95000 WHERE emp_id = 101;
UPDATE projects SET status = 'In Progress' WHERE project_id = 500;
UPDATE tasks SET completion_percentage = 50 WHERE task_id = 1001;
UPDATE departments SET budget = 500000.00 WHERE dept_id = 1;
UPDATE departments SET budget = 250000.00 WHERE dept_id = 2;
UPDATE employees SET status = 'Active' WHERE emp_id = 101;
UPDATE employees SET status = 'Active' WHERE emp_id = 102;
UPDATE tasks SET actual_hours = 10 WHERE task_id = 1001;
UPDATE projects SET description = 'Moving legacy infrastructure to cloud' WHERE project_id = 500;
UPDATE departments SET manager_name = 'Alice Johnson' WHERE dept_id = 1;
UPDATE departments SET manager_name = 'Bob Miller' WHERE dept_id = 2;
INSERT INTO departments (dept_id, dept_name, location) VALUES (3, 'HR', 'Building C');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id) VALUES (103, 'Charlie', 'Brown', 'charlie.b@corp.com', 3);
UPDATE employees SET job_title = 'Senior Developer' WHERE emp_id = 101;
UPDATE employees SET job_title = 'Campaign Manager' WHERE emp_id = 102;
UPDATE employees SET job_title = 'HR Specialist' WHERE emp_id = 103;
UPDATE departments SET cost_center_code = 'ENG-01' WHERE dept_id = 1;
UPDATE departments SET cost_center_code = 'MKT-01' WHERE dept_id = 2;
UPDATE departments SET cost_center_code = 'HR-01' WHERE dept_id = 3;
INSERT INTO tasks (task_id, project_id, task_name, assigned_to) VALUES (1003, 500, 'Compliance Review', 103);
UPDATE tasks SET phase_name = 'Initiation' WHERE task_id = 1001;
UPDATE tasks SET phase_name = 'Execution' WHERE task_id = 1002;
UPDATE tasks SET phase_name = 'Planning' WHERE task_id = 1003;
UPDATE project_assignments SET allocation_percentage = 100 WHERE assignment_id = 1;
UPDATE project_assignments SET allocation_percentage = 50 WHERE assignment_id = 2;