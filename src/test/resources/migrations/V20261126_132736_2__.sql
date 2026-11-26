DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS developer_role;
DROP USER IF EXISTS manager_role;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    description TEXT
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    salary NUMERIC(15, 2),
    is_manager BOOLEAN DEFAULT FALSE,
    job_title VARCHAR(100)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    budget NUMERIC(15, 2),
    department_id INTEGER REFERENCES departments(id),
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1
);
CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(255),
    UNIQUE(project_id, employee_id)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    due_date DATE,
    estimated_hours INTEGER,
    assigned_to INTEGER REFERENCES employees(id)
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    employee_id INTEGER REFERENCES employees(id),
    allocation_percentage INTEGER DEFAULT 100,
    assignment_date DATE DEFAULT CURRENT_DATE
);
CREATE USER developer_role WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER manager_role WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT ON project_tasks TO developer_role;
GRANT SELECT ON project_assignments TO developer_role;
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;
INSERT INTO departments (name, code, description) VALUES ('Engineering', 'ENG', 'Core software development');
INSERT INTO departments (name, code, description) VALUES ('Human Resources', 'HR', 'Employee relations and recruiting');
INSERT INTO departments (name, code, description) VALUES ('Marketing', 'MKT', 'Campaign management');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, job_title) VALUES ('John', 'Doe', 'jdoe@corp.com', '2020-01-10', 1, 85000.00, 'Senior Developer');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, job_title) VALUES ('Jane', 'Smith', 'jsmith@corp.com', '2019-05-15', 1, 95000.00, 'Tech Lead');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, job_title) VALUES ('Alice', 'Brown', 'abrown@corp.com', '2021-03-01', 2, 70000.00, 'HR Specialist');
INSERT INTO projects (title, start_date, budget, department_id, status, priority) VALUES ('Platform Migration', '2023-01-01', 50000.00, 1, 'in-progress', 5);
INSERT INTO projects (title, start_date, budget, department_id, status, priority) VALUES ('Office Renovation', '2023-06-01', 20000.00, 2, 'planned', 2);
INSERT INTO project_tasks (project_id, title, due_date, estimated_hours, assigned_to) VALUES (1, 'Database Refactor', '2023-08-01', 40, 1);
INSERT INTO project_tasks (project_id, title, due_date, estimated_hours, assigned_to) VALUES (1, 'API Documentation', '2023-09-01', 20, 2);
INSERT INTO project_assignments (task_id, employee_id, allocation_percentage) VALUES (1, 1, 100);
INSERT INTO project_assignments (task_id, employee_id, allocation_percentage) VALUES (2, 2, 50);
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Backend');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (1, 2, 'Architect');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN address_street VARCHAR(255);
ALTER TABLE employees ADD COLUMN address_city VARCHAR(100);
ALTER TABLE employees ADD COLUMN address_zip VARCHAR(20);
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(id);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN tech_stack VARCHAR(255);
ALTER TABLE projects ADD COLUMN environment_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN compliance_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_score INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN difficulty_level INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN sprint_name VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN location_floor INTEGER;
ALTER TABLE departments ADD COLUMN office_number VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN head_of_department INTEGER REFERENCES employees(id);
ALTER TABLE departments ADD COLUMN established_year INTEGER;
ALTER TABLE departments ADD COLUMN website_url VARCHAR(500);
ALTER TABLE departments ADD COLUMN primary_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN internal_phone_extension VARCHAR(10);
ALTER TABLE departments ADD COLUMN timezone VARCHAR(50);