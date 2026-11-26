DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    budget NUMERIC(15, 2),
    location TEXT,
    head_of_department TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    salary INTEGER,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    job_title TEXT,
    phone_number TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    start_date DATE,
    end_date DATE,
    budget_allocation INTEGER,
    status TEXT,
    priority_level INTEGER,
    manager_id INTEGER REFERENCES employees(employee_id),
    department_id INTEGER REFERENCES departments(department_id),
    description TEXT,
    tags TEXT[]
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_assignment TEXT,
    hours_allocated INTEGER,
    joined_date DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name TEXT NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    complexity_score INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_percentage INTEGER,
    notes TEXT,
    estimated_hours INTEGER
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (name, budget, location, head_of_department) VALUES ('Engineering', 5000000.00, 'Building A', 'John Doe');
INSERT INTO departments (name, budget, location, head_of_department) VALUES ('Marketing', 2000000.00, 'Building B', 'Jane Smith');

INSERT INTO employees (first_name, last_name, email, salary, hire_date, department_id, job_title) VALUES ('Alice', 'Johnson', 'alice@company.com', 95000, '2020-01-15', 1, 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, salary, hire_date, department_id, job_title) VALUES ('Bob', 'Miller', 'bob@company.com', 85000, '2021-03-22', 1, 'Software Engineer');

INSERT INTO projects (project_name, start_date, end_date, budget_allocation, status, priority_level, manager_id, department_id) VALUES ('Migration Alpha', '2023-01-01', '2023-12-31', 500000, 'In Progress', 1, 1, 1);
INSERT INTO projects (project_name, start_date, end_date, budget_allocation, status, priority_level, manager_id, department_id) VALUES ('Campaign Beta', '2023-06-01', '2023-09-01', 150000, 'Planning', 2, 2, 2);

INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, complexity_score, is_completed, completion_percentage) VALUES (1, 'DB Schema Design', 1, '2023-02-01', 8, TRUE, 100);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, complexity_score, is_completed, completion_percentage) VALUES (1, 'API Implementation', 2, '2023-04-01', 7, FALSE, 45);

ALTER TABLE employees ADD COLUMN middle_name TEXT;
ALTER TABLE employees ADD COLUMN blood_type TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact TEXT;
ALTER TABLE employees ADD COLUMN office_room_number INTEGER;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN risk_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_label TEXT;
ALTER TABLE departments ADD COLUMN internal_code TEXT;
ALTER TABLE departments ADD COLUMN region_code INTEGER;