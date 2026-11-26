DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    department_code VARCHAR(10)
);

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100),
    location VARCHAR(100),
    budget NUMERIC(15, 2)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id),
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50),
    joined_date DATE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    priority INTEGER,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER
);

GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO departments VALUES (3, 'Human Resources', 'Building C', 150000.00);

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000.00, TRUE, 'D01');
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 72000.00, TRUE, 'D01');
INSERT INTO employees VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', '2022-07-10', 65000.00, TRUE, 'D02');

INSERT INTO projects VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 101, 'In Progress');
INSERT INTO projects VALUES (2, 'Marketing Automation', '2023-02-01', '2023-11-30', 103, 'Planned');

INSERT INTO project_tasks VALUES (1, 1, 'Analyze legacy systems', 102, 1, '2023-02-28 17:00:00', FALSE, 40, 10);
INSERT INTO project_tasks VALUES (2, 1, 'Setup production cluster', 101, 1, '2023-04-15 17:00:00', FALSE, 80, 0);
INSERT INTO project_tasks VALUES (3, 2, 'Design campaign layout', 103, 2, '2023-03-30 17:00:00', FALSE, 20, 5);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN estimated_budget NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN notes TEXT;

UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE employee_id = 102;
UPDATE employees SET phone_number = '555-0103' WHERE employee_id = 103;

UPDATE projects SET priority_level = 1, estimated_budget = 100000.00 WHERE project_id = 1;
UPDATE projects SET priority_level = 2, estimated_budget = 50000.00 WHERE project_id = 2;

UPDATE project_tasks SET notes = 'Focus on database performance' WHERE task_id = 1;
UPDATE project_tasks SET notes = 'Use multi-AZ architecture' WHERE task_id = 2;
UPDATE project_tasks SET notes = 'Target audience: B2B segment' WHERE task_id = 3;

INSERT INTO project_members VALUES (1, 1, 101, 'Lead Architect', '2023-01-01');
INSERT INTO project_members VALUES (2, 1, 102, 'Developer', '2023-01-10');
INSERT INTO project_members VALUES (3, 2, 103, 'Marketing Lead', '2023-02-01');

INSERT INTO departments (department_id, department_name, location, budget, manager_name) VALUES (4, 'Sales', 'Building D', 300000.00, 'Diana Prince');
INSERT INTO departments (department_id, department_name, location, budget, manager_name) VALUES (5, 'Legal', 'Building E', 100000.00, 'Harvey Specter');

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, is_active, department_code, phone_number, emergency_contact) VALUES (104, 'Diana', 'Prince', 'diana@company.com', '2019-05-20', 95000.00, TRUE, 'D04', '555-0404', 'Bruce Wayne');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, is_active, department_code, phone_number, emergency_contact) VALUES (105, 'Harvey', 'Specter', 'harvey@company.com', '2018-09-12', 120000.00, TRUE, 'D05', '555-0505', 'Mike Ross');

UPDATE project_tasks SET assigned_to = 101 WHERE project_id = 2;
UPDATE project_tasks SET estimated_hours = estimated_hours + 10 WHERE priority = 1;

INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, priority, due_date, is_completed, estimated_hours, actual_hours, notes) VALUES (4, 1, 'Final UAT testing', 102, 1, '2023-12-01 17:00:00', FALSE, 60, 0, 'Must cover edge cases');
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, priority, due_date, is_completed, estimated_hours, actual_hours, notes) VALUES (5, 2, 'Vendor coordination', 103, 3, '2023-10-15 17:00:00', FALSE, 15, 0, 'Call vendor at 10 AM');

UPDATE projects SET status = 'Completed' WHERE end_date < '2023-12-31' AND status != 'Completed';
UPDATE employees SET salary = salary * 1.05 WHERE hire_date < '2020-01-01';
UPDATE departments SET budget = budget * 0.95 WHERE department_name = 'Marketing';

-- End of migration script logic