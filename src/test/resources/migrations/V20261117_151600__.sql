DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_assignments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS office_locations;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE office_locations (
    location_id INTEGER PRIMARY KEY,
    building_name VARCHAR(255) NOT NULL,
    floor_level INTEGER,
    city VARCHAR(100),
    zip_code VARCHAR(20)
);

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location_id INTEGER REFERENCES office_locations(location_id)
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE department_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    dept_id INTEGER REFERENCES departments(dept_id),
    role_description TEXT
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    hours_allocated INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    priority INTEGER,
    due_date DATE
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON office_locations TO analyst_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON department_assignments TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_members TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_user;
GRANT SELECT ON employees TO manager_user;

ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE office_locations ADD COLUMN latitude DOUBLE PRECISION;
ALTER TABLE office_locations ADD COLUMN longitude DOUBLE PRECISION;
ALTER TABLE project_tasks ADD COLUMN estimated_days INTEGER;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE project_members ADD COLUMN assigned_role VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_estimate INTEGER;

INSERT INTO office_locations VALUES (1, 'Tech Hub Alpha', 1, 'San Francisco', '94105', 37.7749, -122.4194);
INSERT INTO office_locations VALUES (2, 'Innovation Wing', 2, 'Austin', '78701', 30.2672, -97.7431);
INSERT INTO departments VALUES (10, 'Engineering', 5000000.00, 1, 'ENG01', 100);
INSERT INTO departments VALUES (20, 'Marketing', 2000000.00, 2, 'MKT01', 200);
INSERT INTO employees VALUES (100, 'John', 'Doe', 'jdoe@corp.com', '2020-01-01', 95000, 10, TRUE, 'A');
INSERT INTO employees VALUES (200, 'Jane', 'Smith', 'jsmith@corp.com', '2021-05-15', 88000, 20, TRUE, 'B');
INSERT INTO projects VALUES (500, 'Alpha Stream', '2023-01-01', '2023-12-31', 'ACTIVE', 1, 150000);
INSERT INTO project_tasks VALUES (900, 500, 'Initial Setup', 1, '2023-02-01', 5);
INSERT INTO project_tasks VALUES (901, 500, 'Database Migration', 2, '2023-03-01', 10);
INSERT INTO project_tasks VALUES (902, 500, 'API Integration', 1, '2023-04-01', 15);
INSERT INTO project_tasks VALUES (903, 500, 'UI Development', 3, '2023-05-01', 20);
INSERT INTO project_tasks VALUES (904, 500, 'User Testing', 2, '2023-06-01', 10);
INSERT INTO project_tasks VALUES (905, 500, 'Beta Release', 1, '2023-07-01', 5);
INSERT INTO project_tasks VALUES (906, 500, 'Bug Squashing', 3, '2023-08-01', 10);
INSERT INTO project_tasks VALUES (907, 500, 'Code Review', 2, '2023-09-01', 5);
INSERT INTO project_tasks VALUES (908, 500, 'Deployment', 1, '2023-10-01', 2);
INSERT INTO project_tasks VALUES (909, 500, 'Documentation', 3, '2023-11-01', 5);
INSERT INTO project_tasks VALUES (910, 500, 'Final Signoff', 1, '2023-12-01', 1);

INSERT INTO project_members VALUES (1, 500, 100, 40, 'Lead Architect');
INSERT INTO project_members VALUES (2, 500, 200, 20, 'Product Manager');

UPDATE employees SET salary = salary * 1.05 WHERE dept_id = 10;
UPDATE projects SET status = 'COMPLETED' WHERE end_date < CURRENT_DATE;
UPDATE departments SET budget = budget + 100000 WHERE dept_name = 'Engineering';

DELETE FROM project_tasks WHERE priority > 5;
DELETE FROM project_members WHERE hours_allocated = 0;