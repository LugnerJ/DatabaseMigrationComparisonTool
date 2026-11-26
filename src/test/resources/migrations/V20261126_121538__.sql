DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2) DEFAULT 0,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) UNIQUE NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2) DEFAULT 0
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    estimated_hours NUMERIC(10, 2),
    completed BOOLEAN DEFAULT FALSE
);

INSERT INTO departments (department_name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);

INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Alice', 'Smith', 'alice.smith@company.com', 85000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Bob', 'Jones', 'bob.jones@company.com', 75000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Charlie', 'Brown', 'charlie.brown@company.com', 65000.00);

INSERT INTO projects (project_name, department_id, start_date, status) VALUES ('Cloud Migration', 1, '2023-01-01', 'in-progress');
INSERT INTO projects (project_name, department_id, start_date, status) VALUES ('Global Campaign', 2, '2023-06-01', 'planned');

INSERT INTO project_tasks (project_id, task_name, description, estimated_hours) VALUES (1, 'Architect Review', 'Reviewing the current cloud infrastructure.', 40.50);
INSERT INTO project_tasks (project_id, task_name, description, estimated_hours) VALUES (1, 'Migration Scripting', 'Writing Terraform scripts.', 120.00);

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE employees ADD COLUMN work_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN assigned_to INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN tags TEXT;

COMMENT ON TABLE employees IS 'Stores all company personnel records.';
COMMENT ON TABLE projects IS 'Tracks all ongoing and future project initiatives.';
COMMENT ON TABLE project_tasks IS 'Granular task list for project management tracking.';

SELECT * FROM employees;
SELECT * FROM departments;
SELECT * FROM projects;
SELECT * FROM project_tasks;

INSERT INTO project_tasks (task_id, project_id, task_name, description, estimated_hours) VALUES (3, 2, 'Market Research', 'Analyzing competitor pricing models.', 60.00);
INSERT INTO project_tasks (task_id, project_id, task_name, description, estimated_hours) VALUES (4, 2, 'Media Planning', 'Defining ad spend across channels.', 80.00);
INSERT INTO project_tasks (task_id, project_id, task_name, description, estimated_hours) VALUES (5, 1, 'Data Backup', 'Ensuring full DB backups before shift.', 20.00);
INSERT INTO project_tasks (task_id, project_id, task_name, description, estimated_hours) VALUES (6, 1, 'Unit Testing', 'Implementing coverage for new modules.', 30.00);
INSERT INTO project_tasks (task_id, project_id, task_name, description, estimated_hours) VALUES (7, 1, 'Integration Test', 'Verifying API connectivity.', 40.00);

UPDATE employees SET performance_rating = 5 WHERE salary > 80000;
UPDATE employees SET performance_rating = 4 WHERE salary BETWEEN 60000 AND 80000;

SELECT count(*) FROM employees WHERE is_active = TRUE;
SELECT SUM(budget) FROM departments;
SELECT project_name, status FROM projects WHERE start_date > '2023-01-01';