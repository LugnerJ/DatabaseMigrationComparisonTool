DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP USER IF EXISTS user_alice;
DROP USER IF EXISTS user_bob;

CREATE TABLE departments (
    id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    status VARCHAR(50) DEFAULT 'Not Started',
    priority INTEGER,
    description TEXT
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(50),
    joined_date DATE,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(id),
    due_date DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    status VARCHAR(50)
);

CREATE TABLE task_comments (
    id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    resource_type VARCHAR(50),
    allocation_percentage INTEGER,
    assigned_by INTEGER REFERENCES employees(id),
    notes TEXT
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER user_alice WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER user_bob WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_role;
GRANT SELECT ON departments TO developer_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;

GRANT manager_role TO user_alice;
GRANT developer_role TO user_bob;

INSERT INTO departments VALUES (1, 'Engineering', 500000.00, 'Building A', CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (2, 'Design', 200000.00, 'Building B', CURRENT_TIMESTAMP, TRUE);
INSERT INTO employees VALUES (1, 'John', 'Doe', 'john.doe@company.com', 1, '2020-01-01', 90000.00, 'Senior Engineer');
INSERT INTO projects (id, name, status) VALUES (1, 'Cloud Migration', 'In Progress');
INSERT INTO projects (id, name, status) VALUES (2, 'New UI Design', 'Not Started');
INSERT INTO project_tasks (id, project_id, title, status) VALUES (1, 1, 'Audit Databases', 'Completed');
INSERT INTO project_tasks (id, project_id, title, status) VALUES (2, 2, 'Wireframes', 'In Progress');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_address VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE projects ADD COLUMN steering_committee VARCHAR(255);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN difficulty_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN internal_code VARCHAR(50);

ALTER TABLE employees RENAME COLUMN salary TO annual_salary;
ALTER TABLE projects RENAME COLUMN description TO project_summary;
ALTER TABLE departments RENAME COLUMN name TO dept_name;
ALTER TABLE project_members RENAME COLUMN role TO member_role;
ALTER TABLE task_comments RENAME COLUMN comment_text TO content;

ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN name SET NOT NULL;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE task_comments ALTER COLUMN author_id SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN project_id SET NOT NULL;
ALTER TABLE employees ALTER COLUMN email SET NOT NULL;