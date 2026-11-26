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
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(200),
    manager_id INTEGER REFERENCES employees(employee_id),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER,
    total_estimated_hours INTEGER,
    budget_allocated NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(100),
    assigned_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    status VARCHAR(50),
    priority VARCHAR(20),
    notes TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON departments TO data_analyst;

INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('Bob', 'Jones', 'bob@company.com', '2021-03-22', 72000.00);
INSERT INTO departments (dept_name, location, manager_id, budget) VALUES ('Engineering', 'Building A', 1, 500000.00);
INSERT INTO projects (project_name, department_id, start_date, status, priority_level) VALUES ('Database Migration', 1, '2023-01-01', 'In Progress', 1);
INSERT INTO project_tasks (project_id, task_description, assigned_to, status, priority) VALUES (1, 'Schema Design', 2, 'Completed', 'High');
INSERT INTO project_tasks (project_id, task_description, assigned_to, status, priority) VALUES (1, 'Data Migration', 1, 'In Progress', 'Critical');
INSERT INTO project_tasks (project_id, task_description, assigned_to, status, priority) VALUES (1, 'Testing', 2, 'Pending', 'Medium');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN department_id INTEGER REFERENCES departments(department_id);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN contact_person VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN completion_date DATE;

INSERT INTO employees (first_name, last_name, email, hire_date, salary, phone_number, address) VALUES ('Charlie', 'Brown', 'charlie@company.com', '2022-05-10', 65000.00, '555-0101', '123 Maple St');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, phone_number, address) VALUES ('Diana', 'Prince', 'diana@company.com', '2019-11-30', 95000.00, '555-0202', '456 Oak Ave');
INSERT INTO departments (dept_name, location, manager_id, budget) VALUES ('Marketing', 'Building B', 4, 250000.00);
INSERT INTO projects (project_name, department_id, start_date, status, priority_level, progress_percentage, internal_code) VALUES ('Q3 Campaign', 2, '2023-07-01', 'Planning', 2, 0, 'MKT-2023-Q3');
INSERT INTO project_tasks (project_id, task_description, assigned_to, status, priority, difficulty_rating, is_billable) VALUES (2, 'Market Research', 3, 'In Progress', 'High', 3, TRUE);
INSERT INTO project_tasks (project_id, task_description, assigned_to, status, priority, difficulty_rating, is_billable) VALUES (2, 'Draft Content', 3, 'Pending', 'Medium', 2, TRUE);
INSERT INTO project_tasks (project_id, task_description, assigned_to, status, priority, difficulty_rating, is_billable) VALUES (2, 'Ad Placement', 4, 'Pending', 'High', 4, TRUE);

-- Finalizing some adjustments
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN active_flag BOOLEAN;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN subtask_id INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(200);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;