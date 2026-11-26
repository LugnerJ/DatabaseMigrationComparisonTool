DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    performance_score INTEGER,
    office_phone VARCHAR(50)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP,
    estimated_hours DECIMAL(10, 2),
    completed BOOLEAN DEFAULT FALSE,
    status_code VARCHAR(20)
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    project_name VARCHAR(255),
    assigned_date DATE,
    notes TEXT
);

CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 200000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 150000.00, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 300000.00, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Finance', 250000.00, 'Building E');

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, performance_score) 
VALUES (1, 'John', 'Doe', 'john.doe@company.com', '2020-01-15', 85000.00, 9);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, performance_score) 
VALUES (1, 'Jane', 'Smith', 'jane.smith@company.com', '2019-05-22', 92000.00, 8);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, performance_score) 
VALUES (2, 'Bob', 'Brown', 'bob.brown@company.com', '2021-03-10', 70000.00, 7);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, performance_score) 
VALUES (3, 'Alice', 'White', 'alice.white@company.com', '2018-11-01', 75000.00, 9);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, performance_score) 
VALUES (4, 'Charlie', 'Black', 'charlie.black@company.com', '2022-07-20', 65000.00, 6);

INSERT INTO tasks (employee_id, title, description, priority, due_date, estimated_hours, status_code) 
VALUES (1, 'Database Migration', 'Migrate production data', 1, '2024-12-31 23:59:59', 40.0, 'IN_PROG');
INSERT INTO tasks (employee_id, title, description, priority, due_date, estimated_hours, status_code) 
VALUES (2, 'API Refactoring', 'Clean up legacy endpoints', 2, '2024-11-15 17:00:00', 30.0, 'OPEN');
INSERT INTO tasks (employee_id, title, description, priority, due_date, estimated_hours, status_code) 
VALUES (3, 'Campaign Review', 'Assess Q3 performance', 3, '2024-10-01 12:00:00', 15.0, 'PENDING');
INSERT INTO tasks (employee_id, title, description, priority, due_date, estimated_hours, status_code) 
VALUES (4, 'Hiring Review', 'Process new applications', 1, '2024-12-20 09:00:00', 20.0, 'OPEN');
INSERT INTO tasks (employee_id, title, description, priority, due_date, estimated_hours, status_code) 
VALUES (5, 'Client Outreach', 'Call top tier clients', 2, '2024-11-05 10:00:00', 25.0, 'IN_PROG');

INSERT INTO project_assignments (task_id, project_name, assigned_date, notes) VALUES (1, 'Cloud Migration', '2024-01-01', 'High priority');
INSERT INTO project_assignments (task_id, project_name, assigned_date, notes) VALUES (2, 'Backend Refactor', '2024-02-01', 'Refactoring');
INSERT INTO project_assignments (task_id, project_name, assigned_date, notes) VALUES (3, 'Marketing Analytics', '2024-03-01', 'Analysis phase');
INSERT INTO project_assignments (task_id, project_name, assigned_date, notes) VALUES (4, 'Talent Acquisition', '2024-04-01', 'Urgent need');
INSERT INTO project_assignments (task_id, project_name, assigned_date, notes) VALUES (5, 'Sales Growth', '2024-05-01', 'Expansion project');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN address VARCHAR(500);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN internal_rank INTEGER;
ALTER TABLE employees ADD COLUMN access_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(100);
ALTER TABLE employees ADD COLUMN parking_spot VARCHAR(20);
ALTER TABLE employees ADD COLUMN skills TEXT;
ALTER TABLE employees ADD COLUMN certifications TEXT;

ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN reviewer_id INTEGER REFERENCES employees(id);
ALTER TABLE tasks ADD COLUMN comments TEXT;
ALTER TABLE tasks ADD COLUMN tag_category VARCHAR(100);
ALTER TABLE tasks ADD COLUMN repository_link VARCHAR(500);
ALTER TABLE tasks ADD COLUMN version_milestone VARCHAR(50);
ALTER TABLE tasks ADD COLUMN dependencies_ids INTEGER[];
ALTER TABLE tasks ADD COLUMN risk_assessment VARCHAR(1000);
ALTER TABLE tasks ADD COLUMN budget_impact NUMERIC(10, 2);
ALTER TABLE tasks ADD COLUMN audit_trail TEXT;

ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER REFERENCES employees(id);
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN room_capacity INTEGER;
ALTER TABLE departments ADD COLUMN is_active_dept BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_notes TEXT;
ALTER TABLE departments ADD COLUMN wiki_link VARCHAR(500);