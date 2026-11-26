DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS data_analyst;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_code VARCHAR(50) UNIQUE,
    title VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority SMALLINT,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50),
    joined_date TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    estimated_hours INTEGER,
    status VARCHAR(50)
);

INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('John', 'Doe', 'jdoe@example.com', '2020-01-15', 85000, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('Jane', 'Smith', 'jsmith@example.com', '2021-03-22', 92000, 1);

INSERT INTO projects (project_code, title, start_date, priority, is_active) VALUES ('PRJ-001', 'Cloud Migration', '2023-01-01', 1, TRUE);
INSERT INTO projects (project_code, title, start_date, priority, is_active) VALUES ('PRJ-002', 'Mobile App', '2023-06-01', 2, TRUE);

INSERT INTO project_members (project_id, emp_id, role, joined_date) VALUES (1, 1, 'Lead', CURRENT_TIMESTAMP);
INSERT INTO project_members (project_id, emp_id, role, joined_date) VALUES (1, 2, 'Developer', CURRENT_TIMESTAMP);

INSERT INTO project_tasks (project_id, task_name, estimated_hours, status) VALUES (1, 'Refactor DB', 40, 'In Progress');
INSERT INTO project_tasks (project_id, task_name, estimated_hours, status) VALUES (1, 'Setup CI/CD', 20, 'Pending');

GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;
GRANT INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_admin;

ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(50);
ALTER TABLE employees ADD COLUMN manager_id INTEGER;

ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN documentation_url TEXT;

ALTER TABLE project_tasks ADD COLUMN assigned_to INTEGER;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;

ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN department_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN internal_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;

ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_members ADD COLUMN skill_level VARCHAR(50);
ALTER TABLE project_members ADD COLUMN evaluation_score NUMERIC(3,2);
ALTER TABLE project_members ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE project_members ADD COLUMN contract_type VARCHAR(50);