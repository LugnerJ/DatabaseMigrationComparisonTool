DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    code TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    location TEXT
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    department_id INTEGER REFERENCES departments(id),
    salary INTEGER,
    status TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget INTEGER,
    owner_id INTEGER REFERENCES employees(id),
    priority INTEGER DEFAULT 1
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role TEXT,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;

ALTER TABLE employees ADD COLUMN middle_name TEXT;
ALTER TABLE employees ADD COLUMN phone_number TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_name TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_phone TEXT;
ALTER TABLE employees ADD COLUMN personal_email TEXT;
ALTER TABLE employees ADD COLUMN job_title TEXT;
ALTER TABLE employees ADD COLUMN office_building TEXT;
ALTER TABLE employees ADD COLUMN office_floor TEXT;
ALTER TABLE employees ADD COLUMN manager_id INTEGER;
ALTER TABLE employees ADD COLUMN work_shift TEXT;

ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN category TEXT;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE projects ADD COLUMN risk_level TEXT;
ALTER TABLE projects ADD COLUMN client_name TEXT;
ALTER TABLE projects ADD COLUMN external_reference_id TEXT;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE projects ADD COLUMN last_audit_date DATE;
ALTER TABLE projects ADD COLUMN audit_notes TEXT;
ALTER TABLE projects ADD COLUMN department_id INTEGER;

ALTER TABLE departments ADD COLUMN budget_center_code TEXT;
ALTER TABLE departments ADD COLUMN division TEXT;
ALTER TABLE departments ADD COLUMN regional_lead_id INTEGER;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE departments ADD COLUMN is_internal BOOLEAN;
ALTER TABLE departments ADD COLUMN contact_email TEXT;
ALTER TABLE departments ADD COLUMN office_capacity INTEGER;
ALTER TABLE departments ADD COLUMN security_clearance_required BOOLEAN;
ALTER TABLE departments ADD COLUMN tax_id_number TEXT;
ALTER TABLE departments ADD COLUMN fiscal_year_start INTEGER;

INSERT INTO departments (name, code, location) VALUES ('Engineering', 'ENG', 'Building A');
INSERT INTO departments (name, code, location) VALUES ('Human Resources', 'HR', 'Building B');
INSERT INTO departments (name, code, location) VALUES ('Marketing', 'MKT', 'Building C');
INSERT INTO departments (name, code, location) VALUES ('Finance', 'FIN', 'Building D');
INSERT INTO departments (name, code, location) VALUES ('Sales', 'SAL', 'Building E');

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'j.doe@company.com', 1, 80000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'j.smith@company.com', 2, 75000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Brown', 'a.brown@company.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'White', 'b.white@company.com', 3, 60000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Charlie', 'Green', 'c.green@company.com', 4, 85000);

INSERT INTO projects (title, description, budget, owner_id) VALUES ('Alpha', 'Core System Upgrade', 500000, 3);
INSERT INTO projects (title, description, budget, owner_id) VALUES ('Beta', 'Market Expansion', 250000, 4);
INSERT INTO projects (title, description, budget, owner_id) VALUES ('Gamma', 'Financial Auditing', 150000, 5);

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 3, 'Project Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 4, 'Coordinator');
INSERT INTO project_members (project_id, employee_id, role) VALUES (3, 5, 'Auditor');

UPDATE employees SET job_title = 'Senior Engineer' WHERE id = 1;
UPDATE employees SET job_title = 'HR Manager' WHERE id = 2;
UPDATE employees SET job_title = 'CTO' WHERE id = 3;
UPDATE employees SET job_title = 'Marketing Specialist' WHERE id = 4;
UPDATE employees SET job_title = 'Finance Lead' WHERE id = 5;

UPDATE projects SET progress_percentage = 45 WHERE id = 1;
UPDATE projects SET progress_percentage = 10 WHERE id = 2;
UPDATE projects SET progress_percentage = 90 WHERE id = 3;

ALTER TABLE employees ADD COLUMN access_level INTEGER DEFAULT 1;
ALTER TABLE employees ADD COLUMN secret_question TEXT;
ALTER TABLE employees ADD COLUMN secret_answer TEXT;
ALTER TABLE employees ADD COLUMN last_login_ip TEXT;
ALTER TABLE employees ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN failed_login_attempts INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN session_timeout_minutes INTEGER DEFAULT 30;
ALTER TABLE employees ADD COLUMN preferred_theme TEXT;
ALTER TABLE employees ADD COLUMN language_preference TEXT;
ALTER TABLE employees ADD COLUMN bio TEXT;