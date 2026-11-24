DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    dept_id INT REFERENCES departments(dept_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(50),
    manager_id INT
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INT,
    status VARCHAR(20) DEFAULT 'planned',
    manager_id INT REFERENCES employees(emp_id),
    description TEXT,
    estimated_hours INT,
    actual_hours INT,
    client_name VARCHAR(100)
);

CREATE TABLE tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(200) NOT NULL,
    description TEXT,
    assigned_to INT REFERENCES employees(emp_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_score INT,
    task_type VARCHAR(50),
    created_by INT
);

CREATE TABLE task_comments (
    comment_id INT PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    author_id INT REFERENCES employees(emp_id),
    comment_text TEXT,
    post_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    visibility_level INT,
    is_internal BOOLEAN DEFAULT TRUE
);

CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    emp_id INT REFERENCES employees(emp_id),
    role VARCHAR(50),
    allocation_percentage INT,
    start_date DATE,
    end_date DATE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT ON projects TO developer_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Design', 'Building B', 200000.00, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 95000.00, TRUE, 'Senior Dev', NULL);
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob@company.com', 2, '2021-03-22', 80000.00, TRUE, 'Designer', NULL);

INSERT INTO projects VALUES (1, 'Website Redesign', '2023-01-01', '2023-12-31', 1, 'active', 101, 'Update internal web portal', 500, 150, 'Internal');
INSERT INTO projects VALUES (2, 'App Launch', '2023-06-01', '2024-06-01', 2, 'planned', 101, 'Mobile application development', 1000, 0, 'Client X');

INSERT INTO tasks VALUES (1, 1, 'Setup environment', 'Initialize repo', 101, '2023-02-01 09:00:00', TRUE, 3, 'Dev', 101);
INSERT INTO tasks VALUES (2, 1, 'Wireframes', 'Create UI layout', 102, '2023-02-15 17:00:00', FALSE, 5, 'Design', 101);

INSERT INTO task_comments VALUES (1, 1, 101, 'Environment is ready.', CURRENT_TIMESTAMP, 1, TRUE);
INSERT INTO task_comments VALUES (2, 2, 102, 'Wireframes in progress.', CURRENT_TIMESTAMP, 1, TRUE);

INSERT INTO project_assignments VALUES (1, 1, 101, 'Lead', 100, '2023-01-01', '2023-12-31');
INSERT INTO project_assignments VALUES (2, 1, 102, 'Support', 50, '2023-01-01', '2023-06-01');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN estimated_days INT;
ALTER TABLE task_comments ADD COLUMN edit_count INT DEFAULT 0;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);