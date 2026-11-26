DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE NOT NULL,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE team_members (
    member_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description TEXT,
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER,
    deadline TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    assignment_date DATE DEFAULT CURRENT_DATE
);

CREATE ROLE manager_role;
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT ON departments TO developer_user;
GRANT SELECT, INSERT ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN last_reviewed_by INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN head_of_dept INTEGER;
ALTER TABLE team_members ADD COLUMN security_clearance INTEGER;
ALTER TABLE team_members ADD COLUMN supervisor_id INTEGER;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 'ENG-01', 101);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 250000.00, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 'MKT-01', 102);

INSERT INTO employees VALUES (101, 'John', 'Doe', 'jdoe@company.com', 1, '2020-01-15', 95000.00, TRUE, '555-0101', 'Jane Doe');
INSERT INTO employees VALUES (102, 'Alice', 'Smith', 'asmith@company.com', 2, '2021-03-22', 85000.00, TRUE, '555-0102', 'Bob Smith');

INSERT INTO projects VALUES (1, 'Alpha Project', '2023-01-01', '2023-12-31', 'In Progress', 101, 100000.00, 1);
INSERT INTO projects VALUES (2, 'Beta Project', '2023-06-01', '2024-06-01', 'Planning', 102, 75000.00, 2);

INSERT INTO tasks VALUES (501, 1, 'Database Schema', 1, '2023-10-01', 101, 5, 101);
INSERT INTO tasks VALUES (502, 1, 'API Development', 2, '2023-11-01', 101, 8, 101);

INSERT INTO task_comments VALUES (1001, 501, 101, 'Starting the implementation.', CURRENT_TIMESTAMP);
INSERT INTO task_comments VALUES (1002, 501, 101, 'Schema defined.', CURRENT_TIMESTAMP);

INSERT INTO team_members VALUES (1, 101, 'Lead Architect', CURRENT_TIMESTAMP, 5, 101);
INSERT INTO team_members VALUES (2, 102, 'Marketing Lead', CURRENT_TIMESTAMP, 3, 102);

INSERT INTO project_assignments VALUES (1, 1, 101, '2023-01-05');
INSERT INTO project_assignments VALUES (2, 2, 102, '2023-06-05');

COMMIT;