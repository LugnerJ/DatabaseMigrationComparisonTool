DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS developer_user;
DROP USER IF EXISTS analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER,
    code CHAR(5) UNIQUE
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id),
    priority INTEGER DEFAULT 1,
    description TEXT,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    task_name VARCHAR(255),
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    notes TEXT
);

CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO developer_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO developer_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO developer_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE departments ADD COLUMN department_head VARCHAR(255);
ALTER TABLE departments ADD COLUMN internal_mail_stop VARCHAR(50);

INSERT INTO departments (name, location, budget, code) VALUES ('Engineering', 'Building A', 500000.00, 'ENG01');
INSERT INTO departments (name, location, budget, code) VALUES ('Human Resources', 'Building B', 100000.00, 'HR001');
INSERT INTO departments (name, location, budget, code) VALUES ('Marketing', 'Building C', 250000.00, 'MKT01');

INSERT INTO employees (first_name, last_name, email, department_id, salary, role) VALUES ('John', 'Doe', 'jdoe@corp.com', 1, 85000.00, 'Developer');
INSERT INTO employees (first_name, last_name, email, department_id, salary, role) VALUES ('Jane', 'Smith', 'jsmith@corp.com', 2, 75000.00, 'HR Manager');
INSERT INTO employees (first_name, last_name, email, department_id, salary, role) VALUES ('Alice', 'Brown', 'abrown@corp.com', 3, 65000.00, 'Analyst');

INSERT INTO projects (project_name, department_id, priority, description, status) VALUES ('Cloud Migration', 1, 1, 'Migrating core services to AWS', 'in_progress');
INSERT INTO projects (project_name, department_id, priority, description, status) VALUES ('Annual Review', 2, 2, 'Performance reviews for 2024', 'planned');

INSERT INTO project_tasks (project_id, assigned_to, task_name, due_date, estimated_hours) VALUES (1, 1, 'Define Infrastructure', '2024-12-01', 40);
INSERT INTO project_tasks (project_id, assigned_to, task_name, due_date, estimated_hours) VALUES (1, 1, 'Data Backup', '2024-12-05', 20);
INSERT INTO project_tasks (project_id, assigned_to, task_name, due_date, estimated_hours) VALUES (2, 2, 'Send Notifications', '2024-11-15', 10);

INSERT INTO employees (first_name, last_name, email, department_id, salary, role) VALUES ('Bob', 'Wilson', 'bwilson@corp.com', 1, 95000.00, 'Architect');
INSERT INTO employees (first_name, last_name, email, department_id, salary, role) VALUES ('Charlie', 'Davis', 'cdavis@corp.com', 1, 70000.00, 'Junior Dev');

INSERT INTO projects (project_name, department_id, priority, description, status) VALUES ('Security Audit', 1, 1, 'Full system security review', 'planned');
INSERT INTO projects (project_name, department_id, priority, description, status) VALUES ('Brand Refresh', 3, 3, 'Logo and Website redesign', 'planned');

INSERT INTO project_tasks (project_id, assigned_to, task_name, due_date, estimated_hours) VALUES (3, 4, 'Vulnerability Scan', '2024-12-20', 30);
INSERT INTO project_tasks (project_id, assigned_to, task_name, due_date, estimated_hours) VALUES (3, 5, 'Patch System', '2024-12-25', 50);
INSERT INTO project_tasks (project_id, assigned_to, task_name, due_date, estimated_hours) VALUES (4, 3, 'Draft Concept', '2024-12-10', 80);

ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'new';
ALTER TABLE project_tasks ALTER COLUMN completed SET DEFAULT FALSE;
ALTER TABLE departments ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ALTER COLUMN updated_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE employees ALTER COLUMN hire_date SET DEFAULT CURRENT_DATE;
ALTER TABLE projects ALTER COLUMN start_date SET DEFAULT CURRENT_DATE;
ALTER TABLE project_tasks ALTER COLUMN due_date SET DEFAULT CURRENT_DATE;

COMMENT ON TABLE departments IS 'Stores information regarding corporate departments';
COMMENT ON TABLE employees IS 'Registry of current employees';
COMMENT ON TABLE projects IS 'List of active and future corporate projects';
COMMENT ON TABLE project_tasks IS 'Granular breakdown of tasks for each project';

CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_proj_dept ON projects(department_id);
CREATE INDEX idx_task_proj ON project_tasks(project_id);
CREATE INDEX idx_task_emp ON project_tasks(assigned_to);
CREATE INDEX idx_dept_name ON departments(name);
CREATE INDEX idx_emp_email ON employees(email);
CREATE INDEX idx_proj_status ON projects(status);
CREATE INDEX idx_task_due ON project_tasks(due_date);
CREATE INDEX idx_emp_lname ON employees(last_name);
CREATE INDEX idx_dept_code ON departments(code);