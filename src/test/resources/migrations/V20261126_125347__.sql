DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    hire_date DATE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, emp_id)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(emp_id),
    deadline DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'New York', 5000000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'HR', 'Chicago', 1000000);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, 90000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, 85000);

INSERT INTO projects (project_id, project_name, status, manager_id) VALUES (500, 'Cloud Migration', 'In Progress', 101);

INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, deadline) VALUES (1001, 500, 'Setup Infrastructure', 102, '2024-12-31');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN priority INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;

UPDATE departments SET internal_code = 'ENG_01' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'HR_01' WHERE dept_id = 2;
UPDATE employees SET active = TRUE WHERE emp_id IN (101, 102);
UPDATE projects SET priority = 2 WHERE project_id = 500;
UPDATE project_tasks SET estimated_hours = 40 WHERE task_id = 1001;

INSERT INTO project_members (project_id, emp_id, role) VALUES (500, 101, 'Lead');
INSERT INTO project_members (project_id, emp_id, role) VALUES (500, 102, 'Developer');

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    action VARCHAR(50),
    performed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO audit_logs (table_name, action) VALUES ('departments', 'CREATE');
INSERT INTO audit_logs (table_name, action) VALUES ('employees', 'CREATE');
INSERT INTO audit_logs (table_name, action) VALUES ('projects', 'CREATE');
INSERT INTO audit_logs (table_name, action) VALUES ('project_tasks', 'CREATE');

INSERT INTO departments (dept_id, dept_name, location, budget, internal_code) VALUES (3, 'Sales', 'SF', 2000000, 'SAL_01');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, active) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 3, 75000, TRUE);
INSERT INTO projects (project_id, project_name, status, manager_id, priority) VALUES (501, 'Market Research', 'Planned', 103, 3);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, deadline, estimated_hours) VALUES (1002, 501, 'Gather Data', 103, '2025-01-15', 20);

ALTER TABLE employees ALTER COLUMN salary SET DATA TYPE BIGINT;
ALTER TABLE departments ALTER COLUMN budget SET DATA TYPE BIGINT;
ALTER TABLE project_tasks ALTER COLUMN task_name SET DATA TYPE VARCHAR(500);

INSERT INTO audit_logs (table_name, action) VALUES ('departments', 'UPDATE');
INSERT INTO audit_logs (table_name, action) VALUES ('employees', 'UPDATE');
INSERT INTO audit_logs (table_name, action) VALUES ('projects', 'UPDATE');
INSERT INTO audit_logs (table_name, action) VALUES ('project_tasks', 'UPDATE');

COMMIT;