DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS data_entry_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(12, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary INTEGER,
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255),
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    title VARCHAR(255),
    priority INTEGER,
    due_date TIMESTAMP
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    content TEXT,
    commenter_name VARCHAR(100),
    created_at TIMESTAMP
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    executed_by VARCHAR(100),
    execution_time TIMESTAMP
);

CREATE TABLE project_assignments (
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE analyst_role;
CREATE USER data_entry_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_role;
GRANT SELECT ON employees TO analyst_role;
GRANT SELECT ON projects TO analyst_role;
GRANT SELECT ON tasks TO analyst_role;

GRANT INSERT, UPDATE ON tasks TO data_entry_user;
GRANT INSERT ON task_comments TO data_entry_user;
GRANT INSERT ON audit_logs TO data_entry_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'London', 150000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Paris', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Tokyo', 300000.00);
INSERT INTO departments (name, location, budget) VALUES ('Support', 'Berlin', 100000.00);

INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', 90000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'Jane', 'Smith', 'jane.smith@corp.com', 95000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (2, 'Alice', 'Brown', 'alice.b@corp.com', 60000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (3, 'Bob', 'White', 'bob.w@corp.com', 70000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (4, 'Charlie', 'Black', 'charlie.b@corp.com', 80000);

INSERT INTO projects (name, description, status) VALUES ('Alpha', 'Core infrastructure migration', 'In Progress');
INSERT INTO projects (name, description, status) VALUES ('Beta', 'Client portal upgrade', 'Pending');
INSERT INTO projects (name, description, status) VALUES ('Gamma', 'Data warehouse optimization', 'In Progress');

INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Setup DB nodes', 1);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 2, 'Configure load balancer', 2);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (2, 3, 'Draft UI mockups', 3);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (3, 1, 'Optimize indexing', 1);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (3, 2, 'Clean archive data', 4);

INSERT INTO task_comments (task_id, content, commenter_name) VALUES (1, 'Started working on the nodes', 'John Doe');
INSERT INTO task_comments (task_id, content, commenter_name) VALUES (1, 'Added secondary node', 'Jane Smith');
INSERT INTO task_comments (task_id, content, commenter_name) VALUES (2, 'Blocked by network policy', 'Jane Smith');
INSERT INTO task_comments (task_id, content, commenter_name) VALUES (4, 'Indexes look better', 'John Doe');

INSERT INTO audit_logs (table_name, action_type, executed_by) VALUES ('tasks', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, action_type, executed_by) VALUES ('tasks', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, action_type, executed_by) VALUES ('tasks', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, action_type, executed_by) VALUES ('projects', 'INSERT', 'admin');

INSERT INTO project_assignments (employee_id, project_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_assignments (employee_id, project_id, role) VALUES (2, 1, 'Developer');
INSERT INTO project_assignments (employee_id, project_id, role) VALUES (1, 3, 'Lead');
INSERT INTO project_assignments (employee_id, project_id, role) VALUES (2, 3, 'Developer');
INSERT INTO project_assignments (employee_id, project_id, role) VALUES (3, 2, 'Designer');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN read_status BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate INTEGER;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT TRUE;

UPDATE employees SET phone_number = '555-0101' WHERE id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE id = 3;
UPDATE employees SET phone_number = '555-0104' WHERE id = 4;
UPDATE employees SET phone_number = '555-0105' WHERE id = 5;

UPDATE projects SET priority_level = 1 WHERE id = 1;
UPDATE projects SET priority_level = 2 WHERE id = 2;
UPDATE projects SET priority_level = 3 WHERE id = 3;

UPDATE departments SET internal_code = 'ENG-01' WHERE id = 1;
UPDATE departments SET internal_code = 'HR-02' WHERE id = 2;
UPDATE departments SET internal_code = 'MKT-03' WHERE id = 3;
UPDATE departments SET internal_code = 'SAL-04' WHERE id = 4;
UPDATE departments SET internal_code = 'SUP-05' WHERE id = 5;

UPDATE tasks SET estimated_hours = 40 WHERE id = 1;
UPDATE tasks SET estimated_hours = 20 WHERE id = 2;
UPDATE tasks SET estimated_hours = 60 WHERE id = 3;
UPDATE tasks SET estimated_hours = 10 WHERE id = 4;
UPDATE tasks SET estimated_hours = 30 WHERE id = 5;

UPDATE projects SET budget_estimate = 100000 WHERE id = 1;
UPDATE projects SET budget_estimate = 50000 WHERE id = 2;
UPDATE projects SET budget_estimate = 75000 WHERE id = 3;

GRANT SELECT(name, location, budget) ON departments TO analyst_role;
GRANT SELECT(first_name, last_name, email) ON employees TO analyst_role;
GRANT SELECT(title, priority, due_date) ON tasks TO analyst_role;

REVOKE ALL PRIVILEGES ON TABLE task_comments FROM data_entry_user;
GRANT SELECT, INSERT ON TABLE task_comments TO data_entry_user;

CREATE TABLE category_lookup (
    id SERIAL PRIMARY KEY,
    category_name VARCHAR(50)
);

INSERT INTO category_lookup (category_name) VALUES ('Urgent'), ('Normal'), ('Low'), ('Backlog'), ('Archived');

ALTER TABLE tasks ADD COLUMN category_id INTEGER REFERENCES category_lookup(id);

UPDATE tasks SET category_id = 1 WHERE priority = 1;
UPDATE tasks SET category_id = 2 WHERE priority = 2;
UPDATE tasks SET category_id = 3 WHERE priority = 3;
UPDATE tasks SET category_id = 4 WHERE priority = 4;

ALTER TABLE employees RENAME COLUMN office_building TO work_location;
ALTER TABLE tasks RENAME COLUMN title TO task_name;
ALTER TABLE projects RENAME COLUMN description TO project_summary;

ALTER TABLE employees ALTER COLUMN phone_number SET DEFAULT '000-0000';
ALTER TABLE tasks ALTER COLUMN actual_hours SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 3;