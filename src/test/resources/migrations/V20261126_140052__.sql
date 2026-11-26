DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    status VARCHAR(50),
    description TEXT
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(id),
    priority INTEGER,
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;

INSERT INTO departments (name, code, location, budget) VALUES ('Engineering', 'ENG', 'Building A', 500000.00);
INSERT INTO departments (name, code, location, budget) VALUES ('Marketing', 'MKT', 'Building B', 200000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 85000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 92000.00);
INSERT INTO projects (project_name, start_date, manager_id, status) VALUES ('Cloud Migration', '2023-01-01', 1, 'In Progress');
INSERT INTO project_tasks (project_id, title, assigned_to, priority) VALUES (1, 'Database Setup', 2, 1);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(id);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;

CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_project_mgr ON projects(manager_id);
CREATE INDEX idx_task_proj ON project_tasks(project_id);
CREATE INDEX idx_task_emp ON project_tasks(assigned_to);

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Brown', 'alice.b@corp.com', 2, 75000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Wilson', 'bob.w@corp.com', 1, 68000.00);
INSERT INTO projects (project_name, start_date, manager_id, status) VALUES ('Mobile App', '2023-05-15', 2, 'Planning');
INSERT INTO project_tasks (project_id, title, assigned_to, priority, estimated_hours) VALUES (2, 'UI Design', 3, 2, 40);
INSERT INTO project_tasks (project_id, title, assigned_to, priority, estimated_hours) VALUES (1, 'Security Audit', 4, 1, 80);

ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE project_tasks ALTER COLUMN completed SET DEFAULT FALSE;

INSERT INTO project_tasks (project_id, title, assigned_to, priority, estimated_hours) VALUES (2, 'API Integration', 4, 3, 120);
INSERT INTO project_tasks (project_id, title, assigned_to, priority, estimated_hours) VALUES (1, 'Load Testing', 2, 2, 60);

ALTER TABLE employees RENAME COLUMN first_name TO fname;
ALTER TABLE employees RENAME COLUMN last_name TO lname;
ALTER TABLE departments RENAME COLUMN name TO dept_name;

UPDATE departments SET budget = budget * 1.1 WHERE dept_name = 'Engineering';
UPDATE employees SET salary = salary + 5000 WHERE department_id = 1;

INSERT INTO project_tasks (project_id, title, assigned_to, priority, estimated_hours) VALUES (2, 'QA Testing', 3, 1, 30);
INSERT INTO project_tasks (project_id, title, assigned_to, priority, estimated_hours) VALUES (1, 'Deployment', 2, 1, 10);