DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS employee_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    code_reference VARCHAR(50)
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    status VARCHAR(50),
    last_login TIMESTAMP,
    years_of_service INTEGER
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(500),
    description TEXT,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    priority_level INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    project_manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(employee_id),
    completion_percentage INTEGER,
    is_critical BOOLEAN,
    complexity_score INTEGER,
    notes TEXT
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(100),
    assigned_date TIMESTAMP,
    hours_allocated INTEGER,
    access_level VARCHAR(50)
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE employee_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO employee_user;
GRANT SELECT ON employees TO employee_user;
GRANT SELECT ON projects TO employee_user;
GRANT SELECT, UPDATE(completion_percentage) ON tasks TO employee_user;

INSERT INTO departments (name, budget, location, code_reference) VALUES ('Engineering', 500000.00, 'Building A', 'ENG-001');
INSERT INTO departments (name, budget, location, code_reference) VALUES ('Human Resources', 150000.00, 'Building B', 'HR-001');
INSERT INTO departments (name, budget, location, code_reference) VALUES ('Marketing', 250000.00, 'Building C', 'MKT-001');

INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, status) VALUES ('John', 'Doe', 'john.doe@company.com', '2020-01-15', 85000, 1, 'Active');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, status) VALUES ('Jane', 'Smith', 'jane.smith@company.com', '2019-03-22', 92000, 1, 'Active');

INSERT INTO projects (title, description, start_date, department_id, priority_level) VALUES ('Cloud Migration', 'Migrate on-premise servers to cloud', '2023-05-01', 1, 1);
INSERT INTO projects (title, description, start_date, department_id, priority_level) VALUES ('Q3 Recruitment', 'Hiring for new roles', '2023-06-01', 2, 2);

INSERT INTO tasks (project_id, task_name, due_date, assigned_to, completion_percentage, is_critical) VALUES (1, 'Setup VPC', '2023-06-15', 1, 100, TRUE);
INSERT INTO tasks (project_id, task_name, due_date, assigned_to, completion_percentage, is_critical) VALUES (1, 'Database Migration', '2023-07-01', 2, 50, TRUE);
INSERT INTO tasks (project_id, task_name, due_date, assigned_to, completion_percentage, is_critical) VALUES (2, 'Draft Job Postings', '2023-06-10', 2, 80, FALSE);

INSERT INTO project_assignments (project_id, employee_id, role_name, assigned_date, hours_allocated) VALUES (1, 1, 'Lead Architect', '2023-05-02', 120);
INSERT INTO project_assignments (project_id, employee_id, role_name, assigned_date, hours_allocated) VALUES (1, 2, 'Senior Developer', '2023-05-02', 100);

ALTER TABLE employees ALTER COLUMN years_of_service SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN estimated_hours SET DEFAULT 40;
ALTER TABLE tasks ALTER COLUMN notes SET DEFAULT '';
ALTER TABLE tasks ALTER COLUMN completion_percentage SET DEFAULT 0;
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;

CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_tasks_proj ON tasks(project_id);
CREATE INDEX idx_tasks_assign ON tasks(assigned_to);
CREATE INDEX idx_proj_dept ON projects(department_id);
CREATE INDEX idx_proj_mgr ON projects(project_manager_id);
CREATE INDEX idx_assignments_emp ON project_assignments(employee_id);
CREATE INDEX idx_assignments_proj ON project_assignments(project_id);

GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO manager_user;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO employee_user;