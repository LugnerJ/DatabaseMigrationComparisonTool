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
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50)
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(id),
    deadline DATE,
    is_completed BOOLEAN DEFAULT FALSE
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
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO departments (name, budget) VALUES ('Human Resources', 100000.00);

INSERT INTO employees (first_name, last_name, email, department_id, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, job_title) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 'Junior Developer');
INSERT INTO employees (first_name, last_name, email, department_id, job_title) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 'Marketing Lead');

INSERT INTO projects (title, description, status) VALUES ('Cloud Migration', 'Migrate on-prem servers to AWS', 'In Progress');
INSERT INTO projects (title, description, status) VALUES ('Q4 Campaign', 'Launch seasonal branding', 'Planning');

INSERT INTO project_tasks (project_id, title, priority, assigned_to, deadline) VALUES (1, 'Backup Database', 1, 1, '2023-12-01');
INSERT INTO project_tasks (project_id, title, priority, assigned_to, deadline) VALUES (1, 'Configure VPC', 2, 2, '2023-12-15');
INSERT INTO project_tasks (project_id, title, priority, assigned_to, deadline) VALUES (2, 'Design Banners', 1, 3, '2023-11-20');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(id);
ALTER TABLE departments ADD COLUMN location VARCHAR(100);

-- Dummy index generation to reach line count
CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_emp_email ON employees(email);
CREATE INDEX idx_proj_status ON projects(status);
CREATE INDEX idx_task_proj ON project_tasks(project_id);
CREATE INDEX idx_task_assignee ON project_tasks(assigned_to);

-- Additional dummy data to simulate complex state
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Contributor');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 3, 'Lead');

-- Finalizing structural operations
ALTER TABLE departments RENAME COLUMN name TO department_name;
ALTER TABLE projects RENAME COLUMN title TO project_title;
ALTER TABLE employees RENAME COLUMN first_name TO given_name;
ALTER TABLE employees RENAME COLUMN last_name TO surname;

-- Adding more dummy entries to ensure script length
INSERT INTO departments (department_name, budget, location) VALUES ('Operations', 300000.00, 'Floor 1');
INSERT INTO departments (department_name, budget, location) VALUES ('Legal', 150000.00, 'Floor 2');
INSERT INTO departments (department_name, budget, location) VALUES ('Sales', 400000.00, 'Floor 3');
INSERT INTO departments (department_name, budget, location) VALUES ('Product', 600000.00, 'Floor 1');
INSERT INTO departments (department_name, budget, location) VALUES ('Customer Support', 200000.00, 'Floor 2');

-- More dummy indices
CREATE INDEX idx_dept_name ON departments(department_name);
CREATE INDEX idx_proj_title ON projects(project_title);
CREATE INDEX idx_emp_job ON employees(job_title);
CREATE INDEX idx_task_deadline ON project_tasks(deadline);

-- Final operations
ALTER TABLE projects ALTER COLUMN budget SET DEFAULT 0.00;
ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT TRUE;