DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(100)
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    job_title VARCHAR(50),
    phone_number VARCHAR(20),
    address_line1 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE NOT NULL,
    deadline_date DATE,
    priority_level INTEGER,
    description TEXT,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    client_name VARCHAR(100),
    status_code VARCHAR(10)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200) NOT NULL,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    complexity_score INTEGER,
    notes TEXT,
    is_milestone BOOLEAN DEFAULT FALSE,
    completion_percentage INTEGER
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    assignment_start DATE,
    assignment_end DATE,
    is_primary BOOLEAN DEFAULT TRUE,
    allocation_percentage INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT ON project_tasks TO developer_user;

INSERT INTO departments (dept_name, location, budget_allocation, manager_name) 
VALUES ('Engineering', 'Building A', 500000.00, 'Alice Smith');
INSERT INTO departments (dept_name, location, budget_allocation, manager_name) 
VALUES ('Marketing', 'Building B', 250000.00, 'Bob Jones');
INSERT INTO departments (dept_name, location, budget_allocation, manager_name) 
VALUES ('Human Resources', 'Building C', 150000.00, 'Charlie Brown');

INSERT INTO employees (first_name, last_name, email, dept_id, salary, job_title) 
VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 85000, 'Senior Developer');
INSERT INTO employees (first_name, last_name, email, dept_id, salary, job_title) 
VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 92000, 'Lead Engineer');
INSERT INTO employees (first_name, last_name, email, dept_id, salary, job_title) 
VALUES ('Mike', 'Ross', 'mike.ross@corp.com', 2, 70000, 'Analyst');

INSERT INTO projects (project_name, start_date, deadline_date, priority_level, description, status_code) 
VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 1, 'Migrate servers to cloud', 'OPEN');
INSERT INTO projects (project_name, start_date, deadline_date, priority_level, description, status_code) 
VALUES ('UI Redesign', '2023-06-01', '2023-09-01', 2, 'Revamp mobile interface', 'IN_PROG');

INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, complexity_score, completion_percentage) 
VALUES (1, 'Initial Analysis', 1, '2023-02-01', 5, 100);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, complexity_score, completion_percentage) 
VALUES (1, 'Database Setup', 2, '2023-03-01', 8, 50);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, complexity_score, completion_percentage) 
VALUES (2, 'Wireframes', 3, '2023-06-15', 3, 20);

INSERT INTO project_assignments (project_id, emp_id, role_description, assignment_start, allocation_percentage) 
VALUES (1, 1, 'Architect', '2023-01-01', 50);
INSERT INTO project_assignments (project_id, emp_id, role_description, assignment_start, allocation_percentage) 
VALUES (1, 2, 'Lead Developer', '2023-01-01', 100);
INSERT INTO project_assignments (project_id, emp_id, role_description, assignment_start, allocation_percentage) 
VALUES (2, 3, 'Designer', '2023-06-01', 75);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN department_code VARCHAR(10);

UPDATE departments SET department_code = 'ENG01' WHERE dept_name = 'Engineering';
UPDATE departments SET department_code = 'MKT01' WHERE dept_name = 'Marketing';
UPDATE departments SET department_code = 'HR01' WHERE dept_name = 'Human Resources';

UPDATE employees SET middle_name = 'A' WHERE first_name = 'John';
UPDATE employees SET middle_name = 'B' WHERE first_name = 'Jane';

ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;

UPDATE project_tasks SET priority_label = 'HIGH' WHERE complexity_score > 7;
UPDATE project_tasks SET priority_label = 'MEDIUM' WHERE complexity_score BETWEEN 4 AND 7;
UPDATE project_tasks SET priority_label = 'LOW' WHERE complexity_score < 4;

ALTER TABLE project_assignments ADD COLUMN skill_required VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;

UPDATE project_assignments SET skill_required = 'Java' WHERE role_description = 'Lead Developer';
UPDATE project_assignments SET skill_required = 'UI Design' WHERE role_description = 'Designer';

GRANT manager_role TO developer_user;