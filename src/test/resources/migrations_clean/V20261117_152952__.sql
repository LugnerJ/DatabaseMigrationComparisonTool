DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_code VARCHAR(20) UNIQUE NOT NULL,
    title VARCHAR(500) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id),
    priority INTEGER DEFAULT 1
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    status VARCHAR(50),
    due_date DATE,
    assigned_to INTEGER REFERENCES employees(id),
    effort_hours INTEGER DEFAULT 0,
    completion_percentage INTEGER DEFAULT 0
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

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Building B', 150000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Building C', 300000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, department_id, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', '2020-01-15', 1, 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, job_title) VALUES ('Bob', 'Jones', 'bob@company.com', '2021-03-22', 1, 'DevOps Engineer');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, job_title) VALUES ('Charlie', 'Brown', 'charlie@company.com', '2019-11-10', 2, 'HR Manager');

INSERT INTO projects (project_code, title, department_id, priority) VALUES ('PRJ-001', 'Cloud Migration', 1, 1);
INSERT INTO projects (project_code, title, department_id, priority) VALUES ('PRJ-002', 'Office Renovation', 2, 2);

INSERT INTO project_tasks (project_id, task_name, status, effort_hours) VALUES (1, 'Refactor Legacy Code', 'In Progress', 40);
INSERT INTO project_tasks (project_id, task_name, status, effort_hours) VALUES (1, 'Setup Kubernetes', 'Pending', 80);
INSERT INTO project_tasks (project_id, task_name, status, effort_hours) VALUES (2, 'Paint Walls', 'Completed', 20);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN progress_report TEXT;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;

UPDATE projects SET progress_report = 'Initial phase completed' WHERE project_code = 'PRJ-001';
UPDATE employees SET phone_number = '555-0101' WHERE email = 'alice@company.com';
UPDATE departments SET contact_email = 'eng@company.com' WHERE name = 'Engineering';
UPDATE project_tasks SET priority_level = 1 WHERE task_name = 'Refactor Legacy Code';

CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_proj_dept ON projects(department_id);
CREATE INDEX idx_task_proj ON project_tasks(project_id);
CREATE INDEX idx_members_emp ON project_members(employee_id);

GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO project_manager;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO data_analyst;

COMMIT;