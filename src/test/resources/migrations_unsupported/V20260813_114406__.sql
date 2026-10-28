DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INT REFERENCES departments(id),
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INT,
    status VARCHAR(50)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INT REFERENCES employees(id),
    priority INT
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    title VARCHAR(500),
    assigned_to INT REFERENCES employees(id),
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(id),
    comment_text TEXT,
    commented_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    project_id INT REFERENCES projects(id),
    employee_id INT REFERENCES employees(id),
    role_description TEXT,
    PRIMARY KEY (project_id, employee_id)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT ON task_comments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'San Francisco');
INSERT INTO departments (name, budget, location) VALUES ('HR', 100000.00, 'Chicago');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 300000.00, 'Austin');
INSERT INTO departments (name, budget, location) VALUES ('R&D', 750000.00, 'Seattle');

INSERT INTO employees (department_id, full_name, email, hire_date, salary, status) VALUES (1, 'Alice Smith', 'alice@company.com', '2020-01-15', 95000, 'Active');
INSERT INTO employees (department_id, full_name, email, hire_date, salary, status) VALUES (1, 'Bob Jones', 'bob@company.com', '2021-03-22', 85000, 'Active');
INSERT INTO employees (department_id, full_name, email, hire_date, salary, status) VALUES (2, 'Charlie Brown', 'charlie@company.com', '2019-11-05', 70000, 'Active');
INSERT INTO employees (department_id, full_name, email, hire_date, salary, status) VALUES (3, 'Diana Prince', 'diana@company.com', '2022-07-10', 65000, 'Active');
INSERT INTO employees (department_id, full_name, email, hire_date, salary, status) VALUES (5, 'Edward Norton', 'ed@company.com', '2018-09-20', 120000, 'Active');

INSERT INTO projects (title, description, start_date, end_date, manager_id, priority) VALUES ('Cloud Migration', 'Moving internal servers to cloud', '2023-01-01', '2023-12-31', 1, 1);
INSERT INTO projects (title, description, start_date, end_date, manager_id, priority) VALUES ('Brand Refresh', 'New logo and identity', '2023-02-01', '2023-06-30', 3, 2);
INSERT INTO projects (title, description, start_date, end_date, manager_id, priority) VALUES ('AI Research', 'Analyzing market trends', '2023-03-15', '2024-03-15', 5, 1);

INSERT INTO tasks (project_id, title, assigned_to, deadline, is_completed) VALUES (1, 'Set up VPC', 1, '2023-02-01 17:00:00', TRUE);
INSERT INTO tasks (project_id, title, assigned_to, deadline, is_completed) VALUES (1, 'Configure Database', 2, '2023-03-01 17:00:00', FALSE);
INSERT INTO tasks (project_id, title, assigned_to, deadline, is_completed) VALUES (2, 'Design new assets', 3, '2023-04-01 17:00:00', FALSE);
INSERT INTO tasks (project_id, title, assigned_to, deadline, is_completed) VALUES (3, 'Data Cleaning', 5, '2023-05-01 17:00:00', FALSE);

INSERT INTO task_comments (task_id, comment_text) VALUES (1, 'Initial setup completed successfully.');
INSERT INTO task_comments (task_id, comment_text) VALUES (2, 'Waiting for security approval.');
INSERT INTO task_comments (task_id, comment_text) VALUES (3, 'Revision requested by branding team.');

INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Backend Developer');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 3, 'Designer');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (3, 5, 'Researcher');

ALTER TABLE employees ALTER COLUMN status SET DATA TYPE VARCHAR(100);
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE departments ALTER COLUMN location SET DATA TYPE VARCHAR(250);
ALTER TABLE employees ALTER COLUMN salary TYPE BIGINT;
ALTER TABLE task_comments ALTER COLUMN comment_text SET DATA TYPE VARCHAR(1000);
ALTER TABLE projects ALTER COLUMN title TYPE VARCHAR(600);
ALTER TABLE project_assignments ALTER COLUMN role_description SET DATA TYPE VARCHAR(500);
ALTER TABLE tasks ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE employees ALTER COLUMN full_name SET DATA TYPE VARCHAR(300);
ALTER TABLE departments ALTER COLUMN name SET DATA TYPE VARCHAR(300);
ALTER TABLE projects ALTER COLUMN description TYPE VARCHAR(2000);
ALTER TABLE tasks ALTER COLUMN deadline TYPE TIMESTAMP;
ALTER TABLE task_comments ALTER COLUMN commented_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ALTER COLUMN role_description SET DEFAULT 'Contributor';
ALTER TABLE employees ALTER COLUMN email TYPE VARCHAR(300);
ALTER TABLE departments ALTER COLUMN budget SET DATA TYPE NUMERIC(20, 2);
ALTER TABLE projects ALTER COLUMN start_date TYPE DATE;
ALTER TABLE tasks ALTER COLUMN project_id SET NOT NULL;
ALTER TABLE task_comments ALTER COLUMN task_id SET NOT NULL;