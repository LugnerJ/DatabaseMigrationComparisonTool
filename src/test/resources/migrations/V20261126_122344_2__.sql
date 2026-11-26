DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    salary NUMERIC(12, 2),
    hire_date DATE,
    position_title VARCHAR(100)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    lead_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(20)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_assigned VARCHAR(50)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    description TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id)
);
CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT manager_role TO analyst_user;
INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'New York', 5000000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Marketing', 'San Francisco', 2000000.00);
INSERT INTO employees (dept_id, first_name, last_name, email, salary, hire_date, position_title) VALUES (1, 'John', 'Doe', 'john.doe@company.com', 95000.00, '2022-01-15', 'Senior Engineer');
INSERT INTO employees (dept_id, first_name, last_name, email, salary, hire_date, position_title) VALUES (1, 'Jane', 'Smith', 'jane.smith@company.com', 105000.00, '2021-03-22', 'Lead Engineer');
INSERT INTO projects (project_name, start_date, end_date, lead_id, status) VALUES ('Database Migration', '2023-01-01', '2024-12-31', 2, 'In Progress');
INSERT INTO project_tasks (project_id, task_name, description, priority, assigned_to) VALUES (1, 'Schema Design', 'Create tables and constraints', 1, 1);
INSERT INTO project_tasks (project_id, task_name, description, priority, assigned_to) VALUES (1, 'Data Migration', 'Migrate legacy data', 2, 2);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN head_count INTEGER;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(5, 1);
INSERT INTO departments (dept_name, location, budget, internal_code, head_count) VALUES ('Human Resources', 'Chicago', 800000.00, 'HR-001', 5);
INSERT INTO employees (dept_id, first_name, last_name, email, salary, hire_date, position_title, phone_number) VALUES (3, 'Alice', 'Johnson', 'alice.j@company.com', 75000.00, '2023-05-10', 'HR Specialist', '555-0101');
INSERT INTO projects (project_name, start_date, end_date, lead_id, status, priority_level, description) VALUES ('Office Renovation', '2024-01-01', '2024-06-01', 3, 'Planned', 3, 'Paint and furniture update');
INSERT INTO project_tasks (project_id, task_name, description, priority, assigned_to, due_date, estimated_hours) VALUES (2, 'Paint Walls', 'Select colors', 1, 3, '2024-02-01', 40.0);
INSERT INTO project_tasks (project_id, task_name, description, priority, assigned_to, due_date, estimated_hours) VALUES (2, 'Order Desks', 'Contact vendors', 2, 3, '2024-03-01', 20.0);
UPDATE departments SET budget = budget * 1.05 WHERE dept_name = 'Engineering';
UPDATE employees SET salary = salary * 1.10 WHERE position_title = 'Senior Engineer';
UPDATE projects SET status = 'Completed' WHERE project_id = 1 AND end_date < CURRENT_DATE;
DELETE FROM project_tasks WHERE priority > 5;
INSERT INTO project_members (project_id, emp_id, role_assigned) VALUES (1, 1, 'Developer');
INSERT INTO project_members (project_id, emp_id, role_assigned) VALUES (1, 2, 'Tech Lead');
INSERT INTO project_members (project_id, emp_id, role_assigned) VALUES (2, 3, 'Project Coordinator');