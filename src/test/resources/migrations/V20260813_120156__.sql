DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_staff;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS service_user_alpha;
DROP USER IF EXISTS service_user_beta;

CREATE USER service_user_alpha WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER service_user_beta WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    hire_date DATE,
    salary NUMERIC(12, 2),
    email VARCHAR(255) UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(200)
);

CREATE TABLE department_staff (
    staff_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_title VARCHAR(50),
    assigned_date DATE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    budget_allocated NUMERIC(15, 2)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    deadline TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(employee_id),
    completion_percentage INTEGER
);

INSERT INTO employees VALUES (1, 'Alice', 'Smith', '2020-01-15', 75000.00, 'alice@company.com', TRUE, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (2, 'Bob', 'Jones', '2021-03-22', 82000.00, 'bob@company.com', TRUE, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (3, 'Charlie', 'Brown', '2019-11-05', 68000.00, 'charlie@company.com', TRUE, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (101, 'Engineering', 500000.00, 'Building A');
INSERT INTO departments VALUES (102, 'Marketing', 250000.00, 'Building B');
INSERT INTO department_staff VALUES (1, 101, 1, 'Lead Engineer', '2020-01-15');
INSERT INTO department_staff VALUES (2, 101, 2, 'Senior Developer', '2021-03-22');
INSERT INTO department_staff VALUES (3, 102, 3, 'Campaign Manager', '2019-11-05');
INSERT INTO projects VALUES (5001, 'Cloud Migration', '2023-01-01', '2023-12-31', 'In Progress', 1, 100000.00);
INSERT INTO project_tasks VALUES (10001, 5001, 'Setup VPC', '2023-02-01', 1, 100);
INSERT INTO project_tasks VALUES (10002, 5001, 'Migrate DB', '2023-03-01', 2, 50);

GRANT SELECT, INSERT, UPDATE ON employees TO service_user_alpha;
GRANT SELECT ON departments TO service_user_alpha;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_user_beta;
GRANT SELECT ON projects TO service_user_beta;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;

INSERT INTO employees VALUES (4, 'Diana', 'Prince', '2022-06-10', 95000.00, 'diana@company.com', TRUE, CURRENT_TIMESTAMP, '555-0101', 'A101');
INSERT INTO employees VALUES (5, 'Edward', 'Norton', '2022-07-20', 88000.00, 'edward@company.com', TRUE, CURRENT_TIMESTAMP, '555-0102', 'A102');

UPDATE departments SET manager_id = 1 WHERE dept_id = 101;
UPDATE departments SET manager_id = 3 WHERE dept_id = 102;
UPDATE projects SET manager_id = 1 WHERE project_id = 5001;

UPDATE employees SET salary = salary * 1.05 WHERE is_active = TRUE;
UPDATE projects SET budget_allocated = budget_allocated + 10000 WHERE status = 'In Progress';
UPDATE project_tasks SET completion_percentage = 75 WHERE task_id = 10002;

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    event_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    table_name VARCHAR(100),
    operation_type VARCHAR(20)
);

INSERT INTO audit_log (table_name, operation_type) VALUES ('employees', 'UPDATE');
INSERT INTO audit_log (table_name, operation_type) VALUES ('projects', 'UPDATE');

ALTER TABLE employees RENAME TO staff_members;
ALTER TABLE departments RENAME TO corporate_departments;

CREATE TABLE access_keys (
    key_id INTEGER PRIMARY KEY,
    user_ref INTEGER,
    access_token TEXT,
    expires_at TIMESTAMP
);

INSERT INTO access_keys VALUES (1, 1, 'abc123secret', '2024-12-31');
INSERT INTO access_keys VALUES (2, 2, 'def456secret', '2024-12-31');

ALTER TABLE access_keys ADD COLUMN last_used TIMESTAMP;
UPDATE access_keys SET last_used = CURRENT_TIMESTAMP WHERE key_id = 1;

DROP TABLE IF EXISTS temp_data;
CREATE TABLE temp_data (id INTEGER, data TEXT);
INSERT INTO temp_data VALUES (1, 'Temporary');
DROP TABLE temp_data;

ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
UPDATE project_tasks SET estimated_hours = 40 WHERE task_id = 10001;
UPDATE project_tasks SET estimated_hours = 120 WHERE task_id = 10002;

REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM service_user_alpha;
GRANT SELECT ON staff_members TO service_user_alpha;

INSERT INTO audit_log (table_name, operation_type) VALUES ('project_tasks', 'INSERT');
INSERT INTO audit_log (table_name, operation_type) VALUES ('access_keys', 'INSERT');

ALTER TABLE staff_members ADD COLUMN emergency_contact VARCHAR(255);
UPDATE staff_members SET emergency_contact = 'Unknown' WHERE employee_id < 6;

SELECT COUNT(*) FROM staff_members;
SELECT SUM(salary) FROM staff_members;
SELECT AVG(budget) FROM corporate_departments;

COMMIT;