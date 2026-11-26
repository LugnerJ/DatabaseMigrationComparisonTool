DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS dev_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    established_date DATE
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    title VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    budget_allocated NUMERIC(15, 2)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    priority INTEGER,
    created_at TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(100),
    hours_allocated INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, INSERT ON project_tasks TO developer_role;
GRANT developer_role TO dev_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, '2020-01-01');
INSERT INTO departments VALUES (2, 'HR', 'Building B', 100000.00, '2020-02-01');
INSERT INTO employees VALUES (101, 'John', 'Doe', 'john.doe@example.com', '2021-03-01', 85000.00, 1);
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jane.smith@example.com', '2021-04-01', 90000.00, 1);
INSERT INTO projects VALUES (501, 'Migration Alpha', '2023-01-01', '2023-12-31', 'Active', 250000.00);
INSERT INTO project_tasks VALUES (1001, 501, 'Setup DB', 101, 1, CURRENT_TIMESTAMP);
INSERT INTO project_tasks VALUES (1002, 501, 'Define Schema', 102, 2, CURRENT_TIMESTAMP);
INSERT INTO project_tasks VALUES (1003, 501, 'Write Queries', 101, 1, CURRENT_TIMESTAMP);
INSERT INTO project_tasks VALUES (1004, 501, 'Test Migration', 102, 3, CURRENT_TIMESTAMP);
INSERT INTO project_tasks VALUES (1005, 501, 'Optimize Index', 101, 2, CURRENT_TIMESTAMP);
INSERT INTO project_tasks VALUES (1006, 501, 'Security Audit', 102, 1, CURRENT_TIMESTAMP);
INSERT INTO project_tasks VALUES (1007, 501, 'Final Review', 101, 3, CURRENT_TIMESTAMP);
INSERT INTO project_assignments VALUES (9001, 501, 101, 'Lead', 40);
INSERT INTO project_assignments VALUES (9002, 501, 102, 'Support', 20);

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN head_employee_id INTEGER;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN deadline DATE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;

UPDATE departments SET internal_code = 'ENG-01' WHERE department_id = 1;
UPDATE departments SET internal_code = 'HR-01' WHERE department_id = 2;
UPDATE employees SET active_status = TRUE;
UPDATE projects SET priority_level = 1, category = 'Infrastructure';
UPDATE project_tasks SET estimated_hours = 10;
UPDATE project_assignments SET start_date = '2023-01-01', end_date = '2023-12-31';

-- Extended data rows to ensure complexity
INSERT INTO departments VALUES (3, 'Sales', 'Building C', 200000.00, '2020-03-01', 'SAL-01', 103);
INSERT INTO employees VALUES (103, 'Alice', 'Brown', 'alice.brown@example.com', '2022-01-01', 75000.00, 3, '555-0101', TRUE);
INSERT INTO projects VALUES (502, 'Cloud Migration', '2023-06-01', '2024-06-01', 'Planning', 500000.00, 2, 'Cloud');
INSERT INTO project_tasks VALUES (1008, 502, 'Assess Cloud', 103, 1, CURRENT_TIMESTAMP, '2023-07-01', 50);
INSERT INTO project_tasks VALUES (1009, 502, 'Select Provider', 103, 2, CURRENT_TIMESTAMP, '2023-08-01', 30);
INSERT INTO project_tasks VALUES (1010, 502, 'PoC Design', 101, 1, CURRENT_TIMESTAMP, '2023-09-01', 100);
INSERT INTO project_tasks VALUES (1011, 502, 'Team Briefing', 102, 3, CURRENT_TIMESTAMP, '2023-09-15', 5);
INSERT INTO project_tasks VALUES (1012, 502, 'Vendor Negotiation', 103, 2, CURRENT_TIMESTAMP, '2023-10-01', 20);
INSERT INTO project_assignments VALUES (9003, 502, 103, 'Project Manager', 80, '2023-06-01', '2024-06-01');
INSERT INTO project_assignments VALUES (9004, 502, 101, 'Technical Lead', 60, '2023-06-01', '2024-06-01');
INSERT INTO project_assignments VALUES (9005, 502, 102, 'Analyst', 40, '2023-06-01', '2024-06-01');
INSERT INTO departments VALUES (4, 'Marketing', 'Building D', 150000.00, '2020-04-01', 'MKT-01', 104);
INSERT INTO employees VALUES (104, 'Bob', 'White', 'bob.white@example.com', '2022-02-01', 70000.00, 4, '555-0102', TRUE);
INSERT INTO projects VALUES (503, 'Brand Refresh', '2023-09-01', '2023-12-01', 'In-Progress', 75000.00, 3, 'Media');
INSERT INTO project_tasks VALUES (1013, 503, 'Logo Design', 104, 1, CURRENT_TIMESTAMP, '2023-10-01', 40);
INSERT INTO project_tasks VALUES (1014, 503, 'Social Campaign', 104, 2, CURRENT_TIMESTAMP, '2023-11-01', 20);
INSERT INTO project_tasks VALUES (1015, 503, 'Print Assets', 104, 3, CURRENT_TIMESTAMP, '2023-11-15', 30);
INSERT INTO project_assignments VALUES (9006, 503, 104, 'Director', 100, '2023-09-01', '2023-12-01');