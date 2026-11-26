DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS project_analyst;

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(50),
    department_id INT
);

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location_city VARCHAR(50),
    budget NUMERIC(15, 2)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    lead_employee_id INT,
    FOREIGN KEY (lead_employee_id) REFERENCES employees(employee_id)
);

CREATE TABLE project_members (
    membership_id INT PRIMARY KEY,
    project_id INT,
    employee_id INT,
    role VARCHAR(50),
    joined_at DATE,
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT,
    task_name VARCHAR(200),
    priority INT,
    estimated_hours INT,
    assigned_to INT,
    is_completed BOOLEAN,
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (assigned_to) REFERENCES employees(employee_id)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON employees TO project_analyst;
GRANT SELECT ON departments TO project_analyst;
GRANT SELECT ON projects TO project_analyst;
GRANT SELECT ON project_members TO project_analyst;
GRANT SELECT ON project_tasks TO project_analyst;

INSERT INTO departments VALUES (1, 'Engineering', 'New York', 500000.00);
INSERT INTO departments VALUES (2, 'Marketing', 'San Francisco', 250000.00);
INSERT INTO departments VALUES (3, 'Human Resources', 'Chicago', 150000.00);
INSERT INTO departments VALUES (4, 'Sales', 'Austin', 300000.00);
INSERT INTO departments VALUES (5, 'Research', 'Seattle', 600000.00);

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000.00, TRUE, 'Lead Engineer', 1);
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 72000.00, TRUE, 'Marketing Specialist', 2);
INSERT INTO employees VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', '2019-11-05', 95000.00, TRUE, 'Research Lead', 5);
INSERT INTO employees VALUES (104, 'Diana', 'Prince', 'diana@company.com', '2022-07-12', 65000.00, TRUE, 'Sales Rep', 4);
INSERT INTO employees VALUES (105, 'Edward', 'Norton', 'ed@company.com', '2023-02-10', 55000.00, TRUE, 'HR Admin', 3);

INSERT INTO projects VALUES (1, 'Quantum Computing', '2024-01-01', '2025-01-01', 'Active', 103);
INSERT INTO projects VALUES (2, 'Mobile App Launch', '2024-02-01', '2024-12-31', 'Active', 101);
INSERT INTO projects VALUES (3, 'Global Sales Drive', '2024-03-01', '2024-09-01', 'Planning', 104);

INSERT INTO project_members VALUES (1, 1, 103, 'Principal Researcher', '2024-01-02');
INSERT INTO project_members VALUES (2, 2, 101, 'Lead Developer', '2024-02-05');
INSERT INTO project_members VALUES (3, 2, 102, 'Marketing Manager', '2024-02-05');
INSERT INTO project_members VALUES (4, 3, 104, 'Sales Lead', '2024-03-02');

INSERT INTO project_tasks VALUES (1, 1, 'Algorithm Design', 1, 100, 103, FALSE);
INSERT INTO project_tasks VALUES (2, 1, 'Hardware Interface', 2, 80, 103, FALSE);
INSERT INTO project_tasks VALUES (3, 2, 'UI Layout', 1, 40, 101, FALSE);
INSERT INTO project_tasks VALUES (4, 2, 'Campaign Setup', 3, 20, 102, FALSE);
INSERT INTO project_tasks VALUES (5, 3, 'Market Analysis', 2, 30, 104, FALSE);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INT DEFAULT 3;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_members ADD COLUMN hours_allocated INT;

UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE employee_id = 102;
UPDATE employees SET phone_number = '555-0103' WHERE employee_id = 103;
UPDATE employees SET phone_number = '555-0104' WHERE employee_id = 104;
UPDATE employees SET phone_number = '555-0105' WHERE employee_id = 105;

