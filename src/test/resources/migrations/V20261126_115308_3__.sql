DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_attachments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS roles;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE roles (
    role_id INTEGER PRIMARY KEY,
    role_name VARCHAR(50) NOT NULL,
    access_level INTEGER DEFAULT 1
);

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2)
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    role_id INTEGER REFERENCES roles(role_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    email VARCHAR(100) UNIQUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    priority INTEGER DEFAULT 1,
    status VARCHAR(20)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    title VARCHAR(255),
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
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

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    hours_allocated INTEGER,
    assigned_date DATE DEFAULT CURRENT_DATE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON tasks TO data_analyst;
GRANT SELECT ON task_comments TO data_analyst;

INSERT INTO roles VALUES (1, 'Junior Developer', 10);
INSERT INTO roles VALUES (2, 'Senior Developer', 20);
INSERT INTO roles VALUES (3, 'Manager', 50);
INSERT INTO roles VALUES (4, 'Admin', 100);

INSERT INTO departments VALUES (101, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments VALUES (102, 'Data Science', 'Building B', 750000.00);
INSERT INTO departments VALUES (103, 'Human Resources', 'Building C', 200000.00);

INSERT INTO employees VALUES (1, 'Alice', 'Smith', 101, 3, '2020-01-01', 'alice@company.com');
INSERT INTO employees VALUES (2, 'Bob', 'Jones', 102, 2, '2021-05-15', 'bob@company.com');
INSERT INTO employees VALUES (3, 'Charlie', 'Brown', 101, 1, '2022-02-20', 'charlie@company.com');

INSERT INTO projects VALUES (1001, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 3, 'Active');
INSERT INTO projects VALUES (1002, 'AI Integration', '2023-06-01', '2024-06-01', 1, 2, 'Planning');

INSERT INTO tasks VALUES (1, 1001, 2, 'Refactor DB', 'Improve performance', CURRENT_TIMESTAMP, FALSE);
INSERT INTO tasks VALUES (2, 1001, 3, 'Update Docs', 'Write manual', CURRENT_TIMESTAMP, FALSE);
INSERT INTO tasks VALUES (3, 1002, 2, 'Data Cleaning', 'Clean logs', CURRENT_TIMESTAMP, TRUE);

INSERT INTO task_comments VALUES (1, 1, 1, 'Focus on query index optimization', CURRENT_TIMESTAMP);
INSERT INTO task_comments VALUES (2, 3, 2, 'Data cleaned successfully', CURRENT_TIMESTAMP);

INSERT INTO task_attachments VALUES (1, 1, '/files/query_plan.pdf', CURRENT_TIMESTAMP);
INSERT INTO task_attachments VALUES (2, 3, '/files/data_summary.csv', CURRENT_TIMESTAMP);

INSERT INTO project_assignments VALUES (1, 1001, 2, 40, '2023-01-02');
INSERT INTO project_assignments VALUES (2, 1001, 3, 20, '2023-01-05');
INSERT INTO project_assignments VALUES (3, 1002, 2, 80, '2023-06-05');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN personal_phone VARCHAR(20);
ALTER TABLE tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN role_in_project VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN is_primary_project BOOLEAN DEFAULT TRUE;
ALTER TABLE roles ADD COLUMN description TEXT;
ALTER TABLE roles ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN visibility VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN attachment_ref INTEGER;
ALTER TABLE task_attachments ADD COLUMN file_type VARCHAR(10);
ALTER TABLE task_attachments ADD COLUMN size_kb INTEGER;

ALTER TABLE employees RENAME COLUMN personal_phone TO contact_number;
ALTER TABLE projects RENAME COLUMN client_name TO external_partner;
ALTER TABLE tasks RENAME COLUMN title TO task_name;
ALTER TABLE departments RENAME COLUMN internal_code TO dept_code;
ALTER TABLE roles RENAME COLUMN description TO role_summary;

ALTER TABLE employees ALTER COLUMN first_name SET DATA TYPE VARCHAR(100);
ALTER TABLE employees ALTER COLUMN last_name SET DATA TYPE VARCHAR(100);
ALTER TABLE projects ALTER COLUMN project_name SET DATA TYPE VARCHAR(250);
ALTER TABLE tasks ALTER COLUMN task_name SET DATA TYPE VARCHAR(300);
ALTER TABLE departments ALTER COLUMN dept_name SET DATA TYPE VARCHAR(150);
ALTER TABLE roles ALTER COLUMN role_name SET DATA TYPE VARCHAR(100);
ALTER TABLE task_comments ALTER COLUMN content SET DATA TYPE TEXT;
ALTER TABLE task_attachments ALTER COLUMN file_path SET DATA TYPE VARCHAR(1000);