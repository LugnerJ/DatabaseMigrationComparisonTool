DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    salary NUMERIC(12, 2),
    hire_date DATE,
    active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50),
    meta_info TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    status VARCHAR(50),
    priority INTEGER,
    budget_allocated NUMERIC(15, 2),
    is_internal BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    complexity_level INTEGER,
    comments TEXT
);

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Building C', 100000.00);

INSERT INTO employees (first_name, last_name, email, department_id, salary, role) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000.00, 'Lead Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, salary, role) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 85000.00, 'Developer');
INSERT INTO employees (first_name, last_name, email, department_id, salary, role) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 70000.00, 'Analyst');

INSERT INTO projects (title, description, manager_id, status, priority, budget_allocated) VALUES ('Migration Project', 'Database migration to Postgres 16', 1, 'In Progress', 1, 50000.00);
INSERT INTO projects (title, description, manager_id, status, priority, budget_allocated) VALUES ('Marketing Campaign', 'Q4 Strategy', 3, 'Planned', 2, 25000.00);

INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours, complexity_level) VALUES (1, 'Schema Design', 1, 40, 5);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours, complexity_level) VALUES (1, 'Data Migration', 2, 80, 8);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours, complexity_level) VALUES (2, 'Market Research', 3, 20, 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours, complexity_level) VALUES (2, 'Social Media Setup', 3, 30, 4);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN profile_summary TEXT;
ALTER TABLE employees ADD COLUMN security_clearance INTEGER;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN documentation_link TEXT;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN related_url TEXT;

COMMENT ON TABLE employees IS 'Table holding core employee records';
COMMENT ON TABLE projects IS 'Table holding project management details';
COMMENT ON COLUMN employees.salary IS 'Annual base salary in USD';
COMMENT ON COLUMN projects.budget_allocated IS 'Total budget allocated for the project duration';

CREATE INDEX idx_employees_dept ON employees(department_id);
CREATE INDEX idx_projects_manager ON projects(manager_id);
CREATE INDEX idx_tasks_project ON project_tasks(project_id);
CREATE INDEX idx_tasks_employee ON project_tasks(assigned_to);

INSERT INTO departments (name, location, budget) VALUES ('Finance', 'Building A', 300000.00);
INSERT INTO departments (name, location, budget) VALUES ('Support', 'Building B', 150000.00);
INSERT INTO departments (name, location, budget) VALUES ('Operations', 'Building C', 400000.00);

UPDATE employees SET salary = salary * 1.05 WHERE role LIKE '%Engineer%';
UPDATE projects SET status = 'Completed' WHERE end_date < CURRENT_DATE;

INSERT INTO employees (first_name, last_name, email, department_id, salary, role) VALUES ('Diana', 'Prince', 'diana@company.com', 3, 90000.00, 'Manager');
INSERT INTO employees (first_name, last_name, email, department_id, salary, role) VALUES ('Edward', 'Norton', 'edward@company.com', 4, 75000.00, 'Finance Analyst');
INSERT INTO employees (first_name, last_name, email, department_id, salary, role) VALUES ('Fiona', 'Gallagher', 'fiona@company.com', 5, 60000.00, 'Support Lead');

ALTER TABLE departments ADD COLUMN department_head_id INTEGER REFERENCES employees(id);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;

INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours, complexity_level) VALUES (1, 'Code Review', 2, 10, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours, complexity_level) VALUES (2, 'Meeting with Stakeholders', 3, 5, 1);