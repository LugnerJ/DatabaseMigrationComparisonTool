DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    description TEXT,
    start_date DATE,
    deadline DATE,
    manager_id INTEGER REFERENCES employees(id),
    priority INTEGER DEFAULT 1
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    status VARCHAR(50),
    estimated_hours INTEGER,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(id)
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
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Building C', 150000.00);
INSERT INTO departments (name, location, budget) VALUES ('Finance', 'Building D', 300000.00);
INSERT INTO departments (name, location, budget) VALUES ('Operations', 'Building E', 400000.00);

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Johnson', 'bob@company.com', 1, 85000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Charlie', 'Davis', 'charlie@company.com', 2, 75000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Diana', 'Evans', 'diana@company.com', 3, 70000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Edward', 'Brown', 'edward@company.com', 4, 90000);

INSERT INTO projects (title, description, start_date, manager_id) VALUES ('Alpha Phase', 'Development of core engine', '2023-01-01', 1);
INSERT INTO projects (title, description, start_date, manager_id) VALUES ('Beta Release', 'Customer testing cycle', '2023-06-01', 2);
INSERT INTO projects (title, description, start_date, manager_id) VALUES ('Gamma Launch', 'Public rollout', '2023-12-01', 3);

INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Requirement Analysis', 'Completed', 40);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'System Design', 'In Progress', 80);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (2, 'Quality Assurance', 'Pending', 60);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;

INSERT INTO departments (name, location, budget) VALUES ('Logistics', 'Building F', 200000.00);
INSERT INTO departments (name, location, budget) VALUES ('Support', 'Building G', 120000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Building H', 350000.00);
INSERT INTO departments (name, location, budget) VALUES ('IT', 'Building I', 600000.00);
INSERT INTO departments (name, location, budget) VALUES ('Security', 'Building J', 180000.00);
INSERT INTO departments (name, location, budget) VALUES ('Research', 'Building K', 900000.00);
INSERT INTO departments (name, location, budget) VALUES ('Legal', 'Building L', 150000.00);
INSERT INTO departments (name, location, budget) VALUES ('Facilities', 'Building M', 100000.00);
INSERT INTO departments (name, location, budget) VALUES ('Compliance', 'Building N', 110000.00);
INSERT INTO departments (name, location, budget) VALUES ('Training', 'Building O', 90000.00);

UPDATE employees SET salary = salary * 1.05 WHERE salary < 80000;
UPDATE projects SET completion_percentage = 25 WHERE id = 1;
UPDATE projects SET completion_percentage = 10 WHERE id = 2;
UPDATE project_tasks SET status = 'Completed' WHERE estimated_hours < 50;

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 3, 'Analyst');

ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(200);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER DEFAULT 3;

INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (3, 'Strategy Meeting', 'Pending', 10);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (3, 'Documentation', 'Pending', 20);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (2, 'Bug Fixing', 'In Progress', 50);

UPDATE employees SET phone_number = '555-0101' WHERE id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE id = 3;
UPDATE employees SET phone_number = '555-0104' WHERE id = 4;
UPDATE employees SET phone_number = '555-0105' WHERE id = 5;

UPDATE projects SET category = 'Internal' WHERE id = 1;
UPDATE projects SET category = 'Client' WHERE id = 2;
UPDATE projects SET category = 'Research' WHERE id = 3;

INSERT INTO departments (name, location, budget) VALUES ('Design', 'Building P', 150000.00);
INSERT INTO departments (name, location, budget) VALUES ('Analytics', 'Building Q', 220000.00);
INSERT INTO departments (name, location, budget) VALUES ('UX', 'Building R', 180000.00);
INSERT INTO departments (name, location, budget) VALUES ('DevOps', 'Building S', 320000.00);
INSERT INTO departments (name, location, budget) VALUES ('Publicity', 'Building T', 130000.00);

UPDATE employees SET office_room = '101' WHERE id = 1;
UPDATE employees SET office_room = '102' WHERE id = 2;
UPDATE employees SET office_room = '201' WHERE id = 3;
UPDATE employees SET office_room = '202' WHERE id = 4;
UPDATE employees SET office_room = '301' WHERE id = 5;

INSERT INTO project_members (project_id, employee_id, role) VALUES (3, 4, 'Consultant');
INSERT INTO project_members (project_id, employee_id, role) VALUES (3, 5, 'Advisor');
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Deployment', 'Pending', 30);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (2, 'Review', 'Pending', 15);