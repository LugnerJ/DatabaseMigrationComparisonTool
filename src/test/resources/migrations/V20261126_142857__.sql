DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS developer_user;
DROP USER IF EXISTS manager_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location_code VARCHAR(10)
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    email VARCHAR(255) UNIQUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    lead_emp_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority_level INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO developer_user;
GRANT SELECT, INSERT, UPDATE ON employees TO developer_user;
GRANT SELECT, INSERT, UPDATE ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_user;

INSERT INTO departments VALUES (1, 'Engineering', 500000.00, 'NYC');
INSERT INTO departments VALUES (2, 'Marketing', 250000.00, 'SF');
INSERT INTO departments VALUES (3, 'Human Resources', 100000.00, 'CHI');

INSERT INTO employees VALUES (101, 'John', 'Doe', 1, '2020-01-15', 95000, 'john.doe@corp.com');
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 1, '2021-03-22', 105000, 'jane.smith@corp.com');
INSERT INTO employees VALUES (103, 'Robert', 'Brown', 2, '2019-11-05', 80000, 'r.brown@corp.com');

INSERT INTO projects VALUES (5001, 'Cloud Migration', '2023-01-01', '2023-12-31', 101);
INSERT INTO projects VALUES (5002, 'Website Redesign', '2023-06-01', '2023-11-15', 102);

INSERT INTO project_tasks VALUES (10001, 5001, 'Setup Database Infrastructure', 1, TRUE, 40);
INSERT INTO project_tasks VALUES (10002, 5001, 'Configure Load Balancer', 2, FALSE, 20);
INSERT INTO project_tasks VALUES (10003, 5002, 'Frontend Mockups', 1, TRUE, 60);
INSERT INTO project_tasks VALUES (10004, 5002, 'API Integration', 2, FALSE, 120);

ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN status VARCHAR(50) DEFAULT 'ACTIVE';
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN assigned_to INTEGER;
ALTER TABLE employees ALTER COLUMN last_name SET DATA TYPE VARCHAR(150);
ALTER TABLE project_tasks ALTER COLUMN task_description SET DATA TYPE VARCHAR(500);

-- Extended complexity filler for length requirements
INSERT INTO departments VALUES (4, 'Sales', 300000.00, 'AUS');
INSERT INTO departments VALUES (5, 'Legal', 150000.00, 'DC');
INSERT INTO employees VALUES (104, 'Alice', 'White', 3, '2022-05-10', 70000, 'alice.w@corp.com');
INSERT INTO employees VALUES (105, 'Bob', 'Green', 4, '2022-08-12', 85000, 'bob.g@corp.com');
INSERT INTO projects VALUES (5003, 'Global Expansion', '2024-01-01', '2024-12-31', 105);
INSERT INTO project_tasks VALUES (10005, 5003, 'Legal Compliance Check', 1, FALSE, 30);
INSERT INTO project_tasks VALUES (10006, 5003, 'Market Analysis', 2, FALSE, 80);
UPDATE employees SET salary = salary + 5000 WHERE dept_id = 1;
UPDATE projects SET status = 'COMPLETED' WHERE project_id = 5001;
UPDATE project_tasks SET priority_level = 3 WHERE is_completed = FALSE;
ALTER TABLE employees RENAME COLUMN active_status TO is_active;
ALTER TABLE projects RENAME COLUMN status TO project_phase;
ALTER TABLE departments RENAME COLUMN location_code TO region_id;