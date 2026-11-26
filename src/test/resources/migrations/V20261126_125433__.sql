DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_name VARCHAR(255)
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    title VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    budget_allocated INTEGER,
    description TEXT
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    title VARCHAR(255),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    content TEXT,
    posted_at TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(100),
    assigned_at DATE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT ON task_comments TO project_manager;
GRANT SELECT ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer;
GRANT SELECT ON employees TO developer;
GRANT SELECT ON projects TO developer;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer;
GRANT SELECT, INSERT ON task_comments TO developer;
GRANT SELECT ON project_assignments TO developer;

INSERT INTO departments VALUES (1, 'Engineering', 500000.00, 'Building A', CURRENT_TIMESTAMP, 'Alice');
INSERT INTO departments VALUES (2, 'Marketing', 250000.00, 'Building B', CURRENT_TIMESTAMP, 'Bob');
INSERT INTO departments VALUES (3, 'Human Resources', 100000.00, 'Building C', CURRENT_TIMESTAMP, 'Charlie');

INSERT INTO employees VALUES (101, 1, 'John', 'Doe', 'john.doe@corp.com', '2020-01-10', 80000, 'Full-time', TRUE);
INSERT INTO employees VALUES (102, 1, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-05-15', 85000, 'Full-time', TRUE);
INSERT INTO employees VALUES (103, 2, 'Mike', 'Brown', 'mike.brown@corp.com', '2019-03-22', 70000, 'Part-time', TRUE);

INSERT INTO projects VALUES (50, 1, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 100000, 'Moving servers to cloud');
INSERT INTO projects VALUES (51, 2, 'Ad Campaign', '2023-06-01', '2023-09-01', 2, 50000, 'Summer social media push');

INSERT INTO tasks VALUES (1001, 50, 101, 'Setup VPC', '2023-02-01 09:00:00', FALSE, 40, 0);
INSERT INTO tasks VALUES (1002, 50, 102, 'Data Backup', '2023-02-15 09:00:00', FALSE, 20, 0);
INSERT INTO tasks VALUES (1003, 51, 103, 'Create Ads', '2023-06-15 09:00:00', FALSE, 100, 0);

INSERT INTO task_comments VALUES (5001, 1001, 101, 'VPC configuration started', '2023-01-20 10:00:00');
INSERT INTO task_comments VALUES (5002, 1001, 102, 'Review pending', '2023-01-21 11:00:00');

INSERT INTO project_assignments VALUES (9001, 50, 101, 'Lead Engineer', '2023-01-01');
INSERT INTO project_assignments VALUES (9002, 50, 102, 'Database Admin', '2023-01-01');
INSERT INTO project_assignments VALUES (9003, 51, 103, 'Content Creator', '2023-06-01');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN status VARCHAR(50);
ALTER TABLE tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE tasks ADD COLUMN created_by INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;