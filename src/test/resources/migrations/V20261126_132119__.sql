DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    budget NUMERIC(15, 2),
    location TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status TEXT DEFAULT 'active',
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE employee_details (
    detail_id SERIAL PRIMARY KEY,
    employee_id INTEGER UNIQUE REFERENCES employees(employee_id),
    address TEXT,
    phone_number TEXT,
    emergency_contact TEXT,
    bio TEXT
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_details TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager_user;

GRANT SELECT ON departments TO data_analyst_user;
GRANT SELECT ON employees TO data_analyst_user;
GRANT SELECT ON projects TO data_analyst_user;
GRANT SELECT ON employee_details TO data_analyst_user;
GRANT SELECT ON project_assignments TO data_analyst_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 150000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 200000.00, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 300000.00, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Finance', 250000.00, 'Building E');

INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Alice', 'Smith', 'alice@company.com', 1);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Bob', 'Jones', 'bob@company.com', 1);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('David', 'Davis', 'david@company.com', 3);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Eve', 'Evans', 'eve@company.com', 4);

INSERT INTO projects (title, description, manager_id) VALUES ('Project Alpha', 'Cloud Migration', 1);
INSERT INTO projects (title, description, manager_id) VALUES ('Project Beta', 'Employee Training', 3);
INSERT INTO projects (title, description, manager_id) VALUES ('Project Gamma', 'Market Expansion', 4);

INSERT INTO employee_details (employee_id, address, phone_number, bio) VALUES (1, '123 Main St', '555-0101', 'Lead Architect');
INSERT INTO employee_details (employee_id, address, phone_number, bio) VALUES (2, '456 Oak Ave', '555-0102', 'Senior Developer');
INSERT INTO employee_details (employee_id, address, phone_number, bio) VALUES (3, '789 Pine Rd', '555-0103', 'HR Manager');
INSERT INTO employee_details (employee_id, address, phone_number, bio) VALUES (4, '321 Elm St', '555-0104', 'Sales Director');
INSERT INTO employee_details (employee_id, address, phone_number, bio) VALUES (5, '654 Maple Dr', '555-0105', 'Finance Head');

INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 1, 'Manager');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (2, 3, 'Coordinator');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (3, 4, 'Lead');

ALTER TABLE departments ADD COLUMN internal_code TEXT;
ALTER TABLE employees ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER DEFAULT 40;
ALTER TABLE employee_details ADD COLUMN preferred_name TEXT;

UPDATE departments SET internal_code = 'ENG-001' WHERE name = 'Engineering';
UPDATE departments SET internal_code = 'HR-001' WHERE name = 'Human Resources';
UPDATE departments SET internal_code = 'MKT-001' WHERE name = 'Marketing';
UPDATE departments SET internal_code = 'SLS-001' WHERE name = 'Sales';
UPDATE departments SET internal_code = 'FIN-001' WHERE name = 'Finance';

UPDATE employees SET is_active = TRUE;
UPDATE projects SET priority_level = 2 WHERE title = 'Project Alpha';
UPDATE project_assignments SET hours_allocated = 80 WHERE role = 'Manager';

INSERT INTO departments (name, budget, location, internal_code) VALUES ('Support', 100000.00, 'Building F', 'SUP-001');
INSERT INTO employees (first_name, last_name, email, department_id, is_active) VALUES ('Frank', 'Foster', 'frank@company.com', 5, TRUE);
INSERT INTO projects (title, description, manager_id, priority_level) VALUES ('Project Delta', 'Infrastructure Upgrade', 5, 3);
INSERT INTO employee_details (employee_id, address, phone_number, preferred_name) VALUES (6, '987 Birch Ln', '555-0106', 'Frankie');
INSERT INTO project_assignments (project_id, employee_id, role, hours_allocated) VALUES (3, 5, 'Assistant', 20);

ALTER TABLE employees RENAME COLUMN hire_date TO joined_at;
ALTER TABLE projects RENAME COLUMN status TO workflow_status;
ALTER TABLE departments RENAME COLUMN name TO dept_name;