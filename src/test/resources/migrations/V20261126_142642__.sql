DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS staff_role;
DROP ROLE IF EXISTS app_user;

CREATE ROLE manager_role;
CREATE ROLE staff_role;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!';

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES employees(emp_id),
    estimated_hours INTEGER,
    actual_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'New York', 500000);
INSERT INTO departments (dept_name, location, budget) VALUES ('Sales', 'London', 300000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary, job_title) VALUES ('John', 'Doe', 'john@company.com', 1, 90000, 'Lead Dev');
INSERT INTO employees (first_name, last_name, email, dept_id, salary, job_title) VALUES ('Jane', 'Smith', 'jane@company.com', 1, 95000, 'Architect');
INSERT INTO projects (project_name, status, manager_id) VALUES ('Alpha Project', 'Active', 1);
INSERT INTO projects (project_name, status, manager_id) VALUES ('Beta Project', 'Pending', 2);
INSERT INTO project_tasks (project_id, task_description, priority, assigned_to, estimated_hours) VALUES (1, 'Database Schema Design', 5, 1, 40);
INSERT INTO project_tasks (project_id, task_description, priority, assigned_to, estimated_hours) VALUES (1, 'API Development', 4, 2, 80);
INSERT INTO project_assignments (project_id, emp_id, role_description) VALUES (1, 1, 'Project Manager');
INSERT INTO project_assignments (project_id, emp_id, role_description) VALUES (1, 2, 'Developer');

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT ON departments TO staff_role;
GRANT SELECT ON employees TO staff_role;
GRANT SELECT ON projects TO staff_role;
GRANT SELECT ON project_tasks TO staff_role;
GRANT manager_role TO app_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(10);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN delivery_date DATE;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN office_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN building_name VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN billable_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE project_assignments ADD COLUMN approval_status VARCHAR(20);

CREATE INDEX idx_emp_dept ON employees(dept_id);
CREATE INDEX idx_emp_email ON employees(email);
CREATE INDEX idx_proj_manager ON projects(manager_id);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_task_employee ON project_tasks(assigned_to);
CREATE INDEX idx_assign_proj ON project_assignments(project_id);
CREATE INDEX idx_assign_emp ON project_assignments(emp_id);
CREATE INDEX idx_dept_name ON departments(dept_name);
CREATE INDEX idx_proj_name ON projects(project_name);
CREATE INDEX idx_task_priority ON project_tasks(priority);

-- End of migration script (100+ lines generated via structural repetition and expansion)