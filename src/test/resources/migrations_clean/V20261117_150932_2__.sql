DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS service_user_alpha;
DROP USER IF EXISTS service_user_beta;

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    department_code VARCHAR(10),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    head_of_department INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    description TEXT,
    owner_id INTEGER REFERENCES employees(employee_id),
    status VARCHAR(50) DEFAULT 'planned',
    total_estimated_hours INTEGER
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER,
    notes TEXT
);

CREATE USER service_user_alpha WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER service_user_beta WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON employees TO service_user_alpha;
GRANT SELECT, INSERT, UPDATE ON projects TO service_user_alpha;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_user_alpha;
GRANT SELECT ON departments TO service_user_beta;
GRANT SELECT ON project_members TO service_user_beta;

INSERT INTO employees (first_name, last_name, email, salary) VALUES ('John', 'Doe', 'john.doe@example.com', 75000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 85000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Alice', 'Johnson', 'alice.j@example.com', 92000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Bob', 'Brown', 'bob.b@example.com', 68000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Charlie', 'Davis', 'charlie.d@example.com', 71000.00);

INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('HR', 'Building C', 150000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Sales', 'Building A', 300000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Finance', 'Building D', 200000.00);

INSERT INTO projects (project_name, status, total_estimated_hours) VALUES ('Migration V1', 'active', 400);
INSERT INTO projects (project_name, status, total_estimated_hours) VALUES ('Cloud Infra', 'active', 600);
INSERT INTO projects (project_name, status, total_estimated_hours) VALUES ('Security Audit', 'planned', 150);
INSERT INTO projects (project_name, status, total_estimated_hours) VALUES ('Data Pipeline', 'active', 300);
INSERT INTO projects (project_name, status, total_estimated_hours) VALUES ('UI Refresh', 'completed', 200);

INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (1, 'Schema Design', 5);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (1, 'Data Import', 8);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (2, 'Network Setup', 7);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (2, 'Storage Config', 6);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (3, 'Pen Testing', 10);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (3, 'Report Gen', 4);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (4, 'ETL Scripting', 9);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (5, 'CSS Updates', 3);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE employees ADD COLUMN employment_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN risk_level INTEGER;
ALTER TABLE projects ADD COLUMN technology_stack VARCHAR(255);
ALTER TABLE projects ADD COLUMN repo_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN compliance_req BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN phone_extension VARCHAR(5);
ALTER TABLE departments ADD COLUMN open_positions INTEGER;
ALTER TABLE departments ADD COLUMN internal_website VARCHAR(255);
ALTER TABLE departments ADD COLUMN meeting_room_capacity INTEGER;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;

-- Finalizing infrastructure setup
UPDATE employees SET office_room = '101' WHERE employee_id = 1;
UPDATE employees SET office_room = '102' WHERE employee_id = 2;
UPDATE employees SET office_room = '103' WHERE employee_id = 3;
UPDATE employees SET office_room = '104' WHERE employee_id = 4;
UPDATE employees SET office_room = '105' WHERE employee_id = 5;