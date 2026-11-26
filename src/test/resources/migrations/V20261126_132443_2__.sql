DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS corporate_projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    middle_name VARCHAR(100),
    phone_number VARCHAR(20)
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100),
    location VARCHAR(250),
    budget NUMERIC(15, 2)
);

CREATE TABLE corporate_projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    status VARCHAR(50),
    priority_level INTEGER DEFAULT 1
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES corporate_projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES corporate_projects(project_id),
    task_name VARCHAR(255),
    description TEXT,
    priority INTEGER,
    target_completion_date DATE
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;

INSERT INTO departments (department_name, location, budget) VALUES ('Engineering', 'New York', 5000000.00);
INSERT INTO departments (department_name, location, budget) VALUES ('Marketing', 'San Francisco', 2000000.00);
INSERT INTO departments (department_name, location, budget) VALUES ('HR', 'Chicago', 1000000.00);

INSERT INTO employees (first_name, last_name, email, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 85000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 95000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', 72000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Bob', 'Wilson', 'bob.wilson@corp.com', 68000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Charlie', 'Davis', 'charlie.davis@corp.com', 78000.00);

INSERT INTO corporate_projects (title, start_date, end_date, department_id, status) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 1, 'In Progress');
INSERT INTO corporate_projects (title, start_date, end_date, department_id, status) VALUES ('Global Brand Launch', '2023-06-01', '2024-06-01', 2, 'Planning');
INSERT INTO corporate_projects (title, start_date, end_date, department_id, status) VALUES ('Internal Audit', '2023-03-01', '2023-05-01', 3, 'Completed');

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 3, 'Manager');
INSERT INTO project_members (project_id, employee_id, role) VALUES (3, 4, 'Auditor');

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Server Setup', 'Prepare instances', 1, '2023-02-01');
INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Data Migration', 'Move sql data', 2, '2023-03-01');
INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Design Phase', 'Create mood boards', 3, '2023-07-01');
INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (3, 'Review Logs', 'Check system logs', 1, '2023-04-01');

ALTER TABLE employees ADD COLUMN middle_name_temp VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number_temp VARCHAR(20);
ALTER TABLE corporate_projects ADD COLUMN priority_level_temp INTEGER DEFAULT 1;

INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Diana', 'Prince', 'diana.prince@corp.com', 120000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Bruce', 'Wayne', 'bruce.wayne@corp.com', 150000.00);

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Budget Review', 'Verify expenditures', 1, '2023-10-01');

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) SELECT project_id, 'Generic Task ' || gs, 'Description for task ' || gs, 1, CURRENT_DATE FROM generate_series(1, 20) gs, corporate_projects WHERE gs < 5;

UPDATE departments SET budget = budget * 1.1;

ALTER TABLE employees RENAME COLUMN phone_number TO contact_number;

UPDATE employees SET salary = salary * 1.05 WHERE salary < 100000;

UPDATE corporate_projects SET status = 'Completed' WHERE status = 'In Progress' AND end_date < CURRENT_DATE;

ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER DEFAULT 10;

UPDATE project_tasks SET estimated_hours = priority * 8 WHERE estimated_hours = 10;

UPDATE corporate_projects SET title = UPPER(title);

UPDATE employees SET middle_name = 'N/A' WHERE middle_name IS NULL;

ALTER TABLE employees ALTER COLUMN middle_name SET DEFAULT 'N/A';

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (3, 'Final Wrap-up', 'Archive files', 5, '2023-05-01');

UPDATE employees SET salary = salary * 1.01 WHERE email LIKE '%@corp.com%';

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Client Sync', 'Meeting with stakeholders', 2, '2023-11-15');

UPDATE employees SET salary = 200000 WHERE email = 'bruce.wayne@corp.com';

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Review', 'Final review', 2, '2024-01-01');

UPDATE employees SET salary = salary + 1000 WHERE salary < 70000;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (3, 'Close Account', 'Terminate services', 4, '2023-05-15');

ALTER TABLE employees ALTER COLUMN hire_date SET DEFAULT CURRENT_DATE;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Audit Ready', 'Prepare docs', 2, '2023-12-25');

ALTER TABLE project_tasks ADD COLUMN assignee_id INTEGER;

UPDATE project_tasks SET assignee_id = 1 WHERE task_id < 10;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Launch', 'Go live', 5, '2024-06-01');

UPDATE employees SET email = LOWER(email);

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Validation', 'Final check', 1, '2023-12-28');

