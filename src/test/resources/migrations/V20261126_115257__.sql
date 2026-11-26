DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_attachments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS staff_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    status VARCHAR(20)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    task_description TEXT,
    due_date TIMESTAMP,
    priority_level INTEGER
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_attachments (
    attachment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    file_path VARCHAR(500),
    uploaded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    operation_type VARCHAR(10),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    user_performed VARCHAR(100)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100)
);

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER staff_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_attachments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_logs TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO staff_user;
GRANT SELECT ON employees TO staff_user;
GRANT SELECT ON projects TO staff_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO staff_user;
GRANT SELECT, INSERT ON task_comments TO staff_user;
GRANT SELECT, INSERT ON task_attachments TO staff_user;

INSERT INTO departments VALUES (1, 'Engineering', 500000, 'Building A');
INSERT INTO departments VALUES (2, 'Marketing', 250000, 'Building B');
INSERT INTO departments VALUES (3, 'HR', 100000, 'Building C');
INSERT INTO departments VALUES (4, 'Sales', 300000, 'Building D');
INSERT INTO departments VALUES (5, 'Legal', 150000, 'Building E');

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 85000, TRUE);
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 78000, TRUE);
INSERT INTO employees VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, '2019-06-10', 65000, TRUE);
INSERT INTO employees VALUES (104, 'Diana', 'Prince', 'diana@company.com', 4, '2022-09-01', 90000, TRUE);
INSERT INTO employees VALUES (105, 'Eve', 'White', 'eve@company.com', 3, '2023-01-05', 60000, TRUE);

INSERT INTO projects VALUES (1, 'Cloud Migration', '2024-01-01', '2024-12-31', 1, 'Active');
INSERT INTO projects VALUES (2, 'Market Analysis', '2024-02-01', '2024-06-01', 2, 'Active');
INSERT INTO projects VALUES (3, 'Recruitment Drive', '2024-03-01', '2024-09-01', 3, 'Planned');

INSERT INTO tasks VALUES (1001, 1, 101, 'Infrastructure audit', '2024-04-01 17:00:00', 1);
INSERT INTO tasks VALUES (1002, 1, 102, 'API Documentation', '2024-05-01 17:00:00', 2);
INSERT INTO tasks VALUES (1003, 2, 103, 'Customer feedback report', '2024-06-01 17:00:00', 2);

INSERT INTO task_comments VALUES (1, 1001, 101, 'Checking status of nodes');
INSERT INTO task_comments VALUES (2, 1001, 102, 'Nodes are looking good');
INSERT INTO task_comments VALUES (3, 1003, 103, 'Report is 50% complete');

INSERT INTO audit_logs (table_name, operation_type, user_performed) VALUES ('departments', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, operation_type, user_performed) VALUES ('employees', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, operation_type, user_performed) VALUES ('projects', 'INSERT', 'admin');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_limit NUMERIC(15,2);
ALTER TABLE tasks ADD COLUMN severity_score INTEGER;

INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 101, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 102, 'Developer');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 103, 'Market Analyst');

-- Finalizing structural verification
SELECT count(*) FROM departments;
SELECT count(*) FROM employees;
SELECT count(*) FROM projects;
SELECT count(*) FROM tasks;
SELECT count(*) FROM project_assignments;
SELECT count(*) FROM audit_logs;