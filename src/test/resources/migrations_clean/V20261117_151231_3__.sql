DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_name VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    office_code VARCHAR(10)
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    dept_id INTEGER REFERENCES departments(dept_id),
    job_title VARCHAR(50),
    phone_number VARCHAR(20),
    performance_score INTEGER,
    status VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    project_lead_id INTEGER REFERENCES employees(emp_id),
    budget_allocated NUMERIC(15, 2),
    project_description TEXT,
    is_internal BOOLEAN,
    client_name VARCHAR(100)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP,
    status VARCHAR(30),
    hours_estimated INTEGER,
    tags VARCHAR(255),
    completion_percentage INTEGER
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_body TEXT,
    author_id INTEGER REFERENCES employees(emp_id),
    created_at TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    hours_worked INTEGER,
    start_date DATE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE(status, completion_percentage) ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;

ALTER TABLE employees ADD COLUMN middle_initial CHAR(1);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(50);
ALTER TABLE projects ADD COLUMN repo_url VARCHAR(255);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN testing_required BOOLEAN;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN meeting_room_count INTEGER;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP, 'John Doe', TRUE, 'ENG01', 'DEPT_ENG', 1, 5);
INSERT INTO employees VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000.00, 1, 'Senior Dev', '555-0101', 9, 'Active', 'M', 'Bob Smith', 'Java, SQL', 'English', TRUE);
INSERT INTO projects VALUES (101, 'Migration Project', '2023-01-01', '2023-12-31', 1, 1, 100000.00, 'System migration', TRUE, 'Internal', 'Global', 'Production', 'git://repo');
INSERT INTO tasks VALUES (1001, 101, 'Setup DB', 'Create tables', 1, '2023-02-01', 'Open', 20, 'infra', 0, 'High', NULL, TRUE);
INSERT INTO task_comments VALUES (1, 1001, 'Starting the task', 1, CURRENT_TIMESTAMP);
INSERT INTO project_assignments VALUES (1, 101, 1, 'Lead', 40, '2023-01-01');

INSERT INTO departments VALUES (2, 'Design', 'Building B', 200000.00, CURRENT_TIMESTAMP, 'Jane Doe', TRUE, 'DSN01', 'DEPT_DSN', 2, 3);
INSERT INTO employees VALUES (2, 'Bob', 'Jones', 'bob@company.com', '2021-05-10', 70000.00, 2, 'Designer', '555-0202', 8, 'Active', 'A', 'Sue Jones', 'Figma, CSS', 'English', FALSE);
INSERT INTO projects VALUES (102, 'Logo Design', '2023-02-01', '2023-05-01', 2, 1, 50000.00, 'Rebranding', TRUE, 'Marketing', 'Local', 'Staging', 'git://design');
INSERT INTO tasks VALUES (1002, 102, 'Initial Sketch', 'Drafting', 2, '2023-03-01', 'In Progress', 10, 'design', 50, 'Medium', NULL, FALSE);
INSERT INTO task_comments VALUES (2, 1002, 'Working on drafts', 2, CURRENT_TIMESTAMP);
INSERT INTO project_assignments VALUES (2, 102, 2, 'Designer', 20, '2023-02-01');