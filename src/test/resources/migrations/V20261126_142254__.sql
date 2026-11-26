DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS worker_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    description TEXT,
    priority INTEGER
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    status VARCHAR(50),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    due_date TIMESTAMP
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    assigned_at DATE
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE USER worker_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO worker_user;
GRANT INSERT ON tasks, task_comments TO worker_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Chicago', 150000.00);

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 85000, 'Senior Developer');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 92000, 'Lead Architect');

INSERT INTO projects (name, start_date, end_date, manager_id, description, priority) VALUES ('Migration Alpha', '2023-01-01', '2023-12-31', 2, 'Core infrastructure migration', 1);
INSERT INTO projects (name, start_date, end_date, manager_id, description, priority) VALUES ('Beta UI', '2023-06-01', '2024-06-01', 2, 'Interface overhaul', 2);

INSERT INTO tasks (project_id, title, status, estimated_hours, actual_hours, due_date) VALUES (1, 'DB Schema Design', 'Completed', 40, 35, '2023-02-01');
INSERT INTO tasks (project_id, title, status, estimated_hours, actual_hours, due_date) VALUES (1, 'Data Export', 'In Progress', 80, 20, '2023-11-01');
INSERT INTO tasks (project_id, title, status, estimated_hours, actual_hours, due_date) VALUES (2, 'Login Page', 'Planned', 20, 0, '2024-01-01');

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Initial schema looks good');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Approved by architecture board');

INSERT INTO project_assignments (project_id, employee_id, role, assigned_at) VALUES (1, 1, 'Developer', '2023-01-02');
INSERT INTO project_assignments (project_id, employee_id, role, assigned_at) VALUES (1, 2, 'Manager', '2023-01-01');

ALTER TABLE employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN is_internal BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;

UPDATE employees SET is_remote = TRUE WHERE salary > 90000;
UPDATE projects SET is_internal = FALSE WHERE priority = 2;
UPDATE tasks SET complexity_score = 5 WHERE estimated_hours > 50;
UPDATE departments SET internal_code = 'ENG-01' WHERE name = 'Engineering';
UPDATE departments SET internal_code = 'HR-01' WHERE name = 'HR';
UPDATE project_assignments SET is_active = TRUE WHERE role = 'Developer';

ALTER TABLE employees ALTER COLUMN job_title SET DEFAULT 'Junior Staff';
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE tasks ALTER COLUMN status SET DEFAULT 'Pending';

COMMENT ON TABLE employees IS 'Stores company workforce data';
COMMENT ON COLUMN employees.salary IS 'Annual salary in USD';
COMMENT ON TABLE projects IS 'Active company initiatives';
COMMENT ON TABLE tasks IS 'Individual work items assigned to projects';

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_role;

GRANT manager_role TO worker_user;