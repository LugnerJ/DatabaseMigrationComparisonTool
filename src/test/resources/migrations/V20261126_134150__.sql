DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employee_departments;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    active BOOLEAN DEFAULT TRUE,
    manager_id INTEGER
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    department_id INTEGER REFERENCES departments(id),
    job_title VARCHAR(100),
    is_contractor BOOLEAN DEFAULT FALSE,
    phone_number VARCHAR(20),
    office_room VARCHAR(10)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_code VARCHAR(20) UNIQUE NOT NULL,
    title VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    description TEXT,
    allocated_hours INTEGER DEFAULT 0,
    is_internal BOOLEAN DEFAULT TRUE
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_level INTEGER DEFAULT 1,
    notes TEXT,
    created_by VARCHAR(100),
    updated_by VARCHAR(100)
);
CREATE TABLE employee_departments (
    employee_id INTEGER REFERENCES employees(id),
    department_id INTEGER REFERENCES departments(id),
    assignment_date DATE DEFAULT CURRENT_DATE,
    role_in_department VARCHAR(100),
    is_primary_dept BOOLEAN DEFAULT TRUE,
    PRIMARY KEY (employee_id, department_id)
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    hours_per_week INTEGER,
    start_date DATE,
    end_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE projects ADD COLUMN target_budget NUMERIC(15, 2);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_user;
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Engineering', 500000.00, 'Building A', 'ENG-001');
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Marketing', 250000.00, 'Building B', 'MKT-001');
INSERT INTO employees (first_name, last_name, email, salary, job_title, department_id) VALUES ('John', 'Doe', 'john.doe@example.com', 85000, 'Lead Dev', 1);
INSERT INTO employees (first_name, last_name, email, salary, job_title, department_id) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 95000, 'Manager', 1);
INSERT INTO projects (project_code, title, start_date, status, priority, description) VALUES ('PRJ-001', 'Cloud Migration', '2023-01-01', 'active', 5, 'Migrating on-prem to cloud');
INSERT INTO projects (project_code, title, start_date, status, priority, description) VALUES ('PRJ-002', 'Web Redesign', '2023-06-01', 'planned', 3, 'Revamp the main site');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, complexity_level) VALUES (1, 'Database Schema Setup', 1, '2023-02-01', 5);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, complexity_level) VALUES (1, 'Load Balancer Config', 1, '2023-02-15', 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, complexity_level) VALUES (2, 'Design Mockups', 2, '2023-07-01', 2);
INSERT INTO employee_departments (employee_id, department_id, role_in_department) VALUES (1, 1, 'Developer');
INSERT INTO employee_departments (employee_id, department_id, role_in_department) VALUES (2, 1, 'Manager');
INSERT INTO project_assignments (project_id, employee_id, role, hours_per_week, start_date) VALUES (1, 1, 'Lead', 40, '2023-01-01');
INSERT INTO project_assignments (project_id, employee_id, role, hours_per_week, start_date) VALUES (1, 2, 'Manager', 10, '2023-01-01');
INSERT INTO project_assignments (project_id, employee_id, role, hours_per_week, start_date) VALUES (2, 2, 'Manager', 20, '2023-06-01');
UPDATE departments SET budget = budget * 1.10 WHERE name = 'Engineering';
UPDATE employees SET salary = salary + 5000 WHERE job_title = 'Lead Dev';
UPDATE projects SET status = 'completed' WHERE project_code = 'PRJ-001' AND end_date IS NOT NULL;
UPDATE project_tasks SET is_completed = TRUE WHERE assigned_to = 1 AND due_date < CURRENT_DATE;
UPDATE projects SET allocated_hours = 120 WHERE project_code = 'PRJ-001';
UPDATE projects SET allocated_hours = 80 WHERE project_code = 'PRJ-002';
UPDATE employees SET office_room = '101' WHERE last_name = 'Doe';
UPDATE employees SET office_room = '102' WHERE last_name = 'Smith';
UPDATE departments SET active = FALSE WHERE budget < 1000;
INSERT INTO departments (name, budget, location, internal_code) VALUES ('HR', 100000.00, 'Building C', 'HR-001');
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Sales', 300000.00, 'Building D', 'SAL-001');
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Finance', 200000.00, 'Building D', 'FIN-001');
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Support', 150000.00, 'Building A', 'SUP-001');
INSERT INTO departments (name, budget, location, internal_code) VALUES ('IT', 400000.00, 'Building A', 'IT-001');
INSERT INTO employees (first_name, last_name, email, salary, job_title, department_id) VALUES ('Alice', 'Brown', 'alice.b@example.com', 60000, 'Analyst', 3);
INSERT INTO employees (first_name, last_name, email, salary, job_title, department_id) VALUES ('Bob', 'White', 'bob.w@example.com', 70000, 'Sales Rep', 4);
INSERT INTO employees (first_name, last_name, email, salary, job_title, department_id) VALUES ('Charlie', 'Green', 'charlie.g@example.com', 65000, 'Accountant', 5);
INSERT INTO employees (first_name, last_name, email, salary, job_title, department_id) VALUES ('David', 'Black', 'david.b@example.com', 55000, 'Support', 6);
INSERT INTO employees (first_name, last_name, email, salary, job_title, department_id) VALUES ('Eve', 'Yellow', 'eve.y@example.com', 75000, 'SysAdmin', 7);