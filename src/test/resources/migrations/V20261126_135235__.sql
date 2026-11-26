DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority SMALLINT,
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_members (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50),
    joined_date DATE
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(emp_id),
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    active BOOLEAN DEFAULT TRUE
);

CREATE ROLE manager_role;
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT, INSERT ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;

GRANT manager_role TO developer_user;

INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'New York', 500000);
INSERT INTO departments (dept_name, location, budget) VALUES ('Marketing', 'San Francisco', 250000);
INSERT INTO departments (dept_name, location, budget) VALUES ('Sales', 'Chicago', 300000);
INSERT INTO departments (dept_name, location, budget) VALUES ('HR', 'Austin', 150000);
INSERT INTO departments (dept_name, location, budget) VALUES ('Finance', 'Boston', 400000);

INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary, status) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2020-01-10', 95000, 'active');
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary, status) VALUES ('Bob', 'Jones', 'bob@company.com', 1, '2021-03-15', 88000, 'active');
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary, status) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, '2019-07-20', 75000, 'active');
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary, status) VALUES ('David', 'Wilson', 'david@company.com', 3, '2022-05-12', 72000, 'active');
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary, status) VALUES ('Eve', 'Davis', 'eve@company.com', 1, '2023-01-08', 92000, 'active');

INSERT INTO projects (project_name, start_date, end_date, priority, manager_id) VALUES ('Cloud Migration', '2023-02-01', '2023-12-31', 1, 1);
INSERT INTO projects (project_name, start_date, end_date, priority, manager_id) VALUES ('Mobile App', '2023-04-01', '2024-04-01', 2, 2);
INSERT INTO projects (project_name, start_date, end_date, priority, manager_id) VALUES ('Website Redesign', '2023-06-01', '2023-11-30', 3, 3);
INSERT INTO projects (project_name, start_date, end_date, priority, manager_id) VALUES ('Security Audit', '2023-08-01', '2023-09-01', 1, 1);
INSERT INTO projects (project_name, start_date, end_date, priority, manager_id) VALUES ('Data Pipeline', '2023-09-01', '2024-02-01', 2, 5);

INSERT INTO tasks (project_id, title, description, due_date, assigned_to, is_completed) VALUES (1, 'Setup VPC', 'Configure AWS VPC for production', '2023-03-01', 1, TRUE);
INSERT INTO tasks (project_id, title, description, due_date, assigned_to, is_completed) VALUES (1, 'Database Migration', 'Migrate on-premise SQL to RDS', '2023-05-01', 2, FALSE);
INSERT INTO tasks (project_id, title, description, due_date, assigned_to, is_completed) VALUES (2, 'Auth UI', 'Design login screen', '2023-06-01', 3, TRUE);
INSERT INTO tasks (project_id, title, description, due_date, assigned_to, is_completed) VALUES (3, 'Logo Update', 'Update company logo assets', '2023-07-01', 4, FALSE);
INSERT INTO tasks (project_id, title, description, due_date, assigned_to, is_completed) VALUES (5, 'Data Ingestion', 'Develop Kafka consumer', '2023-10-01', 5, FALSE);

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'VPC configuration successful.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Pending further testing.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 2, 'Migration script needs revision.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (3, 3, 'UI looks great.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (5, 5, 'Kafka topic created.');

INSERT INTO project_members (project_id, emp_id, role, joined_date) VALUES (1, 1, 'Lead', '2023-02-01');
INSERT INTO project_members (project_id, emp_id, role, joined_date) VALUES (1, 2, 'Dev', '2023-02-01');
INSERT INTO project_members (project_id, emp_id, role, joined_date) VALUES (2, 3, 'Designer', '2023-04-01');
INSERT INTO project_members (project_id, emp_id, role, joined_date) VALUES (3, 4, 'Sales', '2023-06-01');
INSERT INTO project_members (project_id, emp_id, role, joined_date) VALUES (5, 5, 'Dev', '2023-09-01');

INSERT INTO project_assignments (emp_id, project_id, active) VALUES (1, 1, TRUE);
INSERT INTO project_assignments (emp_id, project_id, active) VALUES (2, 1, TRUE);
INSERT INTO project_assignments (emp_id, project_id, active) VALUES (3, 2, TRUE);
INSERT INTO project_assignments (emp_id, project_id, active) VALUES (4, 3, TRUE);
INSERT INTO project_assignments (emp_id, project_id, active) VALUES (5, 5, TRUE);

ALTER TABLE employees ADD COLUMN seniority_level VARCHAR(20) DEFAULT 'Junior';
ALTER TABLE employees ADD COLUMN last_review_date DATE DEFAULT CURRENT_DATE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100) DEFAULT 'N/A';
ALTER TABLE employees ADD COLUMN certification_status BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT TRUE;

ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(255) DEFAULT '';
ALTER TABLE projects ADD COLUMN technical_debt_score INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(255) DEFAULT '';
ALTER TABLE projects ADD COLUMN project_health VARCHAR(50) DEFAULT 'Green';

ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20) DEFAULT 'Medium';
ALTER TABLE tasks ADD COLUMN story_points INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN qa_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN last_updated_by INTEGER DEFAULT 0;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10) DEFAULT 'DEP00';
ALTER TABLE departments ADD COLUMN region_head_id INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50) DEFAULT '00-0000000';
ALTER TABLE departments ADD COLUMN building_number VARCHAR(10) DEFAULT '0';

ALTER TABLE task_comments ADD COLUMN is_edited BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20) DEFAULT 'Public';
ALTER TABLE task_comments ADD COLUMN internal_thread_id INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN category VARCHAR(50) DEFAULT 'General';

ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN performance_rating INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN access_level VARCHAR(20) DEFAULT 'Standard';
ALTER TABLE project_members ADD COLUMN supervisor_id INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN note VARCHAR(255) DEFAULT '';

ALTER TABLE project_assignments ADD COLUMN end_date DATE DEFAULT '2099-12-31';
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER DEFAULT 100;
ALTER TABLE project_assignments ADD COLUMN billing_code VARCHAR(50) DEFAULT 'GENERIC';
ALTER TABLE project_assignments ADD COLUMN resource_type VARCHAR(20) DEFAULT 'Human';
ALTER TABLE project_assignments ADD COLUMN is_remote BOOLEAN DEFAULT TRUE