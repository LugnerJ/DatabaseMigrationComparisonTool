DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS hr_admin;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget NUMERIC(12, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    hire_date DATE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    role_assigned VARCHAR(50)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER hr_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO hr_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO hr_admin;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON employees TO project_manager;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Human Resources', 'Building B', 100000.00, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (101, 'John', 'Doe', 'jdoe@company.com', 1, 95000, '2020-01-15');
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jsmith@company.com', 1, 98000, '2019-03-22');
INSERT INTO projects VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 1);
INSERT INTO project_tasks VALUES (501, 1, 'Setup environment', FALSE, 40);
INSERT INTO project_tasks VALUES (502, 1, 'Data migration', FALSE, 120);
INSERT INTO project_assignments VALUES (1001, 101, 501, 'Lead Architect');
INSERT INTO project_assignments VALUES (1002, 102, 502, 'Data Engineer');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN status VARCHAR(20);

INSERT INTO departments VALUES (3, 'Finance', 'Building C', 250000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (4, 'Marketing', 'Building D', 150000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (5, 'Sales', 'Building E', 200000.00, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (103, 'Alice', 'Brown', 'abrown@company.com', 2, 60000, '2021-05-10');
INSERT INTO employees VALUES (104, 'Bob', 'White', 'bwhite@company.com', 3, 75000, '2022-02-14');
INSERT INTO employees VALUES (105, 'Charlie', 'Green', 'cgreen@company.com', 4, 65000, '2022-06-20');
INSERT INTO projects VALUES (2, 'Website Redesign', '2023-06-01', '2023-09-30', 2);
INSERT INTO project_tasks VALUES (503, 2, 'Design mockups', FALSE, 80);
INSERT INTO project_tasks VALUES (504, 2, 'Frontend dev', FALSE, 150);
INSERT INTO project_assignments VALUES (1003, 103, 503, 'UX Designer');
INSERT INTO project_assignments VALUES (1004, 104, 504, 'Developer');

INSERT INTO departments VALUES (6, 'Operations', 'Building F', 300000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (7, 'Research', 'Building G', 400000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (8, 'Legal', 'Building H', 150000.00, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (106, 'Diana', 'Prince', 'dprince@company.com', 5, 80000, '2021-11-01');
INSERT INTO employees VALUES (107, 'Evan', 'Wright', 'ewright@company.com', 6, 70000, '2020-08-15');
INSERT INTO employees VALUES (108, 'Fiona', 'Gallagher', 'fgallagher@company.com', 7, 90000, '2019-12-01');
INSERT INTO projects VALUES (3, 'AI Research', '2023-09-01', '2024-09-01', 1);
INSERT INTO project_tasks VALUES (505, 3, 'Model training', FALSE, 500);
INSERT INTO project_tasks VALUES (506, 3, 'Validation', FALSE, 200);
INSERT INTO project_assignments VALUES (1005, 108, 505, 'Researcher');
INSERT INTO project_assignments VALUES (1006, 105, 506, 'Analyst');

INSERT INTO departments VALUES (9, 'Customer Support', 'Building I', 120000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (10, 'IT Support', 'Building J', 180000.00, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (109, 'George', 'Miller', 'gmiller@company.com', 8, 85000, '2018-04-10');
INSERT INTO employees VALUES (110, 'Hannah', 'Abbott', 'habbott@company.com', 9, 55000, '2023-01-05');
INSERT INTO projects VALUES (4, 'Customer Portal', '2023-10-01', '2024-03-31', 3);
INSERT INTO project_tasks VALUES (507, 4, 'User stories', FALSE, 20);
INSERT INTO project_tasks VALUES (508, 4, 'UI Implementation', FALSE, 100);
INSERT INTO project_assignments VALUES (1007, 101, 507, 'Business Analyst');
INSERT INTO project_assignments VALUES (1008, 106, 508, 'UI Developer');

INSERT INTO departments VALUES (11, 'Product', 'Building K', 220000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (12, 'Logistics', 'Building L', 190000.00, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (111, 'Ian', 'Malcolm', 'imalcolm@company.com', 10, 72000, '2020-09-12');
INSERT INTO employees VALUES (112, 'Julia', 'Roberts', 'jroberts@company.com', 11, 92000, '2017-07-20');
INSERT INTO projects VALUES (5, 'Logistics Optimization', '2023-11-01', '2024-05-31', 2);
INSERT INTO project_tasks VALUES (509, 5, 'Inventory analysis', FALSE, 60);
INSERT INTO project_tasks VALUES (510, 5, 'Algorithm updates', FALSE, 140);
INSERT INTO project_assignments VALUES (1009, 107, 509, 'Logistics Analyst');
INSERT INTO project_assignments VALUES (1010, 111, 510, 'Systems Engineer');

INSERT INTO departments VALUES (13, 'Quality Assurance', 'Building M', 130000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (14, 'Design', 'Building N', 140000.00, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (113, 'Kevin', 'Hart', 'khart@company.com', 12, 68000, '2021-03-15');
INSERT INTO employees VALUES (114, 'Laura', 'Palmer', 'lpalmer@company.com', 13, 76000, '2019-10-10');
INSERT INTO projects VALUES (6, 'App UI Refresh', '2023-12-01', '2024-02-28', 3);
INSERT INTO project_tasks VALUES (511, 6, 'Sketching', FALSE, 30);
INSERT INTO project_tasks VALUES (512, 6, 'Prototypes', FALSE, 90);
INSERT INTO project_assignments VALUES (1011, 103, 511, 'UX Designer');
INSERT INTO project_assignments VALUES (1012, 114, 512, 'QA Tester');

UPDATE employees SET salary = salary * 1.05 WHERE department_id = 1;
UPDATE projects SET status = 'In Progress' WHERE priority_level <= 2;
UPDATE projects SET status = 'Planned' WHERE priority_level > 2;
UPDATE project_tasks SET is_completed = TRUE WHERE task_id = 501;
UPDATE project_tasks SET is_completed = TRUE WHERE task_id = 503;
UPDATE project_tasks SET is_completed = TRUE WHERE task_id = 507;
UPDATE project_tasks SET is_completed = TRUE WHERE task_id = 509;
UPDATE project_tasks SET is_completed = TRUE WHERE task_id = 511;

ALTER TABLE employees ADD COLUMN contact_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO hr_admin;