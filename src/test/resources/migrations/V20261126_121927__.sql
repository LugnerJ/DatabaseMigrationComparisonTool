DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200) NOT NULL,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description TEXT,
    hours_allocated NUMERIC(10, 2)
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;

GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;

INSERT INTO departments (department_id, name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (2, 'HR', 'Building B', 100000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (3, 'Sales', 'Building C', 250000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (4, 'Marketing', 'Building C', 150000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (5, 'Support', 'Building A', 120000.00);

INSERT INTO employees (employee_id, department_id, first_name, last_name, email, salary) VALUES (1, 1, 'Alice', 'Smith', 'alice@company.com', 85000.00);
INSERT INTO employees (employee_id, department_id, first_name, last_name, email, salary) VALUES (2, 1, 'Bob', 'Jones', 'bob@company.com', 82000.00);
INSERT INTO employees (employee_id, department_id, first_name, last_name, email, salary) VALUES (3, 2, 'Charlie', 'Brown', 'charlie@company.com', 65000.00);
INSERT INTO employees (employee_id, department_id, first_name, last_name, email, salary) VALUES (4, 3, 'David', 'Davis', 'david@company.com', 70000.00);
INSERT INTO employees (employee_id, department_id, first_name, last_name, email, salary) VALUES (5, 4, 'Eve', 'Evans', 'eve@company.com', 72000.00);
INSERT INTO employees (employee_id, department_id, first_name, last_name, email, salary) VALUES (6, 5, 'Frank', 'Fischer', 'frank@company.com', 55000.00);
INSERT INTO employees (employee_id, department_id, first_name, last_name, email, salary) VALUES (7, 1, 'Grace', 'Green', 'grace@company.com', 95000.00);
INSERT INTO employees (employee_id, department_id, first_name, last_name, email, salary) VALUES (8, 2, 'Heidi', 'Hills', 'heidi@company.com', 68000.00);
INSERT INTO employees (employee_id, department_id, first_name, last_name, email, salary) VALUES (9, 3, 'Ivan', 'Isles', 'ivan@company.com', 75000.00);
INSERT INTO employees (employee_id, department_id, first_name, last_name, email, salary) VALUES (10, 4, 'Judy', 'Jones', 'judy@company.com', 78000.00);

INSERT INTO projects (project_id, department_id, name, start_date, end_date, status) VALUES (1, 1, 'Alpha', '2023-01-01', '2023-12-31', 'Active');
INSERT INTO projects (project_id, department_id, name, start_date, end_date, status) VALUES (2, 1, 'Beta', '2023-06-01', '2024-06-01', 'Planning');
INSERT INTO projects (project_id, department_id, name, start_date, end_date, status) VALUES (3, 3, 'Gamma', '2023-02-01', '2023-08-01', 'Completed');
INSERT INTO projects (project_id, department_id, name, start_date, end_date, status) VALUES (4, 4, 'Delta', '2023-09-01', '2024-03-01', 'Active');
INSERT INTO projects (project_id, department_id, name, start_date, end_date, status) VALUES (5, 5, 'Epsilon', '2024-01-01', '2024-12-31', 'Planning');

INSERT INTO tasks (task_id, project_id, title, priority, assigned_to) VALUES (1, 1, 'Setup Database', 1, 1);
INSERT INTO tasks (task_id, project_id, title, priority, assigned_to) VALUES (2, 1, 'Design API', 2, 2);
INSERT INTO tasks (task_id, project_id, title, priority, assigned_to) VALUES (3, 2, 'Research', 3, 7);
INSERT INTO tasks (task_id, project_id, title, priority, assigned_to) VALUES (4, 3, 'Cold Calling', 1, 4);
INSERT INTO tasks (task_id, project_id, title, priority, assigned_to) VALUES (5, 4, 'Social Media Campaign', 2, 5);
INSERT INTO tasks (task_id, project_id, title, priority, assigned_to) VALUES (6, 5, 'Bug Tracking', 3, 6);
INSERT INTO tasks (task_id, project_id, title, priority, assigned_to) VALUES (7, 1, 'Write Tests', 1, 1);
INSERT INTO tasks (task_id, project_id, title, priority, assigned_to) VALUES (8, 2, 'Build Prototype', 2, 2);
INSERT INTO tasks (task_id, project_id, title, priority, assigned_to) VALUES (9, 3, 'Close Deals', 1, 9);
INSERT INTO tasks (task_id, project_id, title, priority, assigned_to) VALUES (10, 4, 'Ad Placement', 2, 10);

INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, hours_allocated) VALUES (1, 1, 1, 'Lead Dev', 160.00);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, hours_allocated) VALUES (2, 1, 2, 'Backend Dev', 160.00);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, hours_allocated) VALUES (3, 2, 7, 'Architect', 80.00);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, hours_allocated) VALUES (4, 3, 4, 'Sales Rep', 120.00);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, hours_allocated) VALUES (5, 4, 5, 'Marketing Lead', 100.00);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, hours_allocated) VALUES (6, 5, 6, 'Support Specialist', 200.00);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, hours_allocated) VALUES (7, 1, 7, 'Consultant', 40.00);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, hours_allocated) VALUES (8, 2, 1, 'DevOps', 80.00);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, hours_allocated) VALUES (9, 3, 9, 'Sales Manager', 120.00);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, hours_allocated) VALUES (10, 4, 10, 'Creative Director', 150.00);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE tasks ADD COLUMN created_by_user VARCHAR(50);
ALTER TABLE departments ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN start_date DATE DEFAULT CURRENT_DATE;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN email_contact VARCHAR(100);
ALTER TABLE tasks ADD COLUMN due_date DATE;
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN status_code INTEGER;
ALTER TABLE departments ADD COLUMN head_of_department INTEGER;
ALTER TABLE tasks ADD COLUMN complexity_level INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN office_hours VARCHAR(50);
ALTER TABLE tasks ADD COLUMN dependencies TEXT;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN stakeholders TEXT;
ALTER TABLE project_assignments ADD COLUMN feedback_score INTEGER;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_time_hours NUMERIC(6, 2);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE projects ADD COLUMN risk_assessment TEXT;
ALTER TABLE project_assignments ADD COLUMN completion_date DATE;
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);