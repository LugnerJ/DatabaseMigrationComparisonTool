DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS intern_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    budget NUMERIC(15, 2),
    headquarters_location TEXT,
    established_date DATE,
    department_code VARCHAR(10) UNIQUE,
    description TEXT,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    job_title TEXT,
    phone_number TEXT,
    manager_id INTEGER REFERENCES employees(employee_id),
    address_line_1 TEXT,
    city TEXT,
    postal_code TEXT,
    country TEXT,
    date_of_birth DATE,
    emergency_contact_name TEXT,
    emergency_contact_phone TEXT,
    is_full_time BOOLEAN DEFAULT TRUE,
    contract_start_date DATE,
    contract_end_date DATE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    project_lead_id INTEGER REFERENCES employees(employee_id),
    start_date DATE,
    end_date DATE,
    status TEXT,
    budget_allocated NUMERIC(15, 2),
    priority_level INTEGER,
    client_name TEXT,
    project_notes TEXT,
    is_public BOOLEAN DEFAULT FALSE,
    project_phase TEXT,
    archived BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title TEXT NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    priority TEXT,
    status TEXT,
    hours_estimated INTEGER,
    hours_actual INTEGER,
    completion_percentage INTEGER,
    is_blocked BOOLEAN DEFAULT FALSE,
    blocked_reason TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role TEXT,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER intern_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager_user;

GRANT SELECT ON departments TO intern_user;
GRANT SELECT ON employees TO intern_user;
GRANT SELECT ON projects TO intern_user;
GRANT SELECT ON tasks TO intern_user;
GRANT SELECT, INSERT ON task_comments TO intern_user;

INSERT INTO departments (name, budget, headquarters_location, department_code) VALUES ('Engineering', 500000.00, 'New York', 'ENG01');
INSERT INTO departments (name, budget, headquarters_location, department_code) VALUES ('Human Resources', 100000.00, 'London', 'HR01');
INSERT INTO departments (name, budget, headquarters_location, department_code) VALUES ('Marketing', 250000.00, 'San Francisco', 'MKT01');

INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 85000.00, 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 95000.00, 'Engineering Manager');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', 2, 60000.00, 'HR Assistant');

INSERT INTO projects (project_name, project_lead_id, status, budget_allocated) VALUES ('Migration Alpha', 2, 'In Progress', 50000.00);
INSERT INTO projects (project_name, project_lead_id, status, budget_allocated) VALUES ('Web Redesign', 2, 'Planning', 75000.00);

INSERT INTO tasks (project_id, title, assigned_to, priority, status, hours_estimated) VALUES (1, 'Setup Database', 1, 'High', 'In Progress', 20);
INSERT INTO tasks (project_id, title, assigned_to, priority, status, hours_estimated) VALUES (1, 'Configure AWS', 1, 'Medium', 'Pending', 15);

INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (1, 1, 'Started working on the schema');
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (1, 2, 'Ensure indexes are added for performance');

INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 1, 'Developer');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 2, 'Lead');

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN created_by_user_id INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN internal_mail_stop TEXT;
ALTER TABLE employees ADD COLUMN clearance_level INTEGER DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN region TEXT;
ALTER TABLE tasks ADD COLUMN recurrence_rule TEXT;
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;