DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS staff_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    code TEXT NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE NOT NULL,
    salary_level INTEGER DEFAULT 1,
    is_active BOOLEAN DEFAULT TRUE,
    work_phone TEXT,
    emergency_contact TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE NOT NULL,
    end_date DATE,
    status TEXT DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    department_id INTEGER REFERENCES departments(id),
    description TEXT
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title TEXT NOT NULL,
    assigned_to INTEGER REFERENCES employees(id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    notes TEXT
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role TEXT NOT NULL,
    joined_at DATE DEFAULT CURRENT_DATE,
    PRIMARY KEY (project_id, employee_id)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER staff_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;

GRANT SELECT ON departments TO staff_user;
GRANT SELECT ON employees TO staff_user;
GRANT SELECT ON projects TO staff_user;
GRANT SELECT ON project_tasks TO staff_user;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (name, code) VALUES ('Finance', 'FIN');
INSERT INTO departments (name, code) VALUES ('Research', 'RND');
INSERT INTO departments (name, code) VALUES ('Operations', 'OPS');

INSERT INTO employees (first_name, last_name, email, hire_date) VALUES ('Alice', 'Smith', 'alice@company.com', '2020-01-15');
INSERT INTO employees (first_name, last_name, email, hire_date) VALUES ('Bob', 'Jones', 'bob@company.com', '2021-03-22');
INSERT INTO employees (first_name, last_name, email, hire_date) VALUES ('Charlie', 'Brown', 'charlie@company.com', '2019-11-01');
INSERT INTO employees (first_name, last_name, email, hire_date) VALUES ('David', 'Wilson', 'david@company.com', '2022-05-10');
INSERT INTO employees (first_name, last_name, email, hire_date) VALUES ('Eve', 'Davis', 'eve@company.com', '2020-08-30');

INSERT INTO projects (title, budget, start_date, department_id) VALUES ('Cloud Migration', 50000.00, '2023-01-01', 1);
INSERT INTO projects (title, budget, start_date, department_id) VALUES ('Hiring Drive', 10000.00, '2023-02-01', 2);
INSERT INTO projects (title, budget, start_date, department_id) VALUES ('Brand Refresh', 25000.00, '2023-03-01', 3);

INSERT INTO project_tasks (project_id, title, assigned_to, due_date, estimated_hours) VALUES (1, 'Setup Server', 1, '2023-02-01', 40);
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, estimated_hours) VALUES (1, 'Migrate DB', 1, '2023-03-01', 80);
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, estimated_hours) VALUES (2, 'Review Resumes', 2, '2023-02-15', 20);
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, estimated_hours) VALUES (3, 'Logo Design', 3, '2023-04-01', 60);

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead Engineer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 4, 'Analyst');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 2, 'Recruiter');
INSERT INTO project_members (project_id, employee_id, role) VALUES (3, 3, 'Designer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (3, 5, 'Coordinator');

ALTER TABLE employees ADD COLUMN middle_name TEXT;
ALTER TABLE projects ADD COLUMN target_audience TEXT;
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER DEFAULT 3;
ALTER TABLE departments ADD COLUMN budget_cap NUMERIC(18, 2);
ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'active';
ALTER TABLE project_tasks ALTER COLUMN is_completed SET DEFAULT FALSE;

CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_proj_dept ON projects(department_id);
CREATE INDEX idx_task_emp ON project_tasks(assigned_to);
CREATE INDEX idx_task_proj ON project_tasks(project_id);
CREATE INDEX idx_member_proj ON project_members(project_id);
CREATE INDEX idx_member_emp ON project_members(employee_id);

ALTER TABLE employees ADD COLUMN internal_id SERIAL;
ALTER TABLE projects ADD COLUMN internal_code TEXT;
ALTER TABLE departments ADD COLUMN location_code TEXT;
ALTER TABLE project_tasks ADD COLUMN category TEXT;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;

UPDATE projects SET status = 'in_progress' WHERE status = 'planned';
UPDATE employees SET is_active = TRUE WHERE hire_date < '2023-01-01';
UPDATE project_tasks SET priority_level = 1 WHERE estimated_hours > 50;
UPDATE departments SET budget_cap = 100000.00 WHERE code = 'ENG';
UPDATE project_members SET hours_allocated = 20 WHERE role = 'Analyst';