DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS companies;
DROP USER IF EXISTS service_app_user;
CREATE TABLE companies (
    company_id SERIAL PRIMARY KEY,
    company_name TEXT NOT NULL,
    tax_identifier TEXT UNIQUE NOT NULL,
    founded_date DATE DEFAULT CURRENT_DATE,
    headquarters_city TEXT,
    annual_revenue NUMERIC(15, 2),
    registration_number TEXT,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    company_id INT REFERENCES companies(company_id),
    dept_name TEXT NOT NULL,
    cost_center_code TEXT UNIQUE,
    manager_name TEXT,
    office_floor INT,
    building_code TEXT,
    budget_allocation NUMERIC(12, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    dept_id INT REFERENCES departments(dept_id),
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    date_of_birth DATE,
    hire_date DATE DEFAULT CURRENT_DATE,
    job_title TEXT,
    salary NUMERIC(10, 2),
    is_remote BOOLEAN DEFAULT FALSE,
    emergency_contact_name TEXT,
    emergency_contact_phone TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    company_id INT REFERENCES companies(company_id),
    project_name TEXT NOT NULL,
    project_code TEXT UNIQUE NOT NULL,
    start_date DATE,
    end_date DATE,
    is_billable BOOLEAN DEFAULT TRUE,
    priority_level INT DEFAULT 1,
    project_manager_id INT REFERENCES employees(emp_id),
    total_budget NUMERIC(15, 2),
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    emp_id INT REFERENCES employees(emp_id),
    assignment_start DATE DEFAULT CURRENT_DATE,
    assignment_end DATE,
    role_in_project TEXT,
    allocated_percentage INT DEFAULT 100,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES employees(emp_id),
    task_name TEXT NOT NULL,
    task_priority TEXT,
    estimated_hours INT,
    actual_hours INT,
    status TEXT DEFAULT 'pending',
    due_date DATE,
    completion_percentage INT DEFAULT 0,
    dependency_task_id INT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON companies TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_app_user;
INSERT INTO companies (company_name, tax_identifier, headquarters_city) VALUES ('Global Tech Solutions', 'TAX-998877', 'New York');
INSERT INTO departments (company_id, dept_name, cost_center_code) VALUES (1, 'Engineering', 'ENG-001');
INSERT INTO employees (dept_id, first_name, last_name, email) VALUES (1, 'John', 'Doe', 'jdoe@tech.com');
INSERT INTO projects (company_id, project_name, project_code, project_manager_id) VALUES (1, 'Cloud Migration', 'PROJ-CLOUD', 1);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status) VALUES (1, 1, 'Analyze Infrastructure', 'in-progress');
UPDATE employees SET job_title = 'Senior Developer' WHERE email = 'jdoe@tech.com';
UPDATE projects SET total_budget = 500000.00 WHERE project_code = 'PROJ-CLOUD';
INSERT INTO departments (company_id, dept_name, cost_center_code) VALUES (1, 'Human Resources', 'HR-002');
INSERT INTO employees (dept_id, first_name, last_name, email) VALUES (2, 'Jane', 'Smith', 'jsmith@tech.com');
INSERT INTO project_members (project_id, emp_id, role_in_project) VALUES (1, 2, 'Project Analyst');
INSERT INTO project_tasks (project_id, assigned_to, task_name, status) VALUES (1, 2, 'Draft Requirements', 'pending');
UPDATE departments SET office_floor = 5 WHERE dept_name = 'Engineering';
UPDATE companies SET annual_revenue = 1500000.00 WHERE company_name = 'Global Tech Solutions';
UPDATE employees SET salary = 95000.00 WHERE email = 'jdoe@tech.com';
UPDATE project_tasks SET estimated_hours = 40 WHERE task_name = 'Analyze Infrastructure';
ALTER TABLE employees ADD COLUMN middle_name TEXT;
ALTER TABLE companies ADD COLUMN website_url TEXT;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN contact_email TEXT;
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE companies ADD COLUMN sector TEXT;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN region TEXT;
ALTER TABLE project_members ADD COLUMN security_clearance_level INT;
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;