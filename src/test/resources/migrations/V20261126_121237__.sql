DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    deadline DATE,
    priority_level INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    status VARCHAR(50),
    due_date DATE
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT,
    post_date TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_name VARCHAR(100),
    hours_allocated INTEGER
);

GRANT SELECT, INSERT, UPDATE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON employees TO app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO app_user;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 250000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (3, 'Sales', 'Building C', 300000.00, CURRENT_TIMESTAMP);

INSERT INTO employees VALUES (101, 'John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15', 85000, TRUE);
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', 1, '2021-03-22', 92000, TRUE);
INSERT INTO employees VALUES (103, 'Alice', 'Brown', 'alice.brown@corp.com', 2, '2019-11-01', 75000, TRUE);

INSERT INTO projects VALUES (501, 'Cloud Migration', '2023-01-01', '2023-12-31', 1);
INSERT INTO projects VALUES (502, 'Brand Refresh', '2023-06-01', '2023-09-01', 2);

INSERT INTO project_tasks VALUES (1001, 501, 'Setup VPC', 101, 'Completed', '2023-02-01');
INSERT INTO project_tasks VALUES (1002, 501, 'Database cluster', 102, 'In Progress', '2023-05-01');
INSERT INTO project_tasks VALUES (1003, 502, 'Design new logo', 103, 'Pending', '2023-07-01');

INSERT INTO task_comments VALUES (5001, 1001, 101, 'VPC configured successfully', CURRENT_TIMESTAMP);
INSERT INTO task_comments VALUES (5002, 1002, 102, 'Working on secondary node', CURRENT_TIMESTAMP);

INSERT INTO project_assignments VALUES (9001, 101, 501, 'Lead Architect', 160);
INSERT INTO project_assignments VALUES (9002, 102, 501, 'Database Admin', 120);
INSERT INTO project_assignments VALUES (9003, 103, 502, 'Designer', 80);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN personal_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN project_tags TEXT;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN building_code CHAR(5);

INSERT INTO departments (dept_id, dept_name, office_location, budget, created_at, parent_dept_id, active_status, building_code) 
VALUES (4, 'HR', 'Building D', 100000.00, CURRENT_TIMESTAMP, NULL, TRUE, 'B-04');

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, active, middle_name, personal_phone, emergency_contact)
VALUES (104, 'Bob', 'Wilson', 'bob.w@corp.com', 4, '2022-05-10', 60000, TRUE, 'James', '555-0199', 'Sarah Wilson');

UPDATE projects SET manager_id = 101, project_tags = 'infrastructure,urgent', internal_code = 'CLD-2023' WHERE project_id = 501;
UPDATE projects SET manager_id = 103, project_tags = 'creative,marketing', internal_code = 'MKT-2023' WHERE project_id = 502;

ALTER TABLE employees RENAME COLUMN middle_name TO legal_middle_name;
ALTER TABLE projects RENAME COLUMN project_tags TO tags;

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    action_type VARCHAR(10),
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO audit_log (table_name, action_type) VALUES ('employees', 'INSERT');
INSERT INTO audit_log (table_name, action_type) VALUES ('projects', 'UPDATE');
INSERT INTO audit_log (table_name, action_type) VALUES ('departments', 'INSERT');