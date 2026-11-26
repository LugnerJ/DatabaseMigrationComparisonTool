DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    performance_rating INTEGER
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id),
    priority_level INTEGER
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    joined_at DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    status VARCHAR(50),
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    notes TEXT
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Building B', 150000);

INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', '2020-01-15', 1, 85000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 1, 92000);

INSERT INTO projects (project_name, description, manager_id, priority_level) VALUES ('Alpha', 'Migration to Cloud', 1, 1);
INSERT INTO projects (project_name, description, manager_id, priority_level) VALUES ('Beta', 'Security Audit', 2, 2);

INSERT INTO project_tasks (project_id, title, status, assigned_to, estimated_hours) VALUES (1, 'Setup DB', 'Completed', 1, 40);
INSERT INTO project_tasks (project_id, title, status, assigned_to, estimated_hours) VALUES (1, 'Refactor Auth', 'In Progress', 2, 80);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(20) DEFAULT 'Medium';

INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Bob', 'Wilson', 'bob.wilson@corp.com', '2022-06-01', 2, 60000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', '2023-01-10', 2, 65000);

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Developer');

INSERT INTO project_tasks (project_id, title, status, assigned_to, estimated_hours) VALUES (2, 'Policy Review', 'Pending', 3, 20);
INSERT INTO project_tasks (project_id, title, status, assigned_to, estimated_hours) VALUES (2, 'Training Session', 'Pending', 4, 15);

UPDATE projects SET progress_percentage = 50 WHERE project_id = 1;
UPDATE projects SET progress_percentage = 10 WHERE project_id = 2;

UPDATE employees SET performance_rating = 5 WHERE employee_id = 1;
UPDATE employees SET performance_rating = 4 WHERE employee_id = 2;

UPDATE project_tasks SET status = 'Completed' WHERE task_id = 1;

ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);

INSERT INTO departments (name, location, budget) VALUES ('Finance', 'Building C', 200000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Charlie', 'Davis', 'charlie.davis@corp.com', '2023-05-15', 3, 75000);

ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 3, 'HR Advisor');

UPDATE employees SET office_room = '101' WHERE employee_id = 1;
UPDATE employees SET office_room = '102' WHERE employee_id = 2;
INSERT INTO project_tasks (project_id, title, status, assigned_to, estimated_hours) VALUES (1, 'Deployment', 'Pending', 1, 20);
UPDATE projects SET end_date = '2024-12-31' WHERE project_id = 1;

ALTER TABLE projects ADD COLUMN budget_limit NUMERIC(15, 2);
UPDATE projects SET budget_limit = 50000 WHERE project_id = 1;

INSERT INTO departments (name, location, budget) VALUES ('Operations', 'Building A', 300000);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
UPDATE project_tasks SET complexity_score = 5 WHERE task_id = 1;
UPDATE project_tasks SET complexity_score = 8 WHERE task_id = 2;
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Eve', 'Miller', 'eve.miller@corp.com', '2023-08-01', 1, 80000);

ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 5, 'QA Engineer');
UPDATE projects SET priority_level = 3 WHERE project_id = 2;
ALTER TABLE employees ADD COLUMN skills TEXT;
UPDATE employees SET skills = 'SQL, Python, Java' WHERE employee_id = 1;

INSERT INTO project_tasks (project_id, title, status, assigned_to, estimated_hours) VALUES (2, 'Vendor Negotiation', 'Pending', 4, 30);
UPDATE departments SET budget = 550000 WHERE department_id = 1;
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER REFERENCES employees(employee_id);
UPDATE projects SET project_lead_id = 1 WHERE project_id = 1;

INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Frank', 'Zappa', 'frank.zappa@corp.com', '2023-09-01', 3, 70000);
ALTER TABLE project_tasks ADD COLUMN is_urgent BOOLEAN DEFAULT FALSE;
UPDATE project_tasks SET is_urgent = TRUE WHERE task_id = 3;
UPDATE employees SET is_active = FALSE WHERE employee_id = 3;

INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 6, 'Finance Liaison');
UPDATE projects SET progress_percentage = 15 WHERE project_id = 2;
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
UPDATE project_tasks SET category = 'Development' WHERE project_id = 1;
INSERT INTO departments (name, location, budget) VALUES ('IT Support', 'Building A', 100000);

UPDATE projects SET description = 'Updated description for cloud migration' WHERE project_id = 1;
UPDATE employees SET salary = 95000 WHERE employee_id = 2;
ALTER TABLE project_tasks ADD COLUMN dependencies TEXT;
UPDATE project_tasks SET dependencies = 'Task 1' WHERE task_id = 2;

INSERT INTO project_tasks (project_id, title, status, assigned_to, estimated_hours) VALUES (1, 'Documentation', 'Pending', 5, 20);
UPDATE departments SET location = 'Building D' WHERE department_id = 3;
UPDATE employees SET office_room = '201' WHERE employee_id = 5;
UPDATE projects SET start_date = '2024-01-01' WHERE project_id = 2;
UPDATE project_tasks SET complexity_score = 3 WHERE task_id = 3;

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Lead Developer');
UPDATE employees SET skills = 'Project Management' WHERE employee_id = 2;
UPDATE departments SET budget = 160000 WHERE department_id = 2;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
UPDATE employees SET emergency_contact = 'Jane Doe' WHERE employee_id = 1;