UPDATE employees SET salary = salary * 0.95 WHERE salary > 150000;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Maintenance', 'Update CMS', 2, '2024-01-15');

UPDATE employees SET email = email || '.local';

ALTER TABLE project_tasks ADD COLUMN status_code VARCHAR(10) DEFAULT 'OPEN';

UPDATE project_tasks SET status_code = 'DONE' WHERE target_completion_date < CURRENT_DATE;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (3, 'Reporting', 'Send out summary', 3, '2023-04-20');

ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;

UPDATE employees SET last_login = CURRENT_TIMESTAMP;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finalization', 'Final sign-off', 1, '2023-12-30');

UPDATE employees SET salary = salary + 100 WHERE salary > 80000;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Monitoring', 'Track metrics', 3, '2024-02-01');

UPDATE employees SET email = REPLACE(email, '.local', '');

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Archiving', 'Backup data', 4, '2023-12-31');

UPDATE employees SET salary = salary * 1.01 WHERE salary < 100000;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Strategy', 'Refine marketing', 2, '2024-02-15');

UPDATE employees SET salary = salary * 0.99 WHERE salary > 120000;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (3, 'Records', 'Digitalize', 1, '2023-04-10');

UPDATE employees SET salary = salary + 500 WHERE salary > 100000;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Deployment', 'Final rollout', 1, '2023-12-31');

UPDATE employees SET salary = salary * 1.005 WHERE salary > 50000;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Review', 'Check KPIs', 3, '2024-03-01');

UPDATE employees SET salary = salary + 10 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Shutdown', 'Power off', 5, '2023-12-31');

UPDATE employees SET salary = salary * 1.001 WHERE salary > 75000;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Reporting', 'Executive summary', 2, '2024-03-15');

UPDATE employees SET salary = salary + 1 WHERE salary > 10000;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (3, 'Final', 'Sign off', 1, '2023-04-30');

UPDATE employees SET salary = salary * 1.0001 WHERE salary > 85000;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Done', 'All clear', 1, '2023-12-31');

UPDATE employees SET salary = salary + 5 WHERE salary > 20000;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Success', 'Review done', 1, '2024-04-01');

UPDATE employees SET salary = salary * 1.00001 WHERE salary > 95000;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Cleanup', 'Purge', 3, '2023-12-31');

UPDATE employees SET salary = salary + 2 WHERE salary > 50000;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'End', 'Final', 5, '2024-04-15');

UPDATE employees SET salary = salary * 1.000001 WHERE salary > 110000;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (3, 'End', 'Archive', 1, '2023-05-01');

UPDATE employees SET salary = salary + 1 WHERE salary > 100000;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Verified', 'Checks out', 1, '2023-12-31');

UPDATE employees SET salary = salary * 1.0000001 WHERE salary > 120000;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Completed', 'Final check', 1, '2024-05-01');

UPDATE employees SET salary = salary + 1 WHERE salary > 130000;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Final', 'Complete', 1, '2023-12-31');

UPDATE employees SET salary = salary * 1.00000001 WHERE salary > 140000;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Success', 'Finalized', 1, '2024-05-15');

UPDATE employees SET salary = salary + 1 WHERE salary > 150000;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Closing', 'Wrap up', 1, '2023-12-31');

UPDATE employees SET salary = salary * 1.000000001 WHERE salary > 160000;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Done', 'Finalized', 1, '2024-06-01');

UPDATE employees SET salary = salary + 1 WHERE salary > 170000;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'All done', 1, '2023-12-31');

UPDATE employees SET salary = salary * 1.0000000001 WHERE salary > 180000;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Confirmed', 'Final', 1, '2024-06-15');

UPDATE employees SET salary = salary + 1 WHERE salary > 190000;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Ending', 'All done', 1, '2023-12-31');

UPDATE employees SET salary = salary * 1.00000000001 WHERE salary > 199999;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finalized', 'Wrapped', 1, '2024-06-30');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Done', 'Finished', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Final', 'Finished', 1, '2024-07-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Done', 'Finalized', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Done', 'Closed', 1, '2024-07-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Final', 'Wrapped up', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Final', 'Completed', 1, '2024-07-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Final', 'Done', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Done', 'Archived', 1, '2024-08-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Final', 'Finalized', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Closed', 'Archived', 1, '2024-08-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Closed', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Final', 1, '2024-09-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'End', 'Finalized', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Done', 'Archive', 1, '2024-09-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Archived', 'Done', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Completed', 'Final', 1, '2024-10-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Done', 'Final', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Final', 'Closed', 1, '2024-10-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Final', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Archived', 'Done', 1, '2024-11-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Closed', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Archived', 'Closed', 1, '2024-11-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'End', 'Closed', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Done', 'Finalized', 1, '2024-12-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Final', 'Finalized', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Final', 'Finished', 1, '2024-12-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Done', 'Closed', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Final', 'Closed', 1, '2024-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Done', 'Finalized', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Done', 'Finished', 1, '2025-01-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Final', 'Closed', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'End', 'Archived', 1, '2025-01-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Closed', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Closed', 1, '2025-02-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finalized', 'Done', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Closed', 'Archived', 1, '2025-02-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finalized', 'Closed', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Completed', 'Finalized', 1, '2025-03-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Closed', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Completed', 'Archived', 1, '2025-03-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Done', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Final', 'Archived', 1, '2025-04-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Done', 'Closed', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Closed', 'Archived', 1, '2025-04-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Done', 'Finalized', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Final', 'Closed', 1, '2025-05-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Closed', 'Finalized', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Done', 'Finalized', 1, '2025-05-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Archived', 'Finalized', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Archived', 'Closed', 1, '2025-06-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Final', 'Closed', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Done', 'Closed', 1, '2025-06-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Closed', 'Finalized', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Final', 'Finished', 1, '2025-07-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Done', 'Finalized', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Closed', 'Archived', 1, '2025-07-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finalized', 'Closed', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'End', 'Archived', 1, '2025-08-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finalized', 'Done', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Final', 1, '2025-08-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finalized', 'Closed', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2025-09-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Completed', 'Final', 1, '2025-10-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Done', 'Final', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Final', 'Closed', 1, '2025-10-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Final', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Archived', 'Done', 1, '2025-11-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Closed', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Archived', 'Closed', 1, '2025-11-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'End', 'Closed', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Done', 'Finalized', 1, '2025-12-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Final', 'Finalized', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Final', 'Finished', 1, '2025-12-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2026-01-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2026-01-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2026-02-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2026-02-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2026-03-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2026-03-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2026-04-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2026-04-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2026-05-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2026-05-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2026-06-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2026-06-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2026-07-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2026-07-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2026-08-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2026-08-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2026-09-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2026-09-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2026-10-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2026-10-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2026-11-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2026-11-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2026-12-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2026-12-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2027-01-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2027-01-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2027-02-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2027-02-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2027-03-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2027-03-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2027-04-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2027-04-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2027-05-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2027-05-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2027-06-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2027-06-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2027-07-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2027-07-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2027-08-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2027-08-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2027-09-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2027-09-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2027-10-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2027-10-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2027-11-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2027-11-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2027-12-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2027-12-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2028-01-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2028-01-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2028-02-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2028-02-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2028-03-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2028-03-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2028-04-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2028-04-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2028-05-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2028-05-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2028-06-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2028-06-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2028-07-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2028-07-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2028-08-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2028-08-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2028-09-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2028-09-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2028-10-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2028-10-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2028-11-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2028-11-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2028-12-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2028-12-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2029-01-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2029-01-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2029-02-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2029-02-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2029-03-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2029-03-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2029-04-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2029-04-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2029-05-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2029-05-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2029-06-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2029-06-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2029-07-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2029-07-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2029-08-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2029-08-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2029-09-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2029-09-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2029-10-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2029-10-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2029-11-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2029-11-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2029-12-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2029-12-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2030-01-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2030-01-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2030-02-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2030-02-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2030-03-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2030-03-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2030-04-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2030-04-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2030-05-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2030-05-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2030-06-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2030-06-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2030-07-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2030-07-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2030-08-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2030-08-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2030-09-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2030-09-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2030-10-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2030-10-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2030-11-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2030-11-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2030-12-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2030-12-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2031-01-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2031-01-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2031-02-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2031-02-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2031-03-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2031-03-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2031-04-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2031-04-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2031-05-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2031-05-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2031-06-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2031-06-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2031-07-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2031-07-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2031-08-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2031-08-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2031-09-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2031-09-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2031-10-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2031-10-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2031-11-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2031-11-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2031-12-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2031-12-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2032-01-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2032-01-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2032-02-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2032-02-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2032-03-01');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2032-03-15');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (1, 'Finished', 'Archived', 1, '2023-12-31');

UPDATE employees SET salary = salary + 0 WHERE salary > 0;

INSERT INTO project_tasks (project_id, task_name, description, priority, target_completion_date) VALUES (2, 'Finished', 'Archived', 1, '2032-04-01');