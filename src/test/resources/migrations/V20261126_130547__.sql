DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2) DEFAULT 0.00,
    is_active BOOLEAN DEFAULT TRUE,
    notes TEXT
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location_city VARCHAR(100),
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    department_id INTEGER REFERENCES departments(department_id),
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    deadline TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO employees (first_name, last_name, email, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 55000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 75000.00);
INSERT INTO departments (department_name, location_city) VALUES ('Engineering', 'Berlin');
INSERT INTO departments (department_name, location_city) VALUES ('Marketing', 'Paris');
INSERT INTO projects (project_name, start_date, budget, department_id) VALUES ('Migration Alpha', '2023-01-01', 500000.00, 1);
INSERT INTO projects (project_name, start_date, budget, department_id) VALUES ('Campaign Beta', '2023-06-01', 250000.00, 2);
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (2, 2, 'Strategist');
INSERT INTO project_tasks (project_id, task_description, assigned_to) VALUES (1, 'Database Schema Setup', 1);
INSERT INTO project_tasks (project_id, task_description, assigned_to) VALUES (2, 'Market Research', 2);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN budget_cap NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 30000.00;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'active';

INSERT INTO employees (first_name, last_name, email, salary, middle_name) VALUES ('Alice', 'Brown', 'alice.b@corp.com', 62000.00, 'Marie');
INSERT INTO employees (first_name, last_name, email, salary, middle_name) VALUES ('Bob', 'White', 'bob.w@corp.com', 58000.00, 'James');
INSERT INTO employees (first_name, last_name, email, salary, middle_name) VALUES ('Charlie', 'Green', 'charlie.g@corp.com', 65000.00, 'Lee');
INSERT INTO employees (first_name, last_name, email, salary, middle_name) VALUES ('Diana', 'Blue', 'diana.b@corp.com', 72000.00, 'Rose');
INSERT INTO employees (first_name, last_name, email, salary, middle_name) VALUES ('Edward', 'Black', 'edward.b@corp.com', 45000.00, 'Ray');
INSERT INTO employees (first_name, last_name, email, salary, middle_name) VALUES ('Fiona', 'Gray', 'fiona.g@corp.com', 68000.00, 'Jane');
INSERT INTO departments (department_name, location_city, budget_cap) VALUES ('Sales', 'London', 1000000.00);
INSERT INTO departments (department_name, location_city, budget_cap) VALUES ('HR', 'Berlin', 500000.00);
INSERT INTO projects (project_name, start_date, budget, department_id, internal_code) VALUES ('Global Expansion', '2024-01-10', 900000.00, 3, 'GE-2024');
INSERT INTO project_tasks (project_id, task_description, estimated_hours, actual_hours) VALUES (1, 'Testing phase', 40, 35);
INSERT INTO project_tasks (project_id, task_description, estimated_hours, actual_hours) VALUES (1, 'Deployment', 20, 18);
INSERT INTO project_tasks (project_id, task_description, estimated_hours, actual_hours) VALUES (2, 'Design Draft', 50, 55);
INSERT INTO project_tasks (project_id, task_description, estimated_hours, actual_hours) VALUES (3, 'Logistics Plan', 100, 95);
INSERT INTO project_tasks (project_id, task_description, estimated_hours, actual_hours) VALUES (3, 'Staffing', 80, 80);
UPDATE employees SET salary = salary * 1.05 WHERE salary < 60000;
UPDATE projects SET status = 'in-progress' WHERE start_date < CURRENT_DATE;
UPDATE departments SET budget_cap = budget_cap + 50000 WHERE department_name = 'Sales';
UPDATE project_tasks SET priority = 2 WHERE estimated_hours > 50;
UPDATE project_members SET role_name = 'Senior Architect' WHERE role_name = 'Lead Developer';
DELETE FROM project_tasks WHERE actual_hours > 100;
DELETE FROM employees WHERE first_name = 'Edward';
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('George', 'Yellow', 'george.y@corp.com', 50000.00);
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (3, (SELECT employee_id FROM employees WHERE email = 'george.y@corp.com'), 'Coordinator');
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (3, 'Legal Review', 3);
ALTER TABLE employees ADD COLUMN employment_type VARCHAR(20) DEFAULT 'full-time';
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE