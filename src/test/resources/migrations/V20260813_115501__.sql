DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS project_viewer;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary NUMERIC(12, 2),
    hire_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    priority INTEGER DEFAULT 1,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    details TEXT,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO project_viewer;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;

INSERT INTO departments VALUES (1, 'Engineering', 500000.00, 'New York');
INSERT INTO departments VALUES (2, 'Sales', 250000.00, 'London');
INSERT INTO departments VALUES (3, 'HR', 100000.00, 'Berlin');
INSERT INTO departments VALUES (4, 'Marketing', 150000.00, 'Tokyo');
INSERT INTO departments VALUES (5, 'Research', 300000.00, 'Paris');

INSERT INTO employees VALUES (101, 1, 'John', 'Doe', 'john.doe@corp.com', 95000.00, '2020-01-15');
INSERT INTO employees VALUES (102, 1, 'Jane', 'Smith', 'jane.smith@corp.com', 98000.00, '2020-02-20');
INSERT INTO employees VALUES (103, 2, 'Alice', 'Brown', 'alice.brown@corp.com', 85000.00, '2021-03-10');
INSERT INTO employees VALUES (104, 3, 'Bob', 'White', 'bob.white@corp.com', 75000.00, '2021-05-05');
INSERT INTO employees VALUES (105, 4, 'Charlie', 'Black', 'charlie.black@corp.com', 70000.00, '2022-01-12');
INSERT INTO employees VALUES (106, 5, 'Diana', 'Green', 'diana.green@corp.com', 105000.00, '2019-11-20');
INSERT INTO employees VALUES (107, 1, 'Eve', 'Blue', 'eve.blue@corp.com', 92000.00, '2020-06-30');
INSERT INTO employees VALUES (108, 2, 'Frank', 'Grey', 'frank.grey@corp.com', 88000.00, '2021-08-15');
INSERT INTO employees VALUES (109, 3, 'Grace', 'Yellow', 'grace.yellow@corp.com', 78000.00, '2022-02-14');
INSERT INTO employees VALUES (110, 4, 'Henry', 'Red', 'henry.red@corp.com', 72000.00, '2022-09-01');

INSERT INTO projects VALUES (1001, 'Alpha', 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 1, 'active');
INSERT INTO projects VALUES (1002, 'Beta', 'Sales Portal', '2023-02-01', '2023-11-30', 2, 2, 'active');
INSERT INTO projects VALUES (1003, 'Gamma', 'HR Automation', '2023-03-01', '2023-06-01', 3, 3, 'completed');
INSERT INTO projects VALUES (1004, 'Delta', 'Market Analysis', '2023-04-01', '2024-03-31', 4, 1, 'active');
INSERT INTO projects VALUES (1005, 'Epsilon', 'AI Research', '2023-05-01', '2025-01-01', 5, 1, 'active');

INSERT INTO project_tasks VALUES (1, 1001, 'Setup DB', 'Initialize cluster', '2023-02-01', TRUE, 20);
INSERT INTO project_tasks VALUES (2, 1001, 'Migration', 'Transfer data', '2023-05-01', FALSE, 100);
INSERT INTO project_tasks VALUES (3, 1002, 'API Design', 'Define endpoints', '2023-03-01', TRUE, 40);
INSERT INTO project_tasks VALUES (4, 1003, 'Survey', 'Analyze feedback', '2023-04-01', TRUE, 30);
INSERT INTO project_tasks VALUES (5, 1004, 'Data Mining', 'Extract insights', '2023-06-01', FALSE, 200);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN assigned_to INTEGER REFERENCES employees(emp_id);

UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 102;
UPDATE employees SET phone_number = '555-0103' WHERE emp_id = 103;
UPDATE employees SET phone_number = '555-0104' WHERE emp_id = 104;
UPDATE employees SET phone_number = '555-0105' WHERE emp_id = 105;
UPDATE employees SET phone_number = '555-0106' WHERE emp_id = 106;
UPDATE employees SET phone_number = '555-0107' WHERE emp_id = 107;
UPDATE employees SET phone_number = '555-0108' WHERE emp_id = 108;
UPDATE employees SET phone_number = '555-0109' WHERE emp_id = 109;
UPDATE employees SET phone_number = '555-0110' WHERE emp_id = 110;

UPDATE projects SET manager_id = 101 WHERE project_id = 1001;
UPDATE projects SET manager_id = 103 WHERE project_id = 1002;
UPDATE projects SET manager_id = 104 WHERE project_id = 1003;
UPDATE projects SET manager_id = 105 WHERE project_id = 1004;
UPDATE projects SET manager_id = 106 WHERE project_id = 1005;

UPDATE departments SET internal_code = 'ENG-01', contact_email = 'eng@corp.com' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'SAL-01', contact_email = 'sales@corp.com' WHERE dept_id = 2;
UPDATE departments SET internal_code = 'HR-01', contact_email = 'hr@corp.com' WHERE dept_id = 3;
UPDATE departments SET internal_code = 'MKT-01', contact_email = 'mkt@corp.com' WHERE dept_id = 4;
UPDATE departments SET internal_code = 'RES-01', contact_email = 'res@corp.com' WHERE dept_id = 5;

UPDATE project_tasks SET priority_score = 10, assigned_to = 101 WHERE task_id = 1;
UPDATE project_tasks SET priority_score = 8, assigned_to = 102 WHERE task_id = 2;
UPDATE project_tasks SET priority_score = 9, assigned_to = 103 WHERE task_id = 3;
UPDATE project_tasks SET priority_score = 5, assigned_to = 104 WHERE task_id = 4;
UPDATE project_tasks SET priority_score = 7, assigned_to = 106 WHERE task_id = 5;