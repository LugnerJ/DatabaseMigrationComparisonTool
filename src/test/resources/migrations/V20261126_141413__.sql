DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(20)
);

CREATE TABLE projects (
    proj_id INTEGER PRIMARY KEY,
    proj_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(20)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    task_name VARCHAR(200),
    priority INTEGER,
    deadline DATE,
    completed BOOLEAN DEFAULT FALSE,
    assigned_to INTEGER REFERENCES employees(emp_id)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 250000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (3, 'HR', 'Building C', 100000.00, CURRENT_TIMESTAMP);

INSERT INTO employees VALUES (1, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 85000, 'active');
INSERT INTO employees VALUES (2, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 75000, 'active');
INSERT INTO employees VALUES (3, 'Charlie', 'Brown', 'charlie@company.com', 2, '2019-11-01', 65000, 'active');

INSERT INTO projects VALUES (101, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 'in-progress');
INSERT INTO projects VALUES (102, 'Brand Refresh', '2023-06-01', '2023-11-30', 3, 'planned');

INSERT INTO project_members VALUES (1, 101, 1, 'Lead', CURRENT_TIMESTAMP);
INSERT INTO project_members VALUES (2, 101, 2, 'Developer', CURRENT_TIMESTAMP);
INSERT INTO project_members VALUES (3, 102, 3, 'Coordinator', CURRENT_TIMESTAMP);

INSERT INTO project_tasks VALUES (1001, 101, 'Setup AWS environment', 1, '2023-02-01', TRUE, 1);
INSERT INTO project_tasks VALUES (1002, 101, 'Database schema update', 2, '2023-03-01', FALSE, 2);
INSERT INTO project_tasks VALUES (1003, 102, 'Logo design', 1, '2023-07-01', FALSE, 3);
INSERT INTO project_tasks VALUES (1004, 101, 'API integration', 2, '2023-05-01', FALSE, 1);
INSERT INTO project_tasks VALUES (1005, 102, 'Market research', 3, '2023-08-01', FALSE, 3);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_members ADD COLUMN active BOOLEAN DEFAULT TRUE;

UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE emp_id = 3;

UPDATE projects SET description = 'Moving legacy apps to AWS' WHERE proj_id = 101;
UPDATE projects SET description = 'Updating corporate identity' WHERE proj_id = 102;

UPDATE departments SET internal_code = 'ENG-01' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'MKT-01' WHERE dept_id = 2;
UPDATE departments SET internal_code = 'HR-01' WHERE dept_id = 3;

UPDATE project_tasks SET estimated_hours = 40 WHERE task_id = 1001;
UPDATE project_tasks SET estimated_hours = 80 WHERE task_id = 1002;
UPDATE project_tasks SET estimated_hours = 20 WHERE task_id = 1003;
UPDATE project_tasks SET estimated_hours = 120 WHERE task_id = 1004;
UPDATE project_tasks SET estimated_hours = 60 WHERE task_id = 1005;

COMMENT ON TABLE employees IS 'Table storing all company personnel data';
COMMENT ON COLUMN employees.salary IS 'Annual base salary in USD';
COMMENT ON TABLE projects IS 'Table storing all ongoing company initiatives';
COMMENT ON COLUMN projects.proj_name IS 'Official project title';
COMMENT ON TABLE project_tasks IS 'Individual tasks required for project completion';
COMMENT ON COLUMN project_tasks.estimated_hours IS 'Estimated workload in hours';