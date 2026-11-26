DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user;

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_assigned VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50),
    complexity_level INTEGER,
    estimated_hours NUMERIC(10, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE ON departments, employees, projects, project_members, project_tasks TO manager_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;
GRANT manager_role TO app_user;
GRANT developer_role TO app_user;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(200);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(50);
ALTER TABLE project_members ADD COLUMN hours_allocated NUMERIC(10, 2);
ALTER TABLE project_members ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN tags TEXT[];

INSERT INTO departments (name, location, budget, internal_code, region, cost_center_id) VALUES ('Engineering', 'New York', 500000.00, 'ENG-001', 'North', 'CC-100');
INSERT INTO departments (name, location, budget, internal_code, region, cost_center_id) VALUES ('Marketing', 'London', 250000.00, 'MKT-002', 'Europe', 'CC-200');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, phone_number, address) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 85000.00, '555-0101', '123 Maple St');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, phone_number, address) VALUES (1, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 92000.00, '555-0102', '456 Oak St');
INSERT INTO projects (department_id, name, description, start_date, status, priority, budget_limit, risk_level) VALUES (1, 'Cloud Migration', 'Migrate on-prem servers to AWS', '2023-06-01', 'In Progress', 1, 150000.00, 'Low');
INSERT INTO project_members (project_id, employee_id, role_assigned, hours_allocated, is_lead) VALUES (1, 1, 'Lead Architect', 40.0, TRUE);
INSERT INTO project_tasks (project_id, assigned_to, title, status, complexity_level, estimated_hours) VALUES (1, 2, 'Setup VPC', 'Pending', 3, 20.0);
INSERT INTO project_tasks (project_id, assigned_to, title, status, complexity_level, estimated_hours) VALUES (1, 1, 'Configure S3', 'Active', 2, 10.0);
INSERT INTO project_tasks (project_id, assigned_to, title, status, complexity_level, estimated_hours) VALUES (1, 2, 'IAM Policy Audit', 'Active', 5, 40.0);
INSERT INTO project_tasks (project_id, assigned_to, title, status, complexity_level, estimated_hours) VALUES (1, 1, 'Database Migration', 'Pending', 8, 80.0);
INSERT INTO project_tasks (project_id, assigned_to, title, status, complexity_level, estimated_hours) VALUES (1, 2, 'Data Validation', 'Pending', 4, 30.0);
INSERT INTO project_tasks (project_id, assigned_to, title, status, complexity_level, estimated_hours) VALUES (1, 1, 'Documentation', 'Pending', 2, 15.0);
INSERT INTO project_tasks (project_id, assigned_to, title, status, complexity_level, estimated_hours) VALUES (1, 2, 'Backup Config', 'Completed', 1, 5.0);
INSERT INTO project_tasks (project_id, assigned_to, title, status, complexity_level, estimated_hours) VALUES (1, 1, 'Cleanup', 'Pending', 1, 5.0);
INSERT INTO project_tasks (project_id, assigned_to, title, status, complexity_level, estimated_hours) VALUES (1, 2, 'Testing', 'Pending', 3, 25.0);
INSERT INTO project_tasks (project_id, assigned_to, title, status, complexity_level, estimated_hours) VALUES (1, 1, 'Deployment', 'Pending', 6, 20.0);
INSERT INTO project_tasks (project_id, assigned_to, title, status, complexity_level, estimated_hours) VALUES (1, 2, 'Rollback Plan', 'Pending', 4, 15.0);