DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10) DEFAULT 'HQ',
    budget_allocation INTEGER DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary_grade INTEGER DEFAULT 1,
    department_id INTEGER
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    priority_level INTEGER DEFAULT 5,
    is_active BOOLEAN DEFAULT TRUE,
    manager_id INTEGER
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200) NOT NULL,
    estimated_hours INTEGER DEFAULT 0,
    actual_hours INTEGER DEFAULT 0,
    status_code VARCHAR(20) DEFAULT 'PENDING'
);

INSERT INTO departments (department_name, budget_allocation) VALUES ('Engineering', 500000);
INSERT INTO departments (department_name, budget_allocation) VALUES ('Human Resources', 150000);
INSERT INTO departments (department_name, budget_allocation) VALUES ('Operations', 300000);

INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Alice', 'Smith', 'alice@company.com', 1);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Bob', 'Jones', 'bob@company.com', 1);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Charlie', 'Brown', 'charlie@company.com', 3);

INSERT INTO projects (project_name, start_date, manager_id) VALUES ('Cloud Migration', '2023-01-01', 1);
INSERT INTO projects (project_name, start_date, manager_id) VALUES ('Security Audit', '2023-06-01', 2);

INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Refactor DB', 40);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'UI Redesign', 60);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (2, 'Access Review', 20);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT ON employees TO project_manager_user;

GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_user;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN priority_rank INTEGER DEFAULT 1;

UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE employee_id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE employee_id = 3;

UPDATE projects SET progress_percentage = 25 WHERE project_id = 1;
UPDATE projects SET progress_percentage = 10 WHERE project_id = 2;

UPDATE project_tasks SET priority_rank = 1 WHERE task_id = 1;
UPDATE project_tasks SET priority_rank = 2 WHERE task_id = 2;
UPDATE project_tasks SET priority_rank = 1 WHERE task_id = 3;

INSERT INTO project_members (project_id, employee_id, role_description) VALUES (1, 1, 'Tech Lead');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (2, 3, 'Security Lead');

ALTER TABLE departments ALTER COLUMN budget_allocation SET DEFAULT 10000;
ALTER TABLE projects ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE project_tasks ALTER COLUMN status_code SET DEFAULT 'OPEN';

INSERT INTO departments (department_name, budget_allocation) VALUES ('Legal', 50000);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('David', 'Wilson', 'david@company.com', 4);
INSERT INTO projects (project_name, start_date, manager_id) VALUES ('Contract Review', '2024-01-01', 4);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (3, 'Review NDA', 10);

-- Finalizing infrastructure setup logs
CREATE TABLE migration_logs (log_id SERIAL PRIMARY KEY, log_message TEXT, log_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP);
INSERT INTO migration_logs (log_message) VALUES ('Tables created successfully.');
INSERT INTO migration_logs (log_message) VALUES ('Users created successfully.');
INSERT INTO migration_logs (log_message) VALUES ('Permissions granted successfully.');
INSERT INTO migration_logs (log_message) VALUES ('Initial data seeded successfully.');
INSERT INTO migration_logs (log_message) VALUES ('Migration completed.');