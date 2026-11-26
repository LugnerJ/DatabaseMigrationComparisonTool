DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS dev_user;
DROP USER IF EXISTS report_user;
CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    established_date DATE,
    department_code VARCHAR(10) UNIQUE
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(id),
    status VARCHAR(20)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    budget_allocated INTEGER,
    priority_level INTEGER
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(200),
    deadline DATE,
    assigned_to INTEGER REFERENCES employees(id),
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    notes TEXT
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT ON departments TO report_user;
GRANT SELECT ON employees TO report_user;
GRANT SELECT ON projects TO report_user;
GRANT SELECT ON project_tasks TO report_user;
GRANT SELECT ON project_assignments TO report_user;
GRANT ALL PRIVILEGES ON TABLE departments TO dev_user;
GRANT ALL PRIVILEGES ON TABLE employees TO dev_user;
GRANT ALL PRIVILEGES ON TABLE projects TO dev_user;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO dev_user;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO dev_user;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN requires_clearance BOOLEAN DEFAULT FALSE;
INSERT INTO departments (name, location, budget, established_date, department_code, manager_name, floor_number, requires_clearance) VALUES ('Engineering', 'Building A', 5000000, '2020-01-01', 'ENG01', 'Alice Smith', 1, TRUE);
INSERT INTO departments (name, location, budget, established_date, department_code, manager_name, floor_number, requires_clearance) VALUES ('Marketing', 'Building B', 2000000, '2020-06-15', 'MKT01', 'Bob Jones', 2, FALSE);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, status, phone_number, address, emergency_contact) VALUES ('John', 'Doe', 'john.doe@corp.com', '2021-03-10', 85000, 1, 'Active', '555-0101', '123 Main St', 'Jane Doe');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, status, phone_number, address, emergency_contact) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2022-05-20', 92000, 1, 'Active', '555-0102', '456 Oak St', 'John Doe');
INSERT INTO projects (project_name, start_date, end_date, manager_id, budget_allocated, priority_level, description, client_name, is_active) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 1, 500000, 1, 'Migrating legacy systems', 'Global Corp', TRUE);
INSERT INTO project_tasks (project_id, task_name, deadline, assigned_to, is_completed, estimated_hours, actual_hours, notes) VALUES (1, 'Database Setup', '2023-02-01', 1, FALSE, 40, 35, 'Standard setup');
INSERT INTO project_tasks (project_id, task_name, deadline, assigned_to, is_completed, estimated_hours, actual_hours, notes) VALUES (1, 'UI Design', '2023-03-01', 2, FALSE, 80, 0, 'Modern interface');
INSERT INTO project_assignments (project_id, employee_id, role_description, joined_at) VALUES (1, 1, 'Lead Architect', '2023-01-05 09:00:00');
INSERT INTO project_assignments (project_id, employee_id, role_description, joined_at) VALUES (1, 2, 'Senior Developer', '2023-01-05 09:30:00');