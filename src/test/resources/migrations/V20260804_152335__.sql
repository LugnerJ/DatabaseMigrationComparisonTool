DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary INTEGER,
    hire_date DATE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(id)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    description TEXT,
    priority SMALLINT,
    due_date TIMESTAMP
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_manager;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('HR', 100000.00, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 300000.00, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Support', 150000.00, 'Building E');

INSERT INTO employees (dept_id, first_name, last_name, email, salary, hire_date) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 95000, '2020-01-15');
INSERT INTO employees (dept_id, first_name, last_name, email, salary, hire_date) VALUES (1, 'Bob', 'Jones', 'bob@company.com', 88000, '2021-03-22');
INSERT INTO employees (dept_id, first_name, last_name, email, salary, hire_date) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', 72000, '2019-11-05');
INSERT INTO employees (dept_id, first_name, last_name, email, salary, hire_date) VALUES (3, 'Diana', 'Prince', 'diana@company.com', 65000, '2022-06-10');

INSERT INTO projects (name, start_date, end_date, status, manager_id) VALUES ('Alpha Platform', '2023-01-01', '2023-12-31', 'Active', 1);
INSERT INTO projects (name, start_date, end_date, status, manager_id) VALUES ('Beta Campaign', '2023-02-01', '2023-08-01', 'Planning', 3);

INSERT INTO tasks (project_id, title, description, priority, due_date) VALUES (1, 'Database Migration', 'Migrate old schemas to new version', 1, '2023-05-01 10:00:00');
INSERT INTO tasks (project_id, title, description, priority, due_date) VALUES (1, 'Frontend Refactor', 'Switch to new UI library', 2, '2023-06-01 15:00:00');
INSERT INTO tasks (project_id, title, description, priority, due_date) VALUES (2, 'Market Research', 'Analyze competitors', 3, '2023-04-15 09:00:00');

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Starting the migration process.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Looks good to me.');

INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (2, 3, 'Marketing Lead');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE tasks ADD COLUMN reporter_id INTEGER REFERENCES employees(id);
ALTER TABLE projects ADD COLUMN audit_trail TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN workload_percent INTEGER DEFAULT 100;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE employees ADD COLUMN office_room VARCHAR(50);
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE departments ADD COLUMN country VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;

UPDATE employees SET middle_name = 'J' WHERE first_name = 'Alice';
UPDATE employees SET middle_name = 'M' WHERE first_name = 'Bob';
UPDATE projects SET internal_code = 'PROJ-001' WHERE id = 1;
UPDATE projects SET internal_code = 'PROJ-002' WHERE id = 2;
UPDATE tasks SET estimated_hours = 40 WHERE id = 1;
UPDATE tasks SET estimated_hours = 20 WHERE id = 2;
UPDATE departments SET manager_email = 'hr@company.com' WHERE name = 'HR';
UPDATE projects SET priority_level = 1 WHERE id = 1;
UPDATE projects SET priority_level = 2 WHERE id = 2;
UPDATE tasks SET tags = 'infrastructure' WHERE id = 1;
UPDATE tasks SET tags = 'ui' WHERE id = 2;

CREATE TABLE audit_log (
    id SERIAL PRIMARY KEY,
    log_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    user_name VARCHAR(100),
    action VARCHAR(255)
);

INSERT INTO audit_log (user_name, action) VALUES ('postgres', 'Initial migration completed successfully');
INSERT INTO audit_log (user_name, action) VALUES ('postgres', 'Added additional columns to base tables');
INSERT INTO audit_log (user_name, action) VALUES ('postgres', 'Permissions granted to roles');

DELETE FROM audit_log WHERE id < 0;

SELECT * FROM employees;
SELECT * FROM projects;
SELECT * FROM tasks;
SELECT * FROM departments;
SELECT * FROM project_assignments;
SELECT * FROM task_comments;
SELECT * FROM audit_log;