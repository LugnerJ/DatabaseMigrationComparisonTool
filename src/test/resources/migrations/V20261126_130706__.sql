DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS staff_members;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP USER IF EXISTS db_user_01;
DROP USER IF EXISTS db_user_02;
CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER db_user_01 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER db_user_02 WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT manager_role TO db_user_01;
GRANT developer_role TO db_user_02;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    internal_code VARCHAR(10)
);
CREATE TABLE staff_members (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    phone_number VARCHAR(20)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES staff_members(employee_id),
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    progress_percentage INTEGER DEFAULT 0
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    notes TEXT,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES staff_members(employee_id),
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    severity_level VARCHAR(10) DEFAULT 'medium'
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES staff_members(employee_id),
    function_label VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    hours_allocated INTEGER
);
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON staff_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;
GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON staff_members TO developer_role;
GRANT SELECT, UPDATE ON tasks TO developer_role;
INSERT INTO departments (department_name, location, budget, internal_code) VALUES ('Engineering', 'Building A', 500000.00, 'ENG01');
INSERT INTO departments (department_name, location, budget, internal_code) VALUES ('HR', 'Building B', 100000.00, 'HR01');
INSERT INTO staff_members (first_name, last_name, email, department_id, hire_date, salary, phone_number) VALUES ('Alice', 'Smith', 'alice@example.com', 1, '2020-01-01', 85000.00, '555-0101');
INSERT INTO staff_members (first_name, last_name, email, department_id, hire_date, salary, phone_number) VALUES ('Bob', 'Jones', 'bob@example.com', 1, '2021-03-15', 75000.00, '555-0102');
INSERT INTO projects (project_title, description, start_date, manager_id, status, progress_percentage) VALUES ('Cloud Migration', 'Migrate servers to cloud', '2023-05-01', 1, 'in_progress', 25);
INSERT INTO tasks (project_id, title, notes, due_date, assigned_to, estimated_hours, severity_level) VALUES (1, 'Setup VPC', 'Configure network infrastructure', '2023-06-01', 2, 40, 'high');
INSERT INTO tasks (project_id, title, notes, due_date, assigned_to, estimated_hours, severity_level) VALUES (1, 'Database Migration', 'Migrate primary production data', '2023-06-15', 2, 80, 'critical');
INSERT INTO project_assignments (project_id, employee_id, function_label, hours_allocated) VALUES (1, 2, 'Lead Engineer', 160);
INSERT INTO departments (department_name, location, budget, internal_code) VALUES ('Research', 'Lab 1', 1200000.00, 'RND01');
INSERT INTO staff_members (first_name, last_name, email, department_id, hire_date, salary, phone_number) VALUES ('Charlie', 'Brown', 'charlie@example.com', 3, '2019-11-20', 95000.00, '555-0103');
INSERT INTO projects (project_title, description, start_date, manager_id, status, progress_percentage) VALUES ('Quantum AI', 'Research into quantum circuits', '2023-01-01', 3, 'in_progress', 10);
INSERT INTO tasks (project_id, title, notes, due_date, assigned_to, estimated_hours, severity_level) VALUES (2, 'Simulate Qubit', 'Run noise model simulations', '2023-12-01', 3, 200, 'medium');
INSERT INTO project_assignments (project_id, employee_id, function_label, hours_allocated) VALUES (2, 3, 'Principal Researcher', 500)