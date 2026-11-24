DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) UNIQUE NOT NULL,
    office_location TEXT,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    role_title VARCHAR(100)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    description TEXT
);

CREATE TABLE project_metadata (
    project_id INTEGER PRIMARY KEY REFERENCES projects(id),
    tags TEXT[],
    internal_notes TEXT,
    risk_level INTEGER,
    last_updated TIMESTAMP
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    assigned_role VARCHAR(100),
    hours_allocated INTEGER,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    details TEXT,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    assigned_to INTEGER REFERENCES employees(id)
);

CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_metadata TO analyst_user;
GRANT SELECT ON project_members TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_metadata TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_user;

INSERT INTO departments (name, code, office_location, budget) VALUES ('Engineering', 'ENG-01', 'Floor 1', 500000.00);
INSERT INTO departments (name, code, office_location, budget) VALUES ('Human Resources', 'HR-01', 'Floor 2', 150000.00);
INSERT INTO departments (name, code, office_location, budget) VALUES ('Marketing', 'MKT-01', 'Floor 3', 250000.00);

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, role_title) VALUES (1, 'John', 'Doe', 'jdoe@company.com', '2020-01-15', 85000, 'Senior Engineer');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, role_title) VALUES (1, 'Jane', 'Smith', 'jsmith@company.com', '2021-03-10', 92000, 'Lead Engineer');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, role_title) VALUES (2, 'Bob', 'Brown', 'bbrown@company.com', '2019-06-01', 60000, 'HR Coordinator');

INSERT INTO projects (name, start_date, end_date, status, priority, description) VALUES ('Database Migration', '2023-01-01', '2023-12-31', 'In Progress', 1, 'Migration of legacy systems to PostgreSQL');
INSERT INTO projects (name, start_date, end_date, status, priority, description) VALUES ('Cloud Infra', '2023-02-01', '2023-06-01', 'Completed', 2, 'Move to cloud infrastructure');

INSERT INTO project_metadata (project_id, tags, internal_notes, risk_level, last_updated) VALUES (1, ARRAY['db', 'sql', 'migration'], 'Critical path project', 5, CURRENT_TIMESTAMP);
INSERT INTO project_metadata (project_id, tags, internal_notes, risk_level, last_updated) VALUES (2, ARRAY['cloud', 'aws'], 'Minor upgrades', 2, CURRENT_TIMESTAMP);

INSERT INTO project_members (project_id, employee_id, assigned_role, hours_allocated) VALUES (1, 1, 'Developer', 400);
INSERT INTO project_members (project_id, employee_id, assigned_role, hours_allocated) VALUES (1, 2, 'Lead', 500);
INSERT INTO project_members (project_id, employee_id, assigned_role, hours_allocated) VALUES (2, 1, 'Consultant', 100);

INSERT INTO project_tasks (project_id, title, details, due_date, is_completed, assigned_to) VALUES (1, 'Schema Design', 'Define table structures', '2023-03-01', TRUE, 1);
INSERT INTO project_tasks (project_id, title, details, due_date, is_completed, assigned_to) VALUES (1, 'Data Import', 'Run migration scripts', '2023-05-01', FALSE, 2);
INSERT INTO project_tasks (project_id, title, details, due_date, is_completed, assigned_to) VALUES (2, 'Networking', 'Configure VPC', '2023-03-15', TRUE, 1);

ALTER TABLE employees ADD COLUMN seniority_level INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_value NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER REFERENCES employees(id);
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER REFERENCES project_tasks(id);
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(id);
ALTER TABLE departments ADD COLUMN facility_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_remote_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_metadata ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE project_metadata ADD COLUMN phase VARCHAR(50);
ALTER TABLE project_metadata ADD COLUMN audit_log_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN join_date DATE DEFAULT CURRENT_DATE;
ALTER TABLE project_members ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE project_members ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE project_tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE project_metadata ALTER COLUMN risk_level SET DEFAULT 1;
ALTER TABLE departments ALTER COLUMN budget SET DEFAULT 0;
ALTER TABLE project_members ALTER COLUMN hours_allocated SET DEFAULT 0;
ALTER TABLE employees RENAME COLUMN remote_work_status TO is_remote_eligible;
ALTER TABLE projects RENAME COLUMN description TO overview;
ALTER TABLE project_tasks RENAME COLUMN details TO task_description;
ALTER TABLE departments RENAME COLUMN office_location TO campus_site;
ALTER TABLE project_metadata RENAME COLUMN risk_level TO risk_score;
ALTER TABLE project_members RENAME COLUMN assigned_role TO project_function;