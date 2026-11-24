DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user_admin;
DROP ROLE IF EXISTS app_user_guest;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    status VARCHAR(50)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    description TEXT,
    priority SMALLINT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (employee_id, project_id)
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER app_user_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_guest WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT, UPDATE (is_completed) ON tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;

GRANT manager_role TO app_user_admin;
GRANT developer_role TO app_user_guest;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Human Resources', 100000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000.00);

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15', 85000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, '2021-03-22', 92000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', 2, '2019-11-05', 65000);

INSERT INTO projects (title, start_date, manager_id, status) VALUES ('Database Migration', '2023-01-01', 1, 'In Progress');
INSERT INTO projects (title, start_date, manager_id, status) VALUES ('Cloud Deployment', '2023-06-01', 2, 'Planning');

INSERT INTO tasks (project_id, assigned_to, description, priority, due_date) VALUES (1, 2, 'Setup PostgreSQL 16 cluster', 1, '2023-12-31 23:59:59');
INSERT INTO tasks (project_id, assigned_to, description, priority, due_date) VALUES (1, 1, 'Optimize queries', 2, '2023-11-30 17:00:00');

INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 2, 'Initial environment setup complete');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 1, 'Working on index definitions');

INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (2, 1, 'Database Admin');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN complexity_score INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN estimated_hours NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN office_location VARCHAR(100);
ALTER TABLE tasks ADD COLUMN created_by INTEGER REFERENCES employees(id);
ALTER TABLE projects ADD COLUMN budget_allocated NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER REFERENCES employees(id);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN head_of_dept_id INTEGER REFERENCES employees(id);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE tasks ADD COLUMN difficulty_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN assignment_type VARCHAR(50)