DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS work_logs;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS projects;
DROP USER IF EXISTS reporting_user;
DROP USER IF EXISTS dev_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    established_date DATE,
    manager_id INTEGER,
    headcount INTEGER,
    is_active BOOLEAN,
    region_code CHAR(3),
    cost_center VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    budget_allocated NUMERIC(15, 2),
    description TEXT,
    client_name VARCHAR(200),
    internal_ref VARCHAR(100)
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    job_title VARCHAR(100),
    salary NUMERIC(15, 2),
    dept_id INTEGER REFERENCES departments(dept_id),
    manager_id INTEGER REFERENCES employees(emp_id),
    office_phone VARCHAR(20),
    is_remote BOOLEAN
);

CREATE TABLE work_logs (
    log_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    hours_worked NUMERIC(5, 2),
    log_date DATE,
    task_description TEXT,
    approval_status VARCHAR(50),
    submitted_at TIMESTAMP,
    approved_by INTEGER,
    note VARCHAR(500)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    assigned_date DATE,
    role_in_project VARCHAR(100),
    allocation_percentage INTEGER,
    is_lead BOOLEAN,
    start_date DATE,
    end_date DATE,
    notes TEXT
);

CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_user;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO dev_user;

ALTER TABLE departments ADD COLUMN IF NOT EXISTS created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employees ADD COLUMN IF NOT EXISTS created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employees ADD COLUMN IF NOT EXISTS updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE work_logs ADD COLUMN IF NOT EXISTS created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE work_logs ADD COLUMN IF NOT EXISTS updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;

