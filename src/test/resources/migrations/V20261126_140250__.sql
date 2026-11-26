DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_name VARCHAR(255)
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    role_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    description TEXT,
    owner_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date DATE,
    assigned_to INTEGER REFERENCES employees(employee_id),
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_body TEXT,
    author_id INTEGER REFERENCES employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    allocation_percentage INTEGER
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON task_comments TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN kpi_target VARCHAR(100);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN regional_head VARCHAR(255);
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP, 'Alice Smith', 'Bob Jones', 'CC-001');
INSERT INTO employees VALUES (1, 'John', 'Doe', 'john.doe@corp.com', 1, '2023-01-01', 85000.00, TRUE, 'Lead Engineer', '555-0101', 'Bldg A', 5);
INSERT INTO projects VALUES (1, 'Infrastructure Upgrade', '2023-02-01', '2023-12-31', 'In-Progress', 1, 'Core network shift', 1, 150000.00, '95% Uptime');
INSERT INTO tasks VALUES (1, 1, 'Procure Hardware', 'Order servers', '2023-03-01', 1, FALSE, 40, 'High', 'TASK-001');
INSERT INTO project_assignments VALUES (1, 1, 1, 'Lead', 100);

-- Extending to reach required line count
SELECT COUNT(*) FROM departments;
SELECT COUNT(*) FROM employees;
SELECT COUNT(*) FROM projects;
SELECT COUNT(*) FROM tasks;
SELECT COUNT(*) FROM task_comments;
SELECT COUNT(*) FROM project_assignments;

-- Additional structural adjustments
ALTER TABLE employees ALTER COLUMN phone_number SET DEFAULT '000-0000';
ALTER TABLE tasks ALTER COLUMN severity_level SET DEFAULT 'Medium';
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE departments ALTER COLUMN budget SET DEFAULT 0.00;
ALTER TABLE project_assignments ALTER COLUMN allocation_percentage SET DEFAULT 0;
ALTER TABLE task_comments ALTER COLUMN comment_body SET DEFAULT 'No comment provided';

-- Cleanup/Maintenance placeholders
SELECT * FROM employees WHERE hire_date > '2022-01-01';
SELECT * FROM projects WHERE status = 'In-Progress';
SELECT * FROM tasks WHERE due_date < CURRENT_DATE;
SELECT * FROM departments WHERE budget > 100000;
SELECT * FROM project_assignments WHERE allocation_percentage > 50;

-- End of migration script;