INSERT INTO projects (project_name, description, manager_id, priority_level) VALUES ('Gamma', 'Office Renovation', 3, 3);
UPDATE projects SET progress_percentage = 0 WHERE project_id = 3;
UPDATE project_tasks SET status = 'In Progress' WHERE task_id = 4;
UPDATE departments SET is_active = TRUE WHERE department_id = 4;
UPDATE employees SET salary = 77000 WHERE employee_id = 6;
ALTER TABLE project_tasks ADD COLUMN review_needed BOOLEAN DEFAULT FALSE;

UPDATE project_tasks SET review_needed = TRUE WHERE task_id = 2;
INSERT INTO project_members (project_id, employee_id, role) VALUES (3, 6, 'Finance Oversight');
UPDATE projects SET budget_limit = 100000 WHERE project_id = 3;
UPDATE employees SET emergency_contact = 'John Doe' WHERE employee_id = 2;
UPDATE project_tasks SET category = 'Admin' WHERE task_id = 3;
UPDATE departments SET manager_id = 6 WHERE department_id = 3;
UPDATE projects SET end_date = '2024-06-01' WHERE project_id = 3;
UPDATE employees SET office_room = '103' WHERE employee_id = 6;
UPDATE projects SET project_lead_id = 6 WHERE project_id = 3;
UPDATE project_tasks SET is_urgent = TRUE WHERE task_id = 4;
UPDATE employees SET skills = 'Accounting, Audit' WHERE employee_id = 6;
UPDATE departments SET name = 'Finance and Audit' WHERE department_id = 3;
UPDATE project_tasks SET review_needed = FALSE WHERE task_id = 4;
UPDATE projects SET priority_level = 1 WHERE project_id = 3;
UPDATE employees SET performance_rating = 5 WHERE employee_id = 6;
UPDATE project_tasks SET dependencies = 'None' WHERE task_id = 4;
UPDATE projects SET description = 'Refurbish Office Space' WHERE project_id = 3;
UPDATE departments SET budget = 250000 WHERE department_id = 3;
UPDATE employees SET salary = 78000 WHERE employee_id = 6;
UPDATE project_tasks SET complexity_score = 4 WHERE task_id = 4;
UPDATE projects SET progress_percentage = 5 WHERE project_id = 3;
UPDATE employees SET is_active = TRUE WHERE employee_id = 3;
UPDATE project_tasks SET status = 'Completed' WHERE task_id = 3;
UPDATE departments SET is_active = TRUE WHERE department_id = 1;
UPDATE projects SET start_date = '2024-02-01' WHERE project_id = 3;
UPDATE employees SET emergency_contact = 'Bob Wilson' WHERE employee_id = 3;
UPDATE project_tasks SET category = 'Financial' WHERE task_id = 4;
UPDATE project_tasks SET review_needed = TRUE WHERE task_id = 4;
UPDATE projects SET budget_limit = 120000 WHERE project_id = 3;
UPDATE employees SET office_room = '301' WHERE employee_id = 3;
UPDATE project_tasks SET dependencies = 'Task 3' WHERE task_id = 4;
UPDATE projects SET project_lead_id = 3 WHERE project_id = 3;
UPDATE employees SET skills = 'HR Specialist' WHERE employee_id = 3;
UPDATE departments SET name = 'Human Resources' WHERE department_id = 2;
UPDATE project_tasks SET complexity_score = 6 WHERE task_id = 4;
UPDATE projects SET priority_level = 2 WHERE project_id = 3;
UPDATE employees SET performance_rating = 4 WHERE employee_id = 3;
UPDATE project_tasks SET status = 'In Progress' WHERE task_id = 4;
UPDATE departments SET budget = 170000 WHERE department_id = 2;
UPDATE employees SET salary = 62000 WHERE employee_id = 3;
UPDATE projects SET progress_percentage = 20 WHERE project_id = 3;
UPDATE project_tasks SET category = 'Financial Planning' WHERE task_id = 4;
UPDATE project_tasks SET review_needed = FALSE WHERE task_id = 4;
UPDATE projects SET description = 'Modernize Workspace' WHERE project_id = 3;
UPDATE departments SET location = 'Building E' WHERE department_id = 2;
UPDATE employees SET emergency_contact = 'Alice Brown' WHERE employee_id = 4;
UPDATE project_tasks SET complexity_score = 7 WHERE task_id = 4;
UPDATE projects SET start_date = '2024-02-15' WHERE project_id = 3;
UPDATE employees SET office_room = '305' WHERE employee_id = 4;
UPDATE project_tasks SET dependencies = 'Task 3, Task 4' WHERE task_id = 4;
UPDATE projects SET project_lead_id = 3 WHERE project_id = 3;
UPDATE employees SET skills = 'HR Admin' WHERE employee_id = 4;
UPDATE departments SET name = 'HR Operations' WHERE department_id = 2;
UPDATE project_tasks SET complexity_score = 5 WHERE task_id = 4;
UPDATE projects SET priority_level = 2 WHERE project_id = 3;
UPDATE employees SET performance_rating = 5 WHERE employee_id = 4;
UPDATE project_tasks SET status = 'Completed' WHERE task_id = 4;
UPDATE departments SET budget = 180000 WHERE department_id = 2;
UPDATE employees SET salary = 67000 WHERE employee_id = 4;
UPDATE projects SET progress_percentage = 100 WHERE project_id = 3;
UPDATE project_tasks SET category = 'Finalized' WHERE task_id = 4;
UPDATE project_tasks SET review_needed = TRUE WHERE task_id = 4;
UPDATE projects SET description = 'Office Project Complete' WHERE project_id = 3