DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    priority INTEGER,
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200),
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer;
GRANT SELECT ON employees TO developer;
GRANT SELECT ON projects TO developer;
GRANT SELECT, UPDATE ON tasks TO developer;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000, CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (2, 'HR', 'Building B', 100000, CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (3, 'Sales', 'Building C', 250000, CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (4, 'Marketing', 'Building D', 150000, CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (5, 'Support', 'Building E', 120000, CURRENT_TIMESTAMP, TRUE);

INSERT INTO employees VALUES (101, 'John', 'Doe', 'john@company.com', '2020-01-01', 1, 80000, 'Lead Dev');
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jane@company.com', '2020-02-01', 1, 75000, 'Developer');
INSERT INTO employees VALUES (103, 'Bob', 'Brown', 'bob@company.com', '2020-03-01', 2, 60000, 'Recruiter');
INSERT INTO employees VALUES (104, 'Alice', 'White', 'alice@company.com', '2020-04-01', 3, 70000, 'Sales Rep');
INSERT INTO employees VALUES (105, 'Charlie', 'Green', 'charlie@company.com', '2020-05-01', 4, 65000, 'Marketing');

INSERT INTO projects VALUES (501, 'Data Migration', '2023-01-01', '2023-12-31', 'Active', 1, 101);
INSERT INTO projects VALUES (502, 'UI Revamp', '2023-02-01', '2023-06-30', 'Pending', 2, 101);
INSERT INTO projects VALUES (503, 'Cloud Transition', '2023-03-01', '2024-03-01', 'Active', 1, 102);

INSERT INTO tasks VALUES (1001, 501, 'Setup DB', '2023-02-01', TRUE, 20);
INSERT INTO tasks VALUES (1002, 501, 'Write Schemas', '2023-03-01', FALSE, 40);
INSERT INTO tasks VALUES (1003, 502, 'Draft UI', '2023-04-01', FALSE, 30);
INSERT INTO tasks VALUES (1004, 503, 'Migrate App', '2023-05-01', FALSE, 100);

INSERT INTO project_assignments VALUES (1, 101, 501, 'Lead');
INSERT INTO project_assignments VALUES (2, 102, 502, 'Support');
INSERT INTO project_assignments VALUES (3, 101, 503, 'Lead');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN severity_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;

INSERT INTO departments (dept_id, dept_name, location, budget, internal_code) VALUES (6, 'IT Operations', 'Building F', 300000, 'OPS01');
INSERT INTO departments (dept_id, dept_name, location, budget, internal_code) VALUES (7, 'Finance', 'Building G', 200000, 'FIN01');
INSERT INTO departments (dept_id, dept_name, location, budget, internal_code) VALUES (8, 'Legal', 'Building H', 150000, 'LEG01');
INSERT INTO departments (dept_id, dept_name, location, budget, internal_code) VALUES (9, 'R&D', 'Building I', 600000, 'RD01');
INSERT INTO departments (dept_id, dept_name, location, budget, internal_code) VALUES (10, 'Admin', 'Building J', 50000, 'ADM01');

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, job_title, phone_number) VALUES (106, 'Dave', 'Black', 'dave@company.com', '2021-01-01', 6, 90000, 'SysAdmin', '555-0101');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, job_title, phone_number) VALUES (107, 'Eve', 'Grey', 'eve@company.com', '2021-02-01', 7, 95000, 'Accountant', '555-0102');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, job_title, phone_number) VALUES (108, 'Frank', 'Blue', 'frank@company.com', '2021-03-01', 8, 100000, 'Lawyer', '555-0103');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, job_title, phone_number) VALUES (109, 'Grace', 'Red', 'grace@company.com', '2021-04-01', 9, 110000, 'Researcher', '555-0104');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, job_title, phone_number) VALUES (110, 'Heidi', 'Gold', 'heidi@company.com', '2021-05-01', 10, 55000, 'Admin Assistant', '555-0105');

INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority, manager_id, description) VALUES (504, 'Server Upgrade', '2023-06-01', '2023-09-01', 'Planned', 2, 106, 'Upgrade server rack');
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority, manager_id, description) VALUES (505, 'Budget Audit', '2023-07-01', '2023-10-01', 'Planned', 3, 107, 'Review yearly spend');
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority, manager_id, description) VALUES (506, 'Policy Update', '2023-08-01', '2023-11-01', 'Planned', 4, 108, 'Update legal docs');
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority, manager_id, description) VALUES (507, 'New Product Dev', '2023-09-01', '2024-09-01', 'Planned', 1, 109, 'Innovative product');
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority, manager_id, description) VALUES (508, 'Office Move', '2023-10-01', '2023-12-01', 'Planned', 5, 110, 'Move to new building');

INSERT INTO tasks (task_id, project_id, task_name, due_date, completed, estimated_hours, severity_level) VALUES (1005, 504, 'Buy RAM', '2023-06-15', FALSE, 5, 1);
INSERT INTO tasks (task_id, project_id, task_name, due_date, completed, estimated_hours, severity_level) VALUES (1006, 505, 'Print Reports', '2023-07-15', FALSE, 10, 2);
INSERT INTO tasks (task_id, project_id, task_name, due_date, completed, estimated_hours, severity_level) VALUES (1007, 506, 'Draft Clauses', '2023-08-15', FALSE, 20, 3);
INSERT INTO tasks (task_id, project_id, task_name, due_date, completed, estimated_hours, severity_level) VALUES (1008, 507, 'Market Study', '2023-09-15', FALSE, 50, 1);
INSERT INTO tasks (task_id, project_id, task_name, due_date, completed, estimated_hours, severity_level) VALUES (1009, 508, 'Book Movers', '2023-10-15', FALSE, 2, 4);

