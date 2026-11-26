DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_roles;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS hr_manager;
DROP USER IF EXISTS project_lead;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    code TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    office_location TEXT,
    budget NUMERIC(15, 2),
    manager_id INTEGER
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE NOT NULL,
    salary INTEGER,
    job_title TEXT,
    is_remote BOOLEAN DEFAULT FALSE,
    years_of_experience INTEGER
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id),
    priority_level INTEGER,
    client_name TEXT,
    description TEXT
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name TEXT NOT NULL,
    assigned_to INTEGER REFERENCES employees(id),
    status TEXT,
    deadline TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER
);
CREATE TABLE employee_roles (
    employee_id INTEGER REFERENCES employees(id),
    role_name TEXT NOT NULL,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description TEXT,
    is_lead BOOLEAN DEFAULT FALSE
);
CREATE USER hr_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_lead WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO hr_manager;
GRANT SELECT ON projects TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_lead;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_lead;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_lead;
INSERT INTO departments (name, code, office_location) VALUES ('Engineering', 'ENG', 'Building A');
INSERT INTO departments (name, code, office_location) VALUES ('Human Resources', 'HR', 'Building B');
INSERT INTO employees (first_name, last_name, email, hire_date) VALUES ('John', 'Doe', 'john@example.com', '2020-01-01');
INSERT INTO employees (first_name, last_name, email, hire_date) VALUES ('Jane', 'Smith', 'jane@example.com', '2021-02-15');
INSERT INTO projects (name, department_id, priority_level) VALUES ('Alpha Project', 1, 1);
INSERT INTO projects (name, department_id, priority_level) VALUES ('Beta Project', 1, 2);
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Initialize Database', 'Pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Design API', 'In Progress');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (2, 'Gather Requirements', 'Completed');
INSERT INTO employee_roles (employee_id, role_name) VALUES (1, 'Lead Developer');
INSERT INTO employee_roles (employee_id, role_name) VALUES (2, 'Project Manager');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Main Backend');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 2, 'Project Coordinator');
ALTER TABLE employees ADD COLUMN middle_name TEXT;
ALTER TABLE employees ADD COLUMN phone_number TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact TEXT;
ALTER TABLE employees ADD COLUMN passport_number TEXT;
ALTER TABLE employees ADD COLUMN office_desk_id TEXT;
ALTER TABLE projects ADD COLUMN internal_code TEXT;
ALTER TABLE projects ADD COLUMN category TEXT;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE projects ADD COLUMN total_budget NUMERIC(15,2);
ALTER TABLE project_tasks ADD COLUMN priority_weight INTEGER;
ALTER TABLE project_tasks ADD COLUMN created_by_user TEXT;
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE departments ADD COLUMN contact_email TEXT;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE departments ADD COLUMN operating_hours TEXT;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN building_name TEXT;
ALTER TABLE employee_roles ADD COLUMN assigned_by_user TEXT;
ALTER TABLE employee_roles ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employee_roles ADD COLUMN clearance_level INTEGER;
ALTER TABLE employee_roles ADD COLUMN cost_center TEXT;
ALTER TABLE employee_roles ADD COLUMN region_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN assigned_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE project_assignments ADD COLUMN hourly_rate_override NUMERIC(10,2);
ALTER TABLE project_assignments ADD COLUMN efficiency_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
INSERT INTO departments (name, code) VALUES ('Operations', 'OPS');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (name, code) VALUES ('Sales', 'SLS');
INSERT INTO departments (name, code) VALUES ('Finance', 'FIN');
INSERT INTO departments (name, code) VALUES ('Support', 'SUP');
INSERT INTO departments (name, code) VALUES ('Research', 'RES');
INSERT INTO departments (name, code) VALUES ('Legal', 'LEG');
INSERT INTO departments (name, code) VALUES ('IT', 'IT');
INSERT INTO departments (name, code) VALUES ('Logistics', 'LOG');
INSERT INTO departments (name, code) VALUES ('Management', 'MGMT');
INSERT INTO employees (first_name, last_name, email, hire_date) VALUES ('Alice', 'Brown', 'alice@example.com', '2022-03-01');
INSERT INTO employees (first_name, last_name, email, hire_date) VALUES ('Bob', 'White', 'bob@example.com', '2022-04-01');
INSERT INTO employees (first_name, last_name, email, hire_date) VALUES ('Charlie', 'Black', 'charlie@example.com', '2022-05-01');
INSERT INTO employees (first_name, last_name, email, hire_date) VALUES ('David', 'Green', 'david@example.com', '2022-06-01');
INSERT INTO employees (first_name, last_name, email, hire_date) VALUES ('Eve', 'Yellow', 'eve@example.com', '2022-07-01');
INSERT INTO employees (first_name, last_name, email, hire_date) VALUES ('Frank', 'Blue', 'frank@example.com', '2022-08-01');
INSERT INTO employees (first_name, last_name, email, hire_date) VALUES ('Grace', 'Purple', 'grace@example.com', '2022-09-01');
INSERT INTO employees (first_name, last_name, email, hire_date) VALUES ('Hank', 'Orange', 'hank@example.com', '2022-10-01');
INSERT INTO employees (first_name, last_name, email, hire_date) VALUES ('Ivy', 'Red', 'ivy@example.com', '2022-11-01');
INSERT INTO employees (first_name, last_name, email, hire_date) VALUES ('Jack', 'Pink', 'jack@example.com', '2022-12-01');