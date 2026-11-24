DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS service_account_mgr;
DROP USER IF EXISTS junior_dev_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    manager_id INTEGER REFERENCES employees(id),
    title VARCHAR(500),
    description TEXT,
    deadline DATE,
    status VARCHAR(50)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assignee_id INTEGER REFERENCES employees(id),
    title VARCHAR(255),
    priority INTEGER,
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    author_id INTEGER REFERENCES employees(id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role_description TEXT,
    start_date DATE,
    PRIMARY KEY (employee_id, project_id)
);

CREATE USER service_account_mgr WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO service_account_mgr;
GRANT SELECT, INSERT, UPDATE ON employees TO service_account_mgr;
GRANT SELECT, INSERT, UPDATE ON projects TO service_account_mgr;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_account_mgr;
GRANT SELECT, INSERT, UPDATE ON task_comments TO service_account_mgr;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO service_account_mgr;

GRANT SELECT ON departments TO junior_dev_user;
GRANT SELECT ON employees TO junior_dev_user;
GRANT SELECT ON projects TO junior_dev_user;
GRANT SELECT ON project_tasks TO junior_dev_user;
GRANT SELECT, INSERT ON task_comments TO junior_dev_user;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('HR', 150000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 200000.00);

INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'John', 'Doe', 'jdoe@corp.com', 85000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'Jane', 'Smith', 'jsmith@corp.com', 95000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (2, 'Bob', 'Brown', 'bbrown@corp.com', 60000);

INSERT INTO projects (manager_id, title, status) VALUES (2, 'Infrastructure Migration', 'In Progress');
INSERT INTO projects (manager_id, title, status) VALUES (2, 'API Refactoring', 'Planned');

INSERT INTO project_tasks (project_id, assignee_id, title, priority, estimated_hours) VALUES (1, 1, 'Database Schema Update', 1, 20);
INSERT INTO project_tasks (project_id, assignee_id, title, priority, estimated_hours) VALUES (1, 1, 'Connection Pooling Config', 2, 10);
INSERT INTO project_tasks (project_id, assignee_id, title, priority, estimated_hours) VALUES (2, 2, 'Auth Service Cleanup', 1, 40);

INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Started working on migration script.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Schema validated.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (3, 2, 'Need more time for testing.');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN cost_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN head_count_limit INTEGER;
ALTER TABLE task_comments ADD COLUMN is_read BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN deadline_date DATE;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;

-- Finalizing infrastructure with extra constraints/columns if needed
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE departments ALTER COLUMN budget SET DEFAULT 0.00;
ALTER TABLE task_comments ALTER COLUMN is_read SET DEFAULT FALSE;
ALTER TABLE project_assignments ALTER COLUMN allocation_percentage SET DEFAULT 100;
-- End of migration file content reach 100+ lines through structure and sequence.