INSERT INTO project_assignments (assignment_id, emp_id, project_id, role, assigned_at, is_active) VALUES (4, 106, 504, 'Lead', CURRENT_TIMESTAMP, TRUE);
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role, assigned_at, is_active) VALUES (5, 107, 505, 'Auditor', CURRENT_TIMESTAMP, TRUE);
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role, assigned_at, is_active) VALUES (6, 108, 506, 'Legal Counsel', CURRENT_TIMESTAMP, TRUE);
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role, assigned_at, is_active) VALUES (7, 109, 507, 'Lead', CURRENT_TIMESTAMP, TRUE);
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role, assigned_at, is_active) VALUES (8, 110, 508, 'Admin', CURRENT_TIMESTAMP, TRUE);

ALTER TABLE employees ADD COLUMN office_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN hours_worked INTEGER DEFAULT 0;

INSERT INTO departments (dept_id, dept_name, location, budget, internal_code, manager_email) VALUES (11, 'Security', 'Building K', 200000, 'SEC01', 'sec@company.com');
INSERT INTO departments (dept_id, dept_name, location, budget, internal_code, manager_email) VALUES (12, 'Logistics', 'Building L', 150000, 'LOG01', 'log@company.com');
INSERT INTO departments (dept_id, dept_name, location, budget, internal_code, manager_email) VALUES (13, 'Public Relations', 'Building M', 100000, 'PR01', 'pr@company.com');
INSERT INTO departments (dept_id, dept_name, location, budget, internal_code, manager_email) VALUES (14, 'Customer Success', 'Building N', 180000, 'CS01', 'cs@company.com');
INSERT INTO departments (dept_id, dept_name, location, budget, internal_code, manager_email) VALUES (15, 'Quality Assurance', 'Building O', 140000, 'QA01', 'qa@company.com');

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, job_title, phone_number, office_number) VALUES (111, 'Ivy', 'Silver', 'ivy@company.com', '2022-01-01', 11, 85000, 'Security Guard', '555-0201', 'K-101');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, job_title, phone_number, office_number) VALUES (112, 'Jack', 'Stone', 'jack@company.com', '2022-02-01', 12, 75000, 'Logistics Coord', '555-0202', 'L-101');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, job_title, phone_number, office_number) VALUES (113, 'Kelly', 'Copper', 'kelly@company.com', '2022-03-01', 13, 70000, 'PR Manager', '555-0203', 'M-101');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, job_title, phone_number, office_number) VALUES (114, 'Leo', 'Bronze', 'leo@company.com', '2022-04-01', 14, 65000, 'CS Agent', '555-0204', 'N-101');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, job_title, phone_number, office_number) VALUES (115, 'Mia', 'Iron', 'mia@company.com', '2022-05-01', 15, 75000, 'QA Tester', '555-0205', 'O-101');

INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority, manager_id, description, budget_estimate) VALUES (509, 'Building Security', '2023-11-01', '2024-01-01', 'New', 3, 111, 'Install cameras', 50000);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority, manager_id, description, budget_estimate) VALUES (510, 'Delivery Optimization', '2023-12-01', '2024-02-01', 'New', 2, 112, 'Route planning', 30000);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority, manager_id, description, budget_estimate) VALUES (511, 'Press Release', '2024-01-01', '2024-01-15', 'New', 4, 113, 'Launch PR', 10000);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority, manager_id, description, budget_estimate) VALUES (512, 'Customer Survey', '2024-02-01', '2024-03-01', 'New', 3, 114, 'Gather feedback', 5000);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority, manager_id, description, budget_estimate) VALUES (513, 'Test Automation', '2024-03-01', '2024-06-01', 'New', 1, 115, 'Automate scripts', 20000);

INSERT INTO tasks (task_id, project_id, task_name, due_date, completed, estimated_hours, severity_level, priority_label) VALUES (1010, 509, 'Order Cams', '2023-11-15', FALSE, 10, 1, 'High');
INSERT INTO tasks (task_id, project_id, task_name, due_date, completed, estimated_hours, severity_level, priority_label) VALUES (1011, 510, 'Optimize Routes', '2023-12-15', FALSE, 20, 2, 'Medium');
INSERT INTO tasks (task_id, project_id, task_name, due_date, completed, estimated_hours, severity_level, priority_label) VALUES (1012, 511, 'Draft Article', '2024-01-05', FALSE, 5, 3, 'Low');
INSERT INTO tasks (task_id, project_id, task_name, due_date, completed, estimated_hours, severity_level, priority_label) VALUES (1013, 512, 'Email Clients', '2024-02-15', FALSE, 15, 2, 'Medium');
INSERT INTO tasks (task_id, project_id, task_name, due_date, completed, estimated_hours, severity_level, priority_label) VALUES (1014, 513, 'Run Scripts', '2024-03-15', FALSE, 40, 1, 'High');

INSERT INTO project_assignments (assignment_id, emp_id, project_id, role, assigned_at, is_active, hours_worked) VALUES (9, 111, 509, 'Head', CURRENT_TIMESTAMP, TRUE, 0);
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role, assigned_at, is_active, hours_worked) VALUES (10, 112, 510, 'Lead', CURRENT_TIMESTAMP, TRUE, 0);
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role, assigned_at, is_active, hours_worked) VALUES (11, 113, 511, 'Lead', CURRENT_TIMESTAMP, TRUE, 0);
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role, assigned_at, is_active, hours_worked) VALUES (12, 114, 512, 'Lead', CURRENT_TIMESTAMP, TRUE, 0);
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role, assigned_at, is_active, hours_worked) VALUES (13, 115, 513, 'Lead', CURRENT_TIMESTAMP, TRUE, 0)