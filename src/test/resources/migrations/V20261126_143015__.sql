DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget_allocated NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(100)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id),
    deadline TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_body TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    assigned_date DATE,
    notes TEXT
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'HR', 'Building B', 100000.00, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (101, 'John', 'Doe', 'john.doe@corp.com', 1, '2022-01-10', 95000, TRUE);
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', 1, '2022-02-15', 98000, TRUE);
INSERT INTO projects VALUES (501, 'Migration Alpha', '2023-01-01', '2023-12-31', 101, 'Active');
INSERT INTO tasks (project_id, title, description, priority, assigned_to, deadline) VALUES (501, 'Setup DB', 'Initialize schema', 1, 102, '2023-02-01 12:00:00');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (1, 101, 'Starting phase one');
INSERT INTO project_assignments (project_id, emp_id, assigned_date, notes) VALUES (501, 102, '2023-01-05', 'Lead developer');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE projects ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE departments ADD COLUMN internal_code CHAR(5);
ALTER TABLE departments ADD COLUMN head_manager_id INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE project_members ALTER COLUMN role SET DEFAULT 'Contributor';
ALTER TABLE task_comments ALTER COLUMN posted_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ALTER COLUMN assigned_date SET DEFAULT CURRENT_DATE;

INSERT INTO departments (dept_id, dept_name, location, budget_allocated, internal_code) VALUES (3, 'Sales', 'Building C', 200000.00, 'SLS01');
INSERT INTO departments (dept_id, dept_name, location, budget_allocated, internal_code) VALUES (4, 'Marketing', 'Building D', 150000.00, 'MKT01');
INSERT INTO departments (dept_id, dept_name, location, budget_allocated, internal_code) VALUES (5, 'Operations', 'Building E', 300000.00, 'OPS01');

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, phone_number, office_room) VALUES (103, 'Alice', 'Brown', 'alice@corp.com', 2, '2021-05-20', 70000, '555-0101', 'B101');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, phone_number, office_room) VALUES (104, 'Bob', 'White', 'bob@corp.com', 3, '2020-08-12', 75000, '555-0102', 'C202');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, phone_number, office_room) VALUES (105, 'Charlie', 'Green', 'charlie@corp.com', 4, '2023-03-01', 65000, '555-0103', 'D303');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, phone_number, office_room) VALUES (106, 'David', 'Black', 'david@corp.com', 5, '2019-11-11', 85000, '555-0104', 'E404');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, phone_number, office_room) VALUES (107, 'Eve', 'Grey', 'eve@corp.com', 1, '2023-06-15', 92000, '555-0105', 'A105');

INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, status, budget_limit, priority_level) VALUES (502, 'Beta Launch', '2023-05-01', '2024-05-01', 103, 'Pending', 50000.00, 'High');
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, status, budget_limit, priority_level) VALUES (503, 'Gamma Data', '2023-06-01', '2024-06-01', 104, 'Active', 75000.00, 'Medium');
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, status, budget_limit, priority_level) VALUES (504, 'Delta Infra', '2023-07-01', '2025-07-01', 106, 'Active', 100000.00, 'Low');

INSERT INTO tasks (project_id, title, description, priority, assigned_to, deadline, estimated_hours) VALUES (502, 'Market Analysis', 'Research competitors', 2, 105, '2023-08-01 09:00:00', 40);
INSERT INTO tasks (project_id, title, description, priority, assigned_to, deadline, estimated_hours) VALUES (503, 'Database Migration', 'Migrate schemas', 1, 107, '2023-09-01 09:00:00', 80);
INSERT INTO tasks (project_id, title, description, priority, assigned_to, deadline, estimated_hours) VALUES (504, 'Server Patching', 'Update all nodes', 3, 107, '2023-10-01 09:00:00', 20);

INSERT INTO project_members (project_id, emp_id, role) VALUES (502, 105, 'MarketingLead');
INSERT INTO project_members (project_id, emp_id, role) VALUES (503, 107, 'BackendDev');
INSERT INTO project_members (project_id, emp_id, role) VALUES (504, 107, 'SystemAdmin');

INSERT INTO task_comments (task_id, author_id, comment_body, visibility_level) VALUES (2, 105, 'Research started', 'Public');
INSERT INTO task_comments (task_id, author_id, comment_body, visibility_level) VALUES (3, 107, 'Schema backup done', 'Private');
INSERT INTO task_comments (task_id, author_id, comment_body, visibility_level) VALUES (4, 107, 'Patching in progress', 'Public');

INSERT INTO project_assignments (project_id, emp_id, assigned_date, notes) VALUES (502, 105, '2023-05-05', 'Marketing focus');
INSERT INTO project_assignments (project_id, emp_id, assigned_date, notes) VALUES (503, 107, '2023-06-05', 'Database focus');
INSERT INTO project_assignments (project_id, emp_id, assigned_date, notes) VALUES (504, 107, '2023-07-05', 'Infrastructure focus');