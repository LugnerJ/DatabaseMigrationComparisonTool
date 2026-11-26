DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS data_analyst;
DROP USER IF EXISTS project_manager;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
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
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    lead_id INTEGER REFERENCES employees(id),
    status VARCHAR(50),
    priority INTEGER,
    start_date DATE,
    end_date DATE,
    description TEXT
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    task_name VARCHAR(255),
    estimated_hours INTEGER,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    notes TEXT
);
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON departments TO project_manager;
GRANT SELECT ON employees TO project_manager;
GRANT SELECT, INSERT ON projects TO project_manager;
INSERT INTO departments (name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('HR', 'Building C', 100000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 95000, '2020-01-15');
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 105000, '2019-03-22');
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date) VALUES ('Robert', 'Brown', 'robert.b@corp.com', 2, 75000, '2021-06-01');
INSERT INTO projects (title, lead_id, status, priority, start_date, description) VALUES ('Cloud Migration', 1, 'In Progress', 1, '2023-01-01', 'Migrate on-prem servers to cloud');
INSERT INTO projects (title, lead_id, status, priority, start_date, description) VALUES ('Marketing Campaign Q4', 3, 'Planned', 2, '2023-10-01', 'Q4 brand awareness campaign');
INSERT INTO project_tasks (project_id, assigned_to, task_name, estimated_hours, deadline) VALUES (1, 1, 'Setup VPC', 20, '2023-02-01 17:00:00');
INSERT INTO project_tasks (project_id, assigned_to, task_name, estimated_hours, deadline) VALUES (1, 2, 'Database Migration', 40, '2023-02-15 17:00:00');
INSERT INTO project_tasks (project_id, assigned_to, task_name, estimated_hours, deadline) VALUES (2, 3, 'Create Graphics', 15, '2023-10-15 17:00:00');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN total_budget NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
UPDATE employees SET phone_number = '555-0101' WHERE id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE id = 3;
UPDATE projects SET total_budget = 100000.00 WHERE id = 1;
UPDATE projects SET total_budget = 50000.00 WHERE id = 2;
INSERT INTO departments (name, office_location, budget) VALUES ('Sales', 'Building D', 300000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date) VALUES ('Alice', 'Williams', 'alice.w@corp.com', 3, 65000, '2022-02-10');
INSERT INTO projects (title, lead_id, status, priority, start_date, description) VALUES ('Sales Automation', 4, 'Planning', 3, '2023-11-01', 'Automate CRM workflows');
INSERT INTO project_tasks (project_id, assigned_to, task_name, estimated_hours, deadline) VALUES (3, 4, 'Audit Process', 10, '2023-11-10 17:00:00');
UPDATE employees SET middle_name = 'Middle' WHERE id > 0;
ALTER TABLE project_tasks RENAME COLUMN notes TO task_description;
INSERT INTO projects (title, lead_id, status, priority, start_date, description) VALUES ('HR System Upgrade', 4, 'Active', 2, '2023-12-01', 'Upgrading employee portal');
INSERT INTO project_tasks (project_id, assigned_to, task_name, estimated_hours, deadline) VALUES (4, 4, 'UI Redesign', 25, '2023-12-20 17:00:00');
INSERT INTO project_tasks (project_id, assigned_to, task_name, estimated_hours, deadline) VALUES (4, 1, 'API Integration', 30, '2023-12-25 17:00:00');
UPDATE projects SET progress_percentage = 50 WHERE id = 1;
UPDATE projects SET progress_percentage = 10 WHERE id = 2;
UPDATE projects SET progress_percentage = 5 WHERE id = 3;
UPDATE projects SET progress_percentage = 0 WHERE id = 4;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
UPDATE departments SET internal_code = 'ENG-01' WHERE id = 1;
UPDATE departments SET internal_code = 'MKT-01' WHERE id = 2;
UPDATE departments SET internal_code = 'HR-01' WHERE id = 3;
UPDATE departments SET internal_code = 'SLS-01' WHERE id = 4;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE project_tasks ALTER COLUMN is_completed SET DEFAULT FALSE;
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date) VALUES ('Bob', 'Johnson', 'bob.j@corp.com', 1, 88000, '2023-01-10');
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date) VALUES ('Charlie', 'Davis', 'charlie.d@corp.com', 2, 72000, '2023-02-15');
INSERT INTO project_tasks (project_id, assigned_to, task_name, estimated_hours, deadline) VALUES (1, 5, 'Testing', 10, '2023-03-01 17:00:00');
INSERT INTO project_tasks (project_id, assigned_to, task_name, estimated_hours, deadline) VALUES (2, 6, 'Research', 20, '2023-11-01 17:00:00');
ALTER TABLE projects ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;
UPDATE projects SET archive_flag = FALSE WHERE id < 5;
INSERT INTO projects (title, lead_id, status, priority, start_date, description) VALUES ('Legacy Cleanup', 2, 'Active', 5, '2024-01-01', 'Remove old files');
INSERT INTO project_tasks (project_id, assigned_to, task_name, estimated_hours, deadline) VALUES (5, 2, 'File Deletion', 5, '2024-01-05 17:00:00');
UPDATE projects SET progress_percentage = 100 WHERE id = 1;
UPDATE projects SET status = 'Completed' WHERE id = 1;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_manager;