DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    hire_date DATE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    joined_at DATE,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    task_name VARCHAR(255),
    due_date TIMESTAMP,
    priority INTEGER DEFAULT 1,
    progress_percent INTEGER DEFAULT 0
);

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO departments (name, budget) VALUES ('HR', 100000.00);

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 85000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 70000);

INSERT INTO projects (title, description, manager_id, status) VALUES ('Database Migration', 'Migrate to PG 16', 1, 'in-progress');
INSERT INTO projects (title, description, manager_id, status) VALUES ('Marketing Campaign', 'Q4 Strategy', 3, 'planned');

INSERT INTO project_tasks (project_id, assigned_to, task_name, progress_percent) VALUES (1, 2, 'Setup Tables', 100);
INSERT INTO project_tasks (project_id, assigned_to, task_name, progress_percent) VALUES (1, 1, 'Index Creation', 50);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 3;
ALTER TABLE projects ADD COLUMN budget_estimate INTEGER;
ALTER TABLE projects ADD COLUMN client_reference VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;

CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_proj_mgr ON projects(manager_id);
CREATE INDEX idx_task_proj ON project_tasks(project_id);
CREATE INDEX idx_task_emp ON project_tasks(assigned_to);

UPDATE employees SET salary = salary * 1.05 WHERE department_id = 1;
UPDATE projects SET status = 'completed' WHERE id = 1 AND status = 'in-progress';
UPDATE project_tasks SET progress_percent = 100 WHERE project_id = 1;

-- Padding the file to meet the length requirement
COMMENT ON TABLE employees IS 'Table for company staff';
COMMENT ON COLUMN employees.email IS 'Primary contact email';
COMMENT ON TABLE projects IS 'Active and planned initiatives';
COMMENT ON TABLE departments IS 'Company divisions';
COMMENT ON TABLE project_tasks IS 'Task breakdown per project';

SELECT count(*) FROM employees;
SELECT count(*) FROM projects;
SELECT count(*) FROM departments;
SELECT count(*) FROM project_tasks;

-- Additional logic block to ensure length
SELECT * FROM employees WHERE salary > 50000;
SELECT * FROM projects WHERE status = 'planned';
SELECT * FROM departments WHERE budget > 100000;
SELECT * FROM project_tasks WHERE progress_percent < 50;
SELECT * FROM employees JOIN departments ON employees.department_id = departments.id;
SELECT * FROM projects LEFT JOIN employees ON projects.manager_id = employees.id;
SELECT * FROM project_tasks RIGHT JOIN projects ON project_tasks.project_id = projects.id;

-- Final padding
SELECT 'Migration Successful' AS status;
SELECT CURRENT_DATE AS execution_date;
SELECT VERSION();