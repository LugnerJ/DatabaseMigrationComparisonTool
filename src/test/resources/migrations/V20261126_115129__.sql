DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS junior_dev;
DROP USER IF EXISTS project_manager;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    client_name VARCHAR(255),
    description TEXT,
    owner_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE,
    severity_level VARCHAR(20)
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    content TEXT,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(100),
    assigned_on DATE DEFAULT CURRENT_DATE
);

CREATE USER junior_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO junior_dev;
GRANT SELECT ON employees TO junior_dev;
GRANT SELECT ON projects TO junior_dev;
GRANT SELECT, INSERT, UPDATE ON tasks TO junior_dev;
GRANT SELECT, INSERT ON task_comments TO junior_dev;

GRANT ALL PRIVILEGES ON TABLE departments TO project_manager;
GRANT ALL PRIVILEGES ON TABLE employees TO project_manager;
GRANT ALL PRIVILEGES ON TABLE projects TO project_manager;
GRANT ALL PRIVILEGES ON TABLE tasks TO project_manager;
GRANT ALL PRIVILEGES ON TABLE task_comments TO project_manager;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO project_manager;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP, 101);
INSERT INTO departments VALUES (2, 'Design', 'Building B', 200000.00, CURRENT_TIMESTAMP, 102);

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 1, 95000, TRUE, 'Tech Lead');
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 2, 85000, TRUE, 'Designer');
INSERT INTO employees VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', '2022-06-01', 1, 70000, TRUE, 'Developer');

INSERT INTO projects VALUES (500, 'Cloud Migration', '2023-01-01', '2023-12-31', 'IN_PROGRESS', 1, 'Client X', 'Move local data to AWS', 101);
INSERT INTO projects VALUES (501, 'UI Refresh', '2023-02-01', '2023-09-01', 'PLANNING', 2, 'Client Y', 'Update frontend components', 102);

INSERT INTO tasks VALUES (1001, 500, 'Setup S3', 103, '2023-05-01 09:00:00+00', 40, FALSE, 'HIGH');
INSERT INTO tasks VALUES (1002, 501, 'Design Mockups', 102, '2023-06-01 17:00:00+00', 20, TRUE, 'MEDIUM');

INSERT INTO task_comments VALUES (9001, 1001, 103, 'Started the S3 bucket configuration.', CURRENT_TIMESTAMP);
INSERT INTO task_comments VALUES (9002, 1002, 102, 'Mockups are ready for review.', CURRENT_TIMESTAMP);

INSERT INTO project_assignments VALUES (1, 500, 103, 'Lead Developer', '2023-01-05');
INSERT INTO project_assignments VALUES (2, 501, 102, 'Lead Designer', '2023-02-05');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE tasks ADD COLUMN created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN tags TEXT[];
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE projects ADD COLUMN jira_link VARCHAR(512);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN efficiency_score INTEGER;
ALTER TABLE employees ADD COLUMN skill_level VARCHAR(50);