INSERT INTO departments VALUES (1, 'Engineering', 5000000.00, 'Building A', '2020-01-01', NULL, 50, TRUE, 'US1', 'CC001', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Marketing', 2000000.00, 'Building B', '2020-02-01', NULL, 20, TRUE, 'US2', 'CC002', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (3, 'Sales', 3000000.00, 'Building C', '2020-03-01', NULL, 30, TRUE, 'US3', 'CC003', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (4, 'HR', 1000000.00, 'Building A', '2020-04-01', NULL, 10, TRUE, 'US1', 'CC004', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (5, 'Finance', 1500000.00, 'Building D', '2020-05-01', NULL, 15, TRUE, 'US4', 'CC005', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO projects VALUES (101, 'Cloud Migration', '2023-01-01', '2023-12-31', 'Active', 1, 1000000.00, 'Moving servers to AWS', 'Acme Corp', 'PROJ-001', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO projects VALUES (102, 'Data Analytics', '2023-06-01', '2024-06-01', 'Planned', 2, 500000.00, 'Building dashboards', 'Beta Inc', 'PROJ-002', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO projects VALUES (103, 'Mobile App', '2023-02-01', '2023-11-01', 'Active', 1, 750000.00, 'IOS and Android', 'Gamma Co', 'PROJ-003', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO projects VALUES (104, 'Internal Portal', '2023-08-01', '2024-08-01', 'Planned', 3, 250000.00, 'Employee self service', 'Internal', 'PROJ-004', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO projects VALUES (105, 'Security Audit', '2023-10-01', '2023-12-01', 'Active', 1, 100000.00, 'Yearly compliance', 'Global Corp', 'PROJ-005', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO employees VALUES (1, 'John', 'Doe', 'john.doe@example.com', '2020-01-01', 'Lead Developer', 120000.00, 1, NULL, '555-0101', FALSE, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (2, 'Jane', 'Smith', 'jane.smith@example.com', '2020-02-01', 'Project Manager', 110000.00, 1, 1, '555-0102', FALSE, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (3, 'Bob', 'Johnson', 'bob.johnson@example.com', '2020-03-01', 'Designer', 90000.00, 2, 1, '555-0103', TRUE, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (4, 'Alice', 'Brown', 'alice.brown@example.com', '2020-04-01', 'Analyst', 85000.00, 3, 2, '555-0104', FALSE, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (5, 'Charlie', 'Davis', 'charlie.davis@example.com', '2020-05-01', 'HR Lead', 95000.00, 4, 2, '555-0105', FALSE, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO work_logs VALUES (1, 1, 101, 8.0, '2023-01-02', 'Coding backend', 'Approved', CURRENT_TIMESTAMP, 2, 'Good work');
INSERT INTO work_logs VALUES (2, 1, 101, 7.5, '2023-01-03', 'Database migration', 'Pending', CURRENT_TIMESTAMP, NULL, NULL);
INSERT INTO work_logs VALUES (3, 2, 102, 4.0, '2023-06-02', 'Meeting with client', 'Approved', CURRENT_TIMESTAMP, 1, 'Productive');
INSERT INTO work_logs VALUES (4, 3, 103, 9.0, '2023-02-02', 'UI Wireframing', 'Approved', CURRENT_TIMESTAMP, 2, 'Excellent');
INSERT INTO work_logs VALUES (5, 4, 104, 6.0, '2023-08-02', 'Requirements gathering', 'Pending', CURRENT_TIMESTAMP, NULL, 'In progress');

INSERT INTO project_assignments VALUES (1, 1, 101, '2023-01-01', 'Lead Dev', 100, TRUE, '2023-01-01', '2023-12-31', 'Main lead');
INSERT INTO project_assignments VALUES (2, 2, 101, '2023-01-01', 'Manager', 50, FALSE, '2023-01-01', '2023-12-31', 'Overseeing');
INSERT INTO project_assignments VALUES (3, 3, 102, '2023-06-01', 'UI Designer', 80, TRUE, '2023-06-01', '2024-06-01', 'Design focus');
INSERT INTO project_assignments VALUES (4, 4, 103, '2023-02-01', 'Data Analyst', 100, FALSE, '2023-02-01', '2023-11-01', 'Analyzing metrics');
INSERT INTO project_assignments VALUES (5, 5, 105, '2023-10-01', 'HR Audit', 20, FALSE, '2023-10-01', '2023-12-01', 'Audit support');

ALTER TABLE departments ADD COLUMN IF NOT EXISTS legacy_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS priority_rank INTEGER;
ALTER TABLE employees ADD COLUMN IF NOT EXISTS middle_name VARCHAR(100);
ALTER TABLE work_logs ADD COLUMN IF NOT EXISTS billable BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS internal_code VARCHAR(20);

UPDATE departments SET legacy_code = 'OLD_DPT_01' WHERE dept_id = 1;
UPDATE projects SET priority_rank = 1 WHERE project_id = 101;
UPDATE employees SET middle_name = 'Middle' WHERE emp_id = 1;
UPDATE work_logs SET billable = TRUE WHERE log_id = 1;
UPDATE project_assignments SET internal_code = 'IA-001' WHERE assignment_id = 1;

ALTER TABLE departments DROP COLUMN IF EXISTS legacy_code;
ALTER TABLE projects DROP COLUMN IF EXISTS priority_rank;
ALTER TABLE employees DROP COLUMN IF EXISTS middle_name;
ALTER TABLE work_logs DROP COLUMN IF EXISTS billable;
ALTER TABLE project_assignments DROP COLUMN IF EXISTS internal_code;

ANALYZE departments;
ANALYZE projects;
ANALYZE employees;
ANALYZE work_logs;
ANALYZE project_assignments;

COMMENT ON TABLE departments IS 'Stores organization structure';
COMMENT ON TABLE projects IS 'Tracks active and past projects';
COMMENT ON TABLE employees IS 'Contains staff details';
COMMENT ON TABLE work_logs IS 'Tracks hourly contributions';
COMMENT ON TABLE project_assignments IS 'Links employees to projects';

VACUUM ANALYZE departments;
VACUUM ANALYZE projects;
VACUUM ANALYZE employees;
VACUUM ANALYZE work_logs;
VACUUM ANALYZE project_assignments;

ALTER TABLE departments SET (fillfactor = 90);
ALTER TABLE projects SET (fillfactor = 90);
ALTER TABLE employees SET (fillfactor = 90);
ALTER TABLE work_logs SET (fillfactor = 90);
ALTER TABLE project_assignments SET (fillfactor = 90);

-- Final verification steps for database health
SELECT count(*) FROM departments;
SELECT count(*) FROM projects;
SELECT count(*) FROM employees;
SELECT count(*) FROM work_logs;
SELECT count(*) FROM project_assignments;

-- End of script