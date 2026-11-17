DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS lead_developer;

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    department_code VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE company_departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    dept_location VARCHAR(100),
    budget_allocation NUMERIC(15, 2),
    manager_id INTEGER REFERENCES employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    project_description TEXT,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    status VARCHAR(50),
    budget NUMERIC(15, 2),
    owner_id INTEGER REFERENCES employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_assignment VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    hourly_rate NUMERIC(10, 2)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    assigned_to INTEGER REFERENCES employees(employee_id),
    completion_percentage INTEGER,
    is_milestone BOOLEAN DEFAULT FALSE,
    task_details TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER lead_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON company_departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;

GRANT SELECT ON employees TO lead_developer;
GRANT SELECT, INSERT, UPDATE ON projects TO lead_developer;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO lead_developer;

INSERT INTO employees (first_name, last_name, email, salary, department_code) VALUES ('John', 'Doe', 'john.doe@corp.com', 85000, 'ENG');
INSERT INTO employees (first_name, last_name, email, salary, department_code) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 92000, 'MGT');
INSERT INTO employees (first_name, last_name, email, salary, department_code) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', 78000, 'ENG');
INSERT INTO employees (first_name, last_name, email, salary, department_code) VALUES ('Bob', 'White', 'bob.white@corp.com', 88000, 'ENG');

INSERT INTO company_departments (dept_name, dept_location, budget_allocation, manager_id) VALUES ('Engineering', 'Floor 1', 500000, 1);
INSERT INTO company_departments (dept_name, dept_location, budget_allocation, manager_id) VALUES ('Management', 'Floor 2', 750000, 2);

INSERT INTO projects (project_name, project_description, start_date, priority_level, status, budget, owner_id) VALUES ('Alpha Phase', 'Core infrastructure migration', '2023-01-01', 1, 'IN_PROGRESS', 150000, 2);
INSERT INTO projects (project_name, project_description, start_date, priority_level, status, budget, owner_id) VALUES ('Beta Release', 'Feature enhancement pack', '2023-06-01', 2, 'PLANNED', 250000, 2);

INSERT INTO project_members (project_id, employee_id, role_assignment, hourly_rate) VALUES (1, 1, 'Lead', 120);
INSERT INTO project_members (project_id, employee_id, role_assignment, hourly_rate) VALUES (1, 3, 'Backend', 95);
INSERT INTO project_members (project_id, employee_id, role_assignment, hourly_rate) VALUES (1, 4, 'Frontend', 95);

INSERT INTO project_tasks (project_id, task_name, estimated_hours, actual_hours, assigned_to, completion_percentage, is_milestone) VALUES (1, 'Setup DB', 40, 35, 1, 100, TRUE);
INSERT INTO project_tasks (project_id, task_name, estimated_hours, actual_hours, assigned_to, completion_percentage, is_milestone) VALUES (1, 'API Design', 80, 20, 3, 25, FALSE);
INSERT INTO project_tasks (project_id, task_name, estimated_hours, actual_hours, assigned_to, completion_percentage, is_milestone) VALUES (1, 'UI Layout', 60, 0, 4, 0, FALSE);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN priority_order INTEGER;
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE projects ADD COLUMN repository_url TEXT;
ALTER TABLE employees ADD COLUMN security_clearance INTEGER;
ALTER TABLE project_tasks ADD COLUMN blockers_list TEXT;
ALTER TABLE project_members ADD COLUMN availability_percent INTEGER;
ALTER TABLE company_departments ADD COLUMN head_count_target INTEGER;