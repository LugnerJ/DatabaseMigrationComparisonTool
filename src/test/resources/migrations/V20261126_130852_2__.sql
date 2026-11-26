DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS migration_admin;
CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    manager_id INT
);
CREATE TABLE employee_details (
    detail_id SERIAL PRIMARY KEY,
    employee_id INT UNIQUE REFERENCES employees(employee_id),
    address TEXT,
    emergency_contact VARCHAR(100),
    blood_type VARCHAR(5),
    notes TEXT
);
CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    department_id INT REFERENCES departments(department_id),
    budget NUMERIC(18, 2),
    start_date DATE,
    end_date DATE
);
CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    milestone_name VARCHAR(150),
    due_date DATE,
    status VARCHAR(50)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON employees TO migration_admin;
GRANT SELECT, INSERT, UPDATE ON departments TO migration_admin;
GRANT SELECT, INSERT, UPDATE ON employee_details TO migration_admin;
GRANT SELECT, INSERT, UPDATE ON projects TO migration_admin;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO migration_admin;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO migration_admin;
INSERT INTO employees (employee_id, first_name, last_name, email, salary) VALUES (1, 'John', 'Doe', 'john.doe@example.com', 50000);
INSERT INTO employees (employee_id, first_name, last_name, email, salary) VALUES (2, 'Jane', 'Smith', 'jane.smith@example.com', 60000);
INSERT INTO employees (employee_id, first_name, last_name, email, salary) VALUES (3, 'Bob', 'Johnson', 'bob.j@example.com', 55000);
INSERT INTO departments (department_id, department_name, location) VALUES (10, 'Engineering', 'Building A');
INSERT INTO departments (department_id, department_name, location) VALUES (20, 'Marketing', 'Building B');
INSERT INTO projects (project_id, project_name, department_id, budget) VALUES (101, 'Alpha', 10, 1000000.00);
INSERT INTO projects (project_id, project_name, department_id, budget) VALUES (102, 'Beta', 20, 500000.00);
INSERT INTO employee_details (employee_id, address, emergency_contact) VALUES (1, '123 Maple St', 'Alice Doe');
INSERT INTO project_milestones (project_id, milestone_name, status) VALUES (101, 'Phase 1', 'Completed');
INSERT INTO project_milestones (project_id, milestone_name, status) VALUES (101, 'Phase 2', 'In Progress');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (101, 1, 'Lead Dev');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (101, 2, 'Tester');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (102, 3, 'Manager');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INT;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(20, 2);
ALTER TABLE employee_details ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN description TEXT;
UPDATE employees SET salary = salary * 1.1 WHERE salary < 55000;
UPDATE projects SET budget = budget * 1.05 WHERE department_id = 10;
DELETE FROM project_milestones WHERE status = 'Archived';
INSERT INTO employees (employee_id, first_name, last_name, email, salary) VALUES (4, 'Charlie', 'Brown', 'c.brown@example.com', 45000);
INSERT INTO employees (employee_id, first_name, last_name, email, salary) VALUES (5, 'Lucy', 'VanPelt', 'lucy.vp@example.com', 75000);
INSERT INTO departments (department_id, department_name, location) VALUES (30, 'Sales', 'Building C');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (102, 4, 'Analyst');
UPDATE employee_details SET notes = 'Senior Personnel' WHERE employee_id = 2;
INSERT INTO projects (project_id, project_name, department_id, budget) VALUES (103, 'Gamma', 30, 250000.00);
INSERT INTO project_milestones (project_id, milestone_name, status) VALUES (103, 'Planning', 'Pending');
ALTER TABLE employees ALTER COLUMN first_name SET DATA TYPE VARCHAR(150);
ALTER TABLE departments ALTER COLUMN department_name SET DATA TYPE VARCHAR(150);
ALTER TABLE projects ALTER COLUMN project_name SET DATA TYPE VARCHAR(250);
ALTER TABLE project_assignments ALTER COLUMN role_name SET DATA TYPE VARCHAR(150);
COMMIT;