UPDATE departments SET internal_code = 'ENG-01' WHERE department_id = 1;
UPDATE departments SET internal_code = 'MKT-02' WHERE department_id = 2;
UPDATE departments SET internal_code = 'HR-03' WHERE department_id = 3;
UPDATE departments SET internal_code = 'SLS-04' WHERE department_id = 4;
UPDATE departments SET internal_code = 'RSH-05' WHERE department_id = 5;

UPDATE projects SET priority_level = 1 WHERE project_id = 1;
UPDATE projects SET priority_level = 2 WHERE project_id = 2;
UPDATE projects SET priority_level = 3 WHERE project_id = 3;

UPDATE project_tasks SET due_date = '2024-06-01' WHERE task_id = 1;
UPDATE project_tasks SET due_date = '2024-07-01' WHERE task_id = 2;
UPDATE project_tasks SET due_date = '2024-08-01' WHERE task_id = 3;
UPDATE project_tasks SET due_date = '2024-09-01' WHERE task_id = 4;
UPDATE project_tasks SET due_date = '2024-10-01' WHERE task_id = 5;

UPDATE project_members SET hours_allocated = 500 WHERE membership_id = 1;
UPDATE project_members SET hours_allocated = 300 WHERE membership_id = 2;
UPDATE project_members SET hours_allocated = 200 WHERE membership_id = 3;
UPDATE project_members SET hours_allocated = 150 WHERE membership_id = 4;

ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_description TEXT;
ALTER TABLE departments ADD COLUMN manager_id INT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE project_members ADD COLUMN performance_rating INT;

UPDATE employees SET emergency_contact = 'John Smith' WHERE employee_id = 101;
UPDATE employees SET emergency_contact = 'Mary Jones' WHERE employee_id = 102;
UPDATE employees SET emergency_contact = 'Sarah Brown' WHERE employee_id = 103;
UPDATE employees SET emergency_contact = 'Bruce Prince' WHERE employee_id = 104;
UPDATE employees SET emergency_contact = 'Emily Norton' WHERE employee_id = 105;

UPDATE projects SET project_description = 'Quantum compute research and development' WHERE project_id = 1;
UPDATE projects SET project_description = 'Public facing mobile application' WHERE project_id = 2;
UPDATE projects SET project_description = 'International expansion strategy' WHERE project_id = 3;

UPDATE departments SET manager_id = 101 WHERE department_id = 1;
UPDATE departments SET manager_id = 102 WHERE department_id = 2;
UPDATE departments SET manager_id = 105 WHERE department_id = 3;
UPDATE departments SET manager_id = 104 WHERE department_id = 4;
UPDATE departments SET manager_id = 103 WHERE department_id = 5;

UPDATE project_tasks SET dependency_task_id = 1 WHERE task_id = 2;
UPDATE project_tasks SET dependency_task_id = 3 WHERE task_id = 4;
UPDATE project_tasks SET dependency_task_id = 4 WHERE task_id = 5;

UPDATE project_members SET performance_rating = 5 WHERE membership_id = 1;
UPDATE project_members SET performance_rating = 4 WHERE membership_id = 2;
UPDATE project_members SET performance_rating = 4 WHERE membership_id = 3;
UPDATE project_members SET performance_rating = 3 WHERE membership_id = 4;

ALTER TABLE employees RENAME TO staff_directory;
ALTER TABLE staff_directory RENAME COLUMN first_name TO given_name;
ALTER TABLE staff_directory RENAME COLUMN last_name TO surname;

ALTER TABLE departments RENAME TO company_units;
ALTER TABLE company_units RENAME COLUMN department_name TO unit_name;

ALTER TABLE projects RENAME TO initiative_list;
ALTER TABLE initiative_list RENAME COLUMN project_name TO initiative_title;

ALTER TABLE project_tasks RENAME TO work_assignments;
ALTER TABLE work_assignments RENAME COLUMN task_name TO assignment_label;

ALTER TABLE project_members RENAME TO team_assignments;
ALTER TABLE team_assignments RENAME COLUMN membership_id TO assignment_uid;