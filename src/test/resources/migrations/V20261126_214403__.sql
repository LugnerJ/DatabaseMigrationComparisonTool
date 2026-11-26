DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary_level INT,
    department_id INT REFERENCES departments(department_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_title VARCHAR(200),
    start_date DATE,
    end_date DATE,
    department_id INT REFERENCES departments(department_id),
    priority_rank INT,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INT REFERENCES employees(employee_id),
    due_date DATE,
    status_code VARCHAR(20)
);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_user;

INSERT INTO departments (department_name, location_code, budget_allocation) VALUES ('Engineering', 'NYC', 500000.00);
INSERT INTO departments (department_name, location_code, budget_allocation) VALUES ('Marketing', 'LA', 250000.00);
INSERT INTO departments (department_name, location_code, budget_allocation) VALUES ('HR', 'CHI', 100000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, salary_level, department_id) VALUES ('Alice', 'Smith', 'alice@company.com', '2020-01-15', 5, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary_level, department_id) VALUES ('Bob', 'Jones', 'bob@company.com', '2019-05-20', 4, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary_level, department_id) VALUES ('Charlie', 'Brown', 'charlie@company.com', '2021-03-10', 3, 2);

INSERT INTO projects (project_title, start_date, end_date, department_id, priority_rank) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 1, 1);
INSERT INTO projects (project_title, start_date, end_date, department_id, priority_rank) VALUES ('Market Research', '2023-02-01', '2023-06-30', 2, 2);

INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, status_code) VALUES (1, 'Setup DB', 1, '2023-03-01', 'PENDING');
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, status_code) VALUES (1, 'Refactor API', 2, '2023-04-01', 'IN_PROGRESS');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN progress_percentage INT DEFAULT 0;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(5);

INSERT INTO departments (department_name, location_code, budget_allocation, internal_code) VALUES ('Sales', 'TX', 300000.00, 'SLS01');
INSERT INTO employees (first_name, last_name, email, hire_date, salary_level, department_id, phone_number) VALUES ('Diana', 'Prince', 'diana@company.com', '2022-07-01', 6, 3, '555-0101');
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, status_code) VALUES (2, 'Campaign Planning', 3, '2023-05-15', 'NOT_STARTED');

UPDATE projects SET progress_percentage = 25 WHERE project_id = 1;
UPDATE projects SET progress_percentage = 10 WHERE project_id = 2;
UPDATE employees SET salary_level = salary_level + 1 WHERE department_id = 1;
UPDATE departments SET budget_allocation = budget_allocation * 1.1 WHERE location_code = 'NYC';

ALTER TABLE employees RENAME TO staff_members;
ALTER TABLE staff_members RENAME COLUMN phone_number TO contact_info;

ALTER TABLE projects ADD COLUMN complexity_score INT DEFAULT 1;
ALTER TABLE projects ADD COLUMN audit_trail VARCHAR(255) DEFAULT 'INITIAL_CREATION';

ALTER TABLE staff_members ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE staff_members ADD COLUMN certification_level VARCHAR(50);

INSERT INTO staff_members (first_name, last_name, email, hire_date, salary_level, department_id, contact_info, active_status, emergency_contact, certification_level) VALUES ('Eve', 'Adams', 'eve@company.com', '2023-08-01', 4, 3, '555-0202', TRUE, 'Unknown', 'Level1');

UPDATE projects SET complexity_score = 5 WHERE project_title = 'Cloud Migration';
UPDATE projects SET complexity_score = 2 WHERE project_title = 'Market Research';

ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(10);
UPDATE project_tasks SET priority_label = 'HIGH' WHERE status_code = 'PENDING';
UPDATE project_tasks SET priority_label = 'MEDIUM' WHERE status_code = 'IN_PROGRESS';
UPDATE project_tasks SET priority_label = 'LOW' WHERE status_code = 'NOT_STARTED';

ALTER TABLE departments ADD COLUMN region_head VARCHAR(100);
UPDATE departments SET region_head = 'John Manager' WHERE department_name = 'Engineering';
UPDATE departments SET region_head = 'Jane Lead' WHERE department_name = 'Marketing';

ALTER TABLE staff_members ADD COLUMN blood_type VARCHAR(3);
ALTER TABLE staff_members ADD COLUMN dietary_restrictions VARCHAR(255);

INSERT INTO staff_members (first_name, last_name, email, hire_date, salary_level, department_id, contact_info, active_status, emergency_contact, certification_level, blood_type, dietary_restrictions) VALUES ('Frank', 'Castle', 'frank@company.com', '2023-09-01', 7, 1, '555-0303', TRUE, 'None', 'Level2', 'O+', 'None');

ALTER TABLE projects ADD COLUMN cost_estimate NUMERIC(15, 2);
UPDATE projects SET cost_estimate = 50000.00 WHERE project_title = 'Cloud Migration';
UPDATE projects SET cost_estimate = 20000.00 WHERE project_title = 'Market Research';

ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;

ALTER TABLE staff_members ALTER COLUMN email SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_title SET NOT NULL;

INSERT INTO departments (department_name, location_code, budget_allocation, internal_code, region_head, is_remote_friendly) VALUES ('Legal', 'DC', 150000.00, 'LGL01', 'Sarah Justice', FALSE);

UPDATE staff_members SET active_status = FALSE WHERE hire_date < '2020-01-01';

ALTER TABLE project_tasks RENAME TO assignment_logs;
ALTER TABLE assignment_logs RENAME COLUMN task_description TO log_entry;

ALTER TABLE assignment_logs ADD COLUMN entry_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE staff_members ALTER COLUMN salary_level SET DEFAULT 1;

ALTER TABLE projects ADD COLUMN manager_id INT;

ALTER TABLE staff_members DROP COLUMN dietary_restrictions;
ALTER TABLE staff_members DROP COLUMN blood_type;

ALTER TABLE departments ADD COLUMN floor_number INT DEFAULT 1;

COMMIT;