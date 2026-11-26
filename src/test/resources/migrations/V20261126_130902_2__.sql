DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL,
    active BOOLEAN DEFAULT TRUE,
    role VARCHAR(20) DEFAULT 'member'
);

CREATE TABLE employee_details (
    emp_id INTEGER PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    task_description TEXT,
    priority INTEGER,
    deadline TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employee_details(emp_id),
    role_description TEXT
);

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employee_details TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE tasks TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_comments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_assignments TO application_user;

GRANT SELECT ON TABLE users TO reporting_user;
GRANT SELECT ON TABLE departments TO reporting_user;
GRANT SELECT ON TABLE employee_details TO reporting_user;
GRANT SELECT ON TABLE projects TO reporting_user;
GRANT SELECT ON TABLE project_members TO reporting_user;
GRANT SELECT ON TABLE tasks TO reporting_user;
GRANT SELECT ON TABLE task_comments TO reporting_user;
GRANT SELECT ON TABLE project_assignments TO reporting_user;

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employee_details ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_flag BOOLEAN;
ALTER TABLE projects ADD COLUMN budget_estimate INTEGER;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;

INSERT INTO departments VALUES (1, 'Engineering', 500000.00, 'Building A', CURRENT_TIMESTAMP, 'ENG-01', NULL);
INSERT INTO departments VALUES (2, 'HR', 100000.00, 'Building B', CURRENT_TIMESTAMP, 'HR-01', 1);

INSERT INTO users VALUES (101, 'jsmith', 'jsmith@corp.com', TRUE, 'admin', CURRENT_TIMESTAMP, 'dark');
INSERT INTO users VALUES (102, 'jdoe', 'jdoe@corp.com', TRUE, 'user', CURRENT_TIMESTAMP, 'light');

INSERT INTO projects VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 'active', 1, 101, 150000);
INSERT INTO projects VALUES (2, 'Security Audit', '2023-06-01', '2023-09-01', 'planning', 2, 101, 50000);

INSERT INTO tasks VALUES (5001, 1, 102, 'Prepare infra schema', 1, '2023-02-01', 40);
INSERT INTO tasks VALUES (5002, 1, 102, 'Deploy containers', 2, '2023-03-01', 80);

INSERT INTO task_comments VALUES (10001, 5001, 101, 'Looking good.', CURRENT_TIMESTAMP, TRUE);
INSERT INTO task_comments VALUES (10002, 5001, 102, 'Needs review.', CURRENT_TIMESTAMP, FALSE);

INSERT INTO project_members VALUES (1, 1, 101, CURRENT_TIMESTAMP);
INSERT INTO project_members VALUES (2, 1, 102, CURRENT_TIMESTAMP);

INSERT INTO employee_details VALUES (1, 101, 1, '2020-01-01', 95000, 'Sr Developer', 'A');
INSERT INTO employee_details VALUES (2, 102, 1, '2021-05-15', 80000, 'Jr Developer', 'B');

INSERT INTO project_assignments VALUES (1, 1, 1, 'Lead Engineer');
INSERT INTO project_assignments VALUES (2, 2, 2, 'Compliance Officer');