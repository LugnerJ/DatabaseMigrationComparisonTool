DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS roles;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS employee_user;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE roles (
    role_id SERIAL PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    access_level INTEGER
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    role_id INTEGER REFERENCES roles(role_id)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    status VARCHAR(50)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER employee_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON roles TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager_user;
GRANT SELECT ON departments TO employee_user;
GRANT SELECT ON roles TO employee_user;
GRANT SELECT ON employees TO employee_user;
GRANT SELECT ON projects TO employee_user;
GRANT SELECT ON tasks TO employee_user;
GRANT SELECT ON project_assignments TO employee_user;
INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Building B', 100000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building C', 200000.00);
INSERT INTO roles (title, access_level) VALUES ('Manager', 10);
INSERT INTO roles (title, access_level) VALUES ('Developer', 5);
INSERT INTO roles (title, access_level) VALUES ('Designer', 3);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, role_id) VALUES ('Alice', 'Smith', 'alice@company.com', '2020-01-15', 1, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, role_id) VALUES ('Bob', 'Jones', 'bob@company.com', '2021-03-22', 1, 2);
INSERT INTO projects (project_name, start_date, end_date, manager_id) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 1);
INSERT INTO projects (project_name, start_date, end_date, manager_id) VALUES ('Data Pipeline', '2023-06-01', '2024-06-01', 1);
INSERT INTO tasks (project_id, title, description, priority, status) VALUES (1, 'Setup Database', 'Configure PostgreSQL cluster', 1, 'In Progress');
INSERT INTO tasks (project_id, title, description, priority, status) VALUES (1, 'API Design', 'Define REST endpoints', 2, 'Pending');
INSERT INTO tasks (project_id, title, description, priority, status) VALUES (2, 'ETL Scripting', 'Write Python scripts', 1, 'Pending');
INSERT INTO project_assignments (project_id, employee_id) VALUES (1, 1);
INSERT INTO project_assignments (project_id, employee_id) VALUES (1, 2);
INSERT INTO project_assignments (project_id, employee_id) VALUES (2, 2);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE tasks ADD COLUMN estimated_hours NUMERIC(5, 2);
ALTER TABLE tasks ADD COLUMN actual_hours NUMERIC(5, 2);
ALTER TABLE roles ADD COLUMN department_id INTEGER REFERENCES departments(department_id);
ALTER TABLE roles ADD COLUMN bonus_percentage NUMERIC(5, 2);
ALTER TABLE project_assignments ADD COLUMN role_description TEXT;
ALTER TABLE project_assignments ADD COLUMN hours_allocated NUMERIC(5, 2);
ALTER TABLE departments RENAME COLUMN name TO department_name;
ALTER TABLE employees RENAME COLUMN email TO contact_email;
ALTER TABLE projects RENAME COLUMN project_name TO title;
ALTER TABLE tasks RENAME COLUMN description TO task_details;
ALTER TABLE departments ALTER COLUMN department_name SET DATA TYPE VARCHAR(300);
ALTER TABLE employees ALTER COLUMN contact_email SET DATA TYPE VARCHAR(300);
ALTER TABLE projects ALTER COLUMN title SET DATA TYPE VARCHAR(300);
ALTER TABLE tasks ALTER COLUMN task_details SET DATA TYPE VARCHAR(1000);
ALTER TABLE project_assignments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(200);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_number VARCHAR(100);
ALTER TABLE departments ADD COLUMN manager_employee_id INTEGER;
ALTER TABLE roles ADD COLUMN is_managerial BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE departments ALTER COLUMN location SET DATA TYPE TEXT;
ALTER TABLE roles ALTER COLUMN title SET DATA TYPE VARCHAR(150);
ALTER TABLE projects ALTER COLUMN budget_estimate SET DEFAULT 0.00;
ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE project_assignments ALTER COLUMN assignment_id SET DEFAULT nextval('project_assignments_assignment_id_seq');