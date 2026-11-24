DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS staff_user;
CREATE ROLE manager_role;
CREATE ROLE staff_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10),
    budget NUMERIC(20, 2),
    manager_id INTEGER REFERENCES employees(employee_id)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department_id INTEGER REFERENCES departments(department_id),
    priority_level INTEGER
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    notes TEXT,
    complexity_score INTEGER,
    phase_id INTEGER,
    priority_index INTEGER,
    review_status VARCHAR(50),
    approved_by INTEGER REFERENCES employees(employee_id),
    last_modified_by INTEGER REFERENCES employees(employee_id),
    task_category VARCHAR(100),
    is_billable BOOLEAN DEFAULT TRUE,
    reference_id VARCHAR(50)
);
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT ON employees TO staff_user;
GRANT SELECT ON departments TO staff_user;
GRANT SELECT ON projects TO staff_user;
GRANT SELECT ON project_members TO staff_user;
GRANT SELECT ON project_tasks TO staff_user;
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 75000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 85000.00);
INSERT INTO departments (department_name, location_code, budget) VALUES ('Engineering', 'ENG-01', 500000.00);
INSERT INTO projects (project_name, description, status, priority_level) VALUES ('Alpha', 'Core infrastructure', 'Active', 1);
INSERT INTO project_tasks (task_name, project_id, assigned_to, estimated_hours) VALUES ('Initial Setup', 1, 1, 20);
INSERT INTO project_tasks (task_name, project_id, assigned_to, estimated_hours) VALUES ('Code Review', 1, 2, 10);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN department_head_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN impact_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN requirement_reference VARCHAR(100);
INSERT INTO employees (first_name, last_name, email, salary, middle_name) VALUES ('Alice', 'Brown', 'alice.b@corp.com', 92000.00, 'Marie');
INSERT INTO employees (first_name, last_name, email, salary, middle_name) VALUES ('Bob', 'White', 'bob.w@corp.com', 68000.00, 'Lee');
INSERT INTO employees (first_name, last_name, email, salary, middle_name) VALUES ('Charlie', 'Green', 'charlie.g@corp.com', 72000.00, 'James');
INSERT INTO employees (first_name, last_name, email, salary, middle_name) VALUES ('Diana', 'Prince', 'diana.p@corp.com', 95000.00, 'Lynn');
INSERT INTO departments (department_name, location_code, budget) VALUES ('Research', 'RES-01', 300000.00);
INSERT INTO departments (department_name, location_code, budget) VALUES ('Marketing', 'MKT-01', 200000.00);
INSERT INTO projects (project_name, description, status, priority_level) VALUES ('Beta', 'Market analysis', 'Planning', 2);
INSERT INTO projects (project_name, description, status, priority_level) VALUES ('Gamma', 'Research study', 'Active', 3);
INSERT INTO project_tasks (task_name, project_id, estimated_hours, task_category) VALUES ('Data Scrubbing', 2, 40, 'Analytic');
INSERT INTO project_tasks (task_name, project_id, estimated_hours, task_category) VALUES ('Report Drafting', 2, 30, 'Writing');
INSERT INTO project_tasks (task_name, project_id, estimated_hours, task_category) VALUES ('Literature Review', 3, 50, 'Academic');
INSERT INTO project_tasks (task_name, project_id, estimated_hours, task_category) VALUES ('Lab Setup', 3, 15, 'Logistics');