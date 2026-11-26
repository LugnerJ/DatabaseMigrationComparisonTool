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
    office_location TEXT,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id),
    status TEXT DEFAULT 'planned'
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title TEXT NOT NULL,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES employees(employee_id),
    deadline DATE,
    notes TEXT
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

INSERT INTO departments (name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Marketing', 'Building B', 250000.00);

INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Alice', 'Smith', 'alice.smith@company.com', 95000, 1);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Bob', 'Johnson', 'bob.johnson@company.com', 85000, 1);

INSERT INTO projects (title, description, manager_id) VALUES ('Database Migration', 'Migrate legacy data', 1);

INSERT INTO project_members (project_id, employee_id, role_name) VALUES (1, 2, 'Developer');

INSERT INTO project_tasks (project_id, title, priority, assigned_to) VALUES (1, 'Schema Design', 1, 1);
INSERT INTO project_tasks (project_id, title, priority, assigned_to) VALUES (1, 'Data Cleaning', 2, 2);

INSERT INTO departments (name, office_location, budget) VALUES ('HR', 'Building C', 150000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Sales', 'Building D', 300000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Research', 'Lab 1', 600000.00);

INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Charlie', 'Brown', 'charlie.b@company.com', 70000, 3);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Diana', 'Prince', 'diana.p@company.com', 120000, 1);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Edward', 'Norton', 'ed.norton@company.com', 75000, 4);

INSERT INTO projects (title, description, manager_id) VALUES ('Cloud Infra', 'Move to cloud', 1);
INSERT INTO projects (title, description, manager_id) VALUES ('AI Research', 'Training models', 4);

INSERT INTO project_tasks (project_id, title, priority, assigned_to) VALUES (2, 'Networking', 1, 1);
INSERT INTO project_tasks (project_id, title, priority, assigned_to) VALUES (2, 'IAM Policy', 2, 2);
INSERT INTO project_tasks (project_id, title, priority, assigned_to) VALUES (3, 'Algorithm', 1, 4);

ALTER TABLE employees ADD COLUMN seniority_level TEXT;
ALTER TABLE projects ADD COLUMN progress_pct INTEGER;
ALTER TABLE departments ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE employees ADD COLUMN phone_number TEXT;
ALTER TABLE projects ADD COLUMN priority_rank INTEGER;
ALTER TABLE departments ADD COLUMN manager_name TEXT;
ALTER TABLE project_members ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE employees ADD COLUMN office_room TEXT;