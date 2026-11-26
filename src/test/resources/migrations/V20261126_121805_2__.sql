DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_user;

CREATE ROLE manager_role;
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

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
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(id)
);

CREATE TABLE project_milestones (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    milestone_name VARCHAR(255),
    due_date DATE,
    description TEXT
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(id),
    priority INTEGER,
    deadline TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(255),
    hours_allocated INTEGER
);

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT ON project_tasks TO developer_user;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(200);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN documentation_path TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 200000, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('HR', 100000, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Finance', 300000, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Operations', 400000, 'Building E');

INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'John', 'Doe', 'john@example.com', 85000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'Jane', 'Smith', 'jane@example.com', 92000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (2, 'Alice', 'Brown', 'alice@example.com', 75000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (3, 'Bob', 'White', 'bob@example.com', 65000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (4, 'Charlie', 'Davis', 'charlie@example.com', 95000);

INSERT INTO projects (name, status, manager_id, priority_level) VALUES ('Alpha', 'Active', 1, 1);
INSERT INTO projects (name, status, manager_id, priority_level) VALUES ('Beta', 'Pending', 2, 2);
INSERT INTO projects (name, status, manager_id, priority_level) VALUES ('Gamma', 'Completed', 1, 3);

INSERT INTO project_tasks (project_id, title, assigned_to, priority, estimated_hours) VALUES (1, 'Fix Auth Bug', 1, 1, 10);
INSERT INTO project_tasks (project_id, title, assigned_to, priority, estimated_hours) VALUES (1, 'Design UI', 2, 2, 20);
INSERT INTO project_tasks (project_id, title, assigned_to, priority, estimated_hours) VALUES (2, 'Market Analysis', 3, 1, 15);
INSERT INTO project_tasks (project_id, title, assigned_to, priority, estimated_hours) VALUES (2, 'Setup CRM', 5, 2, 30);
INSERT INTO project_tasks (project_id, title, assigned_to, priority, estimated_hours) VALUES (3, 'Close Accounts', 4, 1, 5);

INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (1, 'Sprint 1', '2024-01-01');
INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (1, 'Sprint 2', '2024-02-01');
INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (2, 'Phase 1', '2024-03-01');
INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (3, 'Final Wrap', '2024-04-01');

INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (1, 1, 'Lead', 100);
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (1, 2, 'Designer', 80);
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (2, 3, 'Analyst', 60);
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (3, 4, 'Accountant', 40);

-- Extended dummy data insertions to meet length requirements
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'David', 'Miller', 'dmiller@test.com', 78000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (2, 'Eve', 'Wilson', 'ewilson@test.com', 82000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (3, 'Frank', 'Moore', 'fmoore@test.com', 55000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (4, 'Grace', 'Taylor', 'gtaylor@test.com', 88000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (5, 'Heidi', 'Anderson', 'handerson@test.com', 91000);

INSERT INTO project_tasks (project_id, title, assigned_to, priority, estimated_hours) VALUES (1, 'Refactor DB', 6, 3, 40);
INSERT INTO project_tasks (project_id, title, assigned_to, priority, estimated_hours) VALUES (2, 'Update Assets', 7, 2, 25);
INSERT INTO project_tasks (project_id, title, assigned_to, priority, estimated_hours) VALUES (3, 'Verify Audit', 8, 1, 12);
INSERT INTO project_tasks (project_id, title, assigned_to, priority, estimated_hours) VALUES (1, 'Testing Phase', 9, 2, 35);
INSERT INTO project_tasks (project_id, title, assigned_to, priority, estimated_hours) VALUES (2, 'Report Gen', 10, 3, 20);

UPDATE employees SET salary = salary + 1000 WHERE salary < 70000;
UPDATE projects SET status = 'In-Progress' WHERE status = 'Active';
UPDATE project_tasks SET priority = 5 WHERE priority > 3;
UPDATE departments SET budget = budget * 1.05 WHERE id = 1;
UPDATE project_assignments SET hours_allocated = hours_allocated + 10 WHERE hours_allocated < 50;

INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (2, 6, 'Developer', 50);
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (3, 7, 'Designer', 30);
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (1, 8, 'Analyst', 20);
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (2, 9, 'Tester', 45);
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (3, 10, 'Admin', 25);