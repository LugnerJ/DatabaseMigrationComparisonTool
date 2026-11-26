DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_documents;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100),
    location VARCHAR(100),
    budget NUMERIC(15, 2)
);

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    dept_id INT REFERENCES departments(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary NUMERIC(12, 2)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    dept_id INT REFERENCES departments(dept_id),
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role_name VARCHAR(100)
);

CREATE TABLE project_documents (
    doc_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    doc_title VARCHAR(255),
    file_path TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON project_documents TO data_analyst;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'Human Resources', 'Building C', 150000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (4, 'Finance', 'Building D', 300000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (5, 'Sales', 'Building E', 200000.00);

INSERT INTO employees (employee_id, dept_id, first_name, last_name, email, hire_date, salary) VALUES (101, 1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000.00);
INSERT INTO employees (employee_id, dept_id, first_name, last_name, email, hire_date, salary) VALUES (102, 1, 'Bob', 'Johnson', 'bob@company.com', '2021-03-22', 72000.00);
INSERT INTO employees (employee_id, dept_id, first_name, last_name, email, hire_date, salary) VALUES (103, 2, 'Charlie', 'Davis', 'charlie@company.com', '2019-11-05', 95000.00);
INSERT INTO employees (employee_id, dept_id, first_name, last_name, email, hire_date, salary) VALUES (104, 2, 'Diana', 'Evans', 'diana@company.com', '2022-06-10', 68000.00);
INSERT INTO employees (employee_id, dept_id, first_name, last_name, email, hire_date, salary) VALUES (105, 3, 'Edward', 'Foster', 'edward@company.com', '2023-01-01', 75000.00);

INSERT INTO projects (project_id, project_name, start_date, end_date, dept_id, status) VALUES (1001, 'Alpha Migration', '2023-01-01', '2024-01-01', 1, 'In Progress');
INSERT INTO projects (project_id, project_name, start_date, end_date, dept_id, status) VALUES (1002, 'Beta Launch', '2023-05-15', '2024-05-15', 2, 'Planning');
INSERT INTO projects (project_id, project_name, start_date, end_date, dept_id, status) VALUES (1003, 'Gamma System', '2023-09-01', '2025-01-01', 1, 'Active');

INSERT INTO project_members (project_id, employee_id, role_name) VALUES (1001, 101, 'Lead Engineer');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (1001, 102, 'Developer');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (1002, 103, 'Project Manager');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (1002, 104, 'Marketer');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (1003, 101, 'Tech Lead');

INSERT INTO project_documents (project_id, doc_title, file_path) VALUES (1001, 'Migration Plan', '/docs/alpha_plan.pdf');
INSERT INTO project_documents (project_id, doc_title, file_path) VALUES (1001, 'Architecture', '/docs/alpha_arch.vsd');
INSERT INTO project_documents (project_id, doc_title, file_path) VALUES (1002, 'Market Strategy', '/docs/beta_strategy.pptx');
INSERT INTO project_documents (project_id, doc_title, file_path) VALUES (1003, 'Specs', '/docs/gamma_specs.docx');
INSERT INTO project_documents (project_id, doc_title, file_path) VALUES (1003, 'Testing Results', '/docs/gamma_tests.csv');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address VARCHAR(500);
ALTER TABLE projects ADD COLUMN priority_level INT;
ALTER TABLE projects ADD COLUMN total_hours INT DEFAULT 0;
ALTER TABLE project_documents ADD COLUMN version_number INT DEFAULT 1;

UPDATE employees SET phone_number = '555-0101', address = '123 Maple St' WHERE employee_id = 101;
UPDATE employees SET phone_number = '555-0102', address = '456 Oak St' WHERE employee_id = 102;
UPDATE employees SET phone_number = '555-0103', address = '789 Pine St' WHERE employee_id = 103;
UPDATE employees SET phone_number = '555-0104', address = '321 Elm St' WHERE employee_id = 104;
UPDATE employees SET phone_number = '555-0105', address = '654 Cedar St' WHERE employee_id = 105;

UPDATE projects SET priority_level = 1 WHERE project_id = 1001;
UPDATE projects SET priority_level = 2 WHERE project_id = 1002;
UPDATE projects SET priority_level = 3 WHERE project_id = 1003;

UPDATE projects SET total_hours = 1200 WHERE project_id = 1001;
UPDATE projects SET total_hours = 450 WHERE project_id = 1002;
UPDATE projects SET total_hours = 3000 WHERE project_id = 1003;

UPDATE project_documents SET version_number = 2 WHERE doc_title = 'Migration Plan';
UPDATE project_documents SET version_number = 3 WHERE doc_title = 'Architecture';

UPDATE employees SET salary = salary * 1.05 WHERE dept_id = 1;

INSERT INTO project_members (project_id, employee_id, role_name) VALUES (1003, 105, 'Junior Developer');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
UPDATE departments SET internal_code = 'ENG-01' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'MKT-02' WHERE dept_id = 2;
UPDATE departments SET internal_code = 'HR-03' WHERE dept_id = 3;
UPDATE departments SET internal_code = 'FIN-04' WHERE dept_id = 4;
UPDATE departments SET internal_code = 'SLS-05' WHERE dept_id = 5;