DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    established_date DATE,
    internal_code VARCHAR(50)
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    job_title VARCHAR(100),
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    emergency_contact_name VARCHAR(255),
    emergency_contact_phone VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    deadline DATE,
    status VARCHAR(50),
    description TEXT,
    priority_level INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    difficulty_rating INTEGER,
    notes TEXT
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    join_date DATE DEFAULT CURRENT_DATE,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE task_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    assigned_on TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    assignment_type VARCHAR(50)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_assignments TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON tasks TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON task_assignments TO data_analyst;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(50);
ALTER TABLE tasks ADD COLUMN review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN office_building VARCHAR(100);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_members ADD COLUMN reporting_line VARCHAR(100);

INSERT INTO departments (department_name, budget, location, established_date, internal_code, office_building, floor_number) VALUES ('Engineering', 5000000.00, 'New York', '2020-01-01', 'ENG-001', 'Tower A', 5);
INSERT INTO employees (first_name, last_name, email, job_title, department_id, salary, middle_name, date_of_birth) VALUES ('John', 'Doe', 'john.doe@corp.com', 'Senior Engineer', 1, 120000, 'Quincy', '1990-05-15');
INSERT INTO projects (project_name, start_date, status, description, priority_level, manager_id, budget_estimate) VALUES ('Cloud Migration', '2023-10-01', 'In Progress', 'Migrate legacy infrastructure to cloud', 1, 1, 250000.00);
INSERT INTO tasks (project_id, task_name, assigned_to, due_date, estimated_hours, difficulty_rating, severity_level, review_required) VALUES (1, 'Setup VPC', 1, '2023-11-01', 40, 5, 'High', TRUE);
INSERT INTO project_members (project_id, employee_id, role_description, hours_allocated, reporting_line) VALUES (1, 1, 'Lead Architect', 160, 'CTO');
INSERT INTO task_assignments (task_id, employee_id, assignment_type) VALUES (1, 1, 'Primary');

ALTER TABLE employees ALTER COLUMN job_title SET DEFAULT 'General Staff';
ALTER TABLE tasks ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Not Started';
ALTER TABLE departments ALTER COLUMN department_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN salary SET NOT NULL;

INSERT INTO departments (department_name, budget, location, established_date, internal_code, office_building, floor_number) VALUES ('Data Science', 3000000.00, 'San Francisco', '2021-06-15', 'DS-002', 'Tower B', 12);
INSERT INTO employees (first_name, last_name, email, job_title, department_id, salary, middle_name, date_of_birth) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 'Analyst', 2, 95000, 'Marie', '1992-08-22');
INSERT INTO tasks (project_id, task_name, assigned_to, due_date, estimated_hours, difficulty_rating, severity_level, review_required) VALUES (1, 'Model Training', 2, '2023-12-01', 80, 8, 'Medium', TRUE);
INSERT INTO project_members (project_id, employee_id, role_description, hours_allocated, reporting_line) VALUES (1, 2, 'Data Specialist', 120, 'Manager');
INSERT INTO task_assignments (task_id, employee_id, assignment_type) VALUES (2, 2, 'Secondary');