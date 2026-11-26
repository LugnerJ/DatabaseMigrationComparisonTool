DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS lead_developer;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    status VARCHAR(50),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    assigned_to INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    assignment_date DATE DEFAULT CURRENT_DATE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER lead_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO lead_developer;
GRANT SELECT ON employees TO lead_developer;
GRANT SELECT ON projects TO lead_developer;
GRANT SELECT, INSERT, UPDATE ON tasks TO lead_developer;
GRANT SELECT ON project_assignments TO lead_developer;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'London', 150000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Berlin', 200000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Alice', 'Smith', 'alice@company.com', '2020-01-10', 85000, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Bob', 'Johnson', 'bob@company.com', '2019-05-15', 75000, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Charlie', 'Brown', 'charlie@company.com', '2021-03-20', 65000, 2);

INSERT INTO projects (title, description, start_date, priority, manager_id) VALUES ('Database Migration', 'Migrate all tables to Postgres', '2023-10-01', 1, 1);
INSERT INTO projects (title, description, start_date, priority, manager_id) VALUES ('Cloud Infrastructure', 'Setup AWS environment', '2023-11-01', 2, 2);

INSERT INTO tasks (project_id, title, status, estimated_hours, actual_hours, assigned_to) VALUES (1, 'Create Schema', 'Done', 10, 8, 1);
INSERT INTO tasks (project_id, title, status, estimated_hours, actual_hours, assigned_to) VALUES (1, 'Migrate Data', 'In Progress', 20, 5, 2);
INSERT INTO tasks (project_id, title, status, estimated_hours, actual_hours, assigned_to) VALUES (2, 'Setup VPC', 'Pending', 15, 0, 2);

INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Data Engineer');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 2, 'Cloud Admin');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN contact_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE tasks ADD COLUMN difficulty_rating INTEGER;
ALTER TABLE tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN room_number VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN weekly_hours_allocated INTEGER;
ALTER TABLE project_assignments ADD COLUMN vacation_notes TEXT;

CREATE INDEX idx_employees_dept ON employees(department_id);
CREATE INDEX idx_projects_manager ON projects(manager_id);
CREATE INDEX idx_tasks_project ON tasks(project_id);
CREATE INDEX idx_tasks_assigned ON tasks(assigned_to);
CREATE INDEX idx_assignments_emp ON project_assignments(employee_id);
CREATE INDEX idx_assignments_proj ON project_assignments(project_id);

COMMENT ON TABLE departments IS 'Department hierarchy';
COMMENT ON TABLE employees IS 'Company staff records';
COMMENT ON TABLE projects IS 'Active company projects';
COMMENT ON TABLE tasks IS 'Individual work items';
COMMENT ON TABLE project_assignments IS 'Relational mapping for project staff';