DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS staff_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    established_date DATE,
    head_of_department VARCHAR(100)
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget INTEGER,
    manager_id INTEGER REFERENCES employees(employee_id),
    status VARCHAR(20)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(100),
    priority INTEGER,
    due_date DATE,
    assigned_to INTEGER REFERENCES employees(employee_id),
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50),
    hours_allocated INTEGER
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE staff_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO staff_user;
GRANT SELECT ON employees TO staff_user;
GRANT SELECT ON projects TO staff_user;
GRANT SELECT, UPDATE ON tasks TO staff_user;
GRANT SELECT ON project_assignments TO staff_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, '2020-01-01', 'Alice Smith');
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 200000.00, '2020-06-01', 'Bob Jones');
INSERT INTO employees VALUES (101, 'John', 'Doe', 'j.doe@company.com', '2021-01-15', 1, 85000, 'Senior Engineer');
INSERT INTO employees VALUES (102, 'Jane', 'Roe', 'j.roe@company.com', '2021-02-20', 1, 95000, 'Lead Engineer');
INSERT INTO projects VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 100000, 102, 'Active');
INSERT INTO tasks VALUES (1, 1, 'Infrastructure Setup', 1, '2023-03-01', 101, 40);
INSERT INTO project_assignments VALUES (1, 1, 101, 'Developer', 40);

INSERT INTO departments VALUES (3, 'HR', 'Building C', 100000.00, '2021-01-01', 'Eve White');
INSERT INTO employees VALUES (103, 'Charlie', 'Brown', 'c.brown@company.com', '2022-03-01', 2, 60000, 'Analyst');
INSERT INTO employees VALUES (104, 'David', 'Wilson', 'd.wilson@company.com', '2022-04-01', 1, 75000, 'QA Engineer');
INSERT INTO projects VALUES (2, 'Brand Overhaul', '2023-05-01', '2023-10-01', 50000, 103, 'Planned');
INSERT INTO tasks VALUES (2, 2, 'Market Research', 2, '2023-06-01', 103, 20);
INSERT INTO project_assignments VALUES (2, 2, 103, 'Analyst', 20);
INSERT INTO departments VALUES (4, 'Sales', 'Building D', 300000.00, '2019-01-01', 'Frank Black');
INSERT INTO employees VALUES (105, 'Grace', 'Hopper', 'g.hopper@company.com', '2020-05-01', 1, 120000, 'Architect');
INSERT INTO projects VALUES (3, 'AI Research', '2024-01-01', '2025-01-01', 500000, 105, 'Initiated');
INSERT INTO tasks VALUES (3, 3, 'Data Modeling', 1, '2024-03-01', 105, 120);
INSERT INTO project_assignments VALUES (3, 3, 105, 'Lead', 120);
INSERT INTO departments VALUES (5, 'Legal', 'Building E', 150000.00, '2020-02-01', 'Hank Green');
INSERT INTO employees VALUES (106, 'Ivy', 'Sun', 'i.sun@company.com', '2021-08-01', 5, 90000, 'Counsel');
INSERT INTO projects VALUES (4, 'Audit Compliance', '2023-09-01', '2023-11-01', 25000, 106, 'Active');
INSERT INTO tasks VALUES (4, 4, 'Compliance Review', 1, '2023-10-15', 106, 30);
INSERT INTO project_assignments VALUES (4, 4, 106, 'Lead', 30);
INSERT INTO departments VALUES (6, 'Finance', 'Building F', 400000.00, '2018-05-01', 'Jack Frost');
INSERT INTO employees VALUES (107, 'Kelly', 'Clark', 'k.clark@company.com', '2020-09-01', 6, 80000, 'Accountant');
INSERT INTO projects VALUES (5, 'Budget Audit', '2023-11-01', '2024-02-01', 10000, 107, 'Active');
INSERT INTO tasks VALUES (5, 5, 'Data Entry', 3, '2023-12-01', 107, 10);
INSERT INTO project_assignments VALUES (5, 5, 107, 'Lead', 10);
INSERT INTO departments VALUES (7, 'Support', 'Building G', 50000.00, '2022-01-01', 'Leo King');
INSERT INTO employees VALUES (108, 'Mia', 'Stone', 'm.stone@company.com', '2022-06-01', 7, 45000, 'Agent');
INSERT INTO projects VALUES (6, 'Ticket System', '2023-12-01', '2024-06-01', 20000, 108, 'Active');
INSERT INTO tasks VALUES (6, 6, 'Ticket Migration', 2, '2024-02-01', 108, 50);
INSERT INTO project_assignments VALUES (6, 6, 108, 'Lead', 50);
INSERT INTO departments VALUES (8, 'R&D', 'Building H', 800000.00, '2017-01-01', 'Nora Day');
INSERT INTO employees VALUES (109, 'Oscar', 'Wilde', 'o.wilde@company.com', '2019-10-01', 8, 110000, 'Researcher');
INSERT INTO projects VALUES (7, 'Hardware Prototype', '2024-02-01', '2025-02-01', 300000, 109, 'Planned');
INSERT INTO tasks VALUES (7, 7, 'Circuit Design', 1, '2024-06-01', 109, 200);
INSERT INTO project_assignments VALUES (7, 7, 109, 'Lead', 200);
INSERT INTO departments VALUES (9, 'Ops', 'Building I', 200000.00, '2021-03-01', 'Paul Allen');
INSERT INTO employees VALUES (110, 'Quinn', 'Fabray', 'q.fabray@company.com', '2021-09-01', 9, 70000, 'Ops Manager');
INSERT INTO projects VALUES (8, 'Infrastructure Upgrade', '2024-04-01', '2024-09-01', 150000, 110, 'Planned');
INSERT INTO tasks VALUES (8, 8, 'Server Migration', 1, '2024-07-01', 110, 80);
INSERT INTO project_assignments VALUES (8, 8, 110, 'Lead', 80);
INSERT INTO departments VALUES (10, 'Security', 'Building J', 250000.00, '2020-11-01', 'Ruth Lang');
INSERT INTO employees VALUES (111, 'Sam', 'Vimes', 's.vimes@company.com', '2020-12-01', 10, 85000, 'Chief');
INSERT INTO projects VALUES (9, 'Security Assessment', '2024-05-01', '2024-08-01', 50000, 111, 'Planned');
INSERT INTO tasks VALUES (9, 9, 'Penetration Test', 1, '2024-07-15', 111, 40);
INSERT INTO project_assignments VALUES (9, 9, 111, 'Lead', 40);
INSERT INTO departments VALUES (11, 'Design', 'Building K', 120000.00, '2021-05-01', 'Tom Ford');
INSERT INTO employees VALUES (112, 'Uma', 'Thurman', 'u.thurman@company.com', '2022-01-01', 11, 75000, 'Designer');
INSERT INTO projects VALUES (10, 'UI Refresh', '2024-06-01', '2024-12-01', 40000, 112, 'Planned');
INSERT INTO tasks VALUES (10, 10, 'Design Mockups', 2, '2024-08-01', 112, 60);
INSERT INTO project_assignments VALUES (10, 10, 112, 'Lead', 60)