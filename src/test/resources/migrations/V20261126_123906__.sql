DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_name VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    office_code VARCHAR(10)
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    job_title VARCHAR(100),
    is_remote BOOLEAN DEFAULT FALSE,
    phone_number VARCHAR(20),
    years_of_service INTEGER DEFAULT 0
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER,
    budget_allocated INTEGER,
    description TEXT,
    owner_id INTEGER REFERENCES employees(employee_id),
    is_confidential BOOLEAN DEFAULT FALSE,
    category_id INTEGER
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    task_name VARCHAR(255),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    difficulty_rating INTEGER,
    notes TEXT,
    created_by VARCHAR(100),
    last_modified TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description TEXT,
    hours_logged INTEGER,
    assignment_date DATE,
    status_code VARCHAR(10),
    approval_status BOOLEAN DEFAULT FALSE,
    reviewer_comments TEXT,
    version_number INTEGER DEFAULT 1
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN milestone_marker BOOLEAN;

INSERT INTO departments (name, location, budget, office_code, internal_code) VALUES ('Engineering', 'Building A', 500000.00, 'ENG01', 'DEPT_ENG');
INSERT INTO departments (name, location, budget, office_code, internal_code) VALUES ('HR', 'Building B', 100000.00, 'HR01', 'DEPT_HR');

INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', 85000, 'Senior Developer');
INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) VALUES (1, 'Jane', 'Smith', 'jane.smith@corp.com', 92000, 'Team Lead');

INSERT INTO projects (name, status, priority_level, budget_allocated, description) VALUES ('Cloud Migration', 'IN_PROGRESS', 1, 50000, 'Migrate servers to AWS');
INSERT INTO projects (name, status, priority_level, budget_allocated, description) VALUES ('Database Upgrade', 'PLANNING', 2, 25000, 'PostgreSQL 16 update');

INSERT INTO tasks (project_id, assigned_to, task_name, due_date, estimated_hours, difficulty_rating) VALUES (1, 1, 'Setup VPC', '2023-12-01 09:00:00', 40, 5);
INSERT INTO tasks (project_id, assigned_to, task_name, due_date, estimated_hours, difficulty_rating) VALUES (1, 2, 'IAM Policies', '2023-12-05 17:00:00', 20, 3);

INSERT INTO project_assignments (project_id, employee_id, role_description, hours_logged, assignment_date) VALUES (1, 1, 'Cloud Architect', 120, '2023-11-01');
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_logged, assignment_date) VALUES (2, 2, 'DBA', 80, '2023-11-15');

INSERT INTO departments (name, location, budget, office_code, internal_code) VALUES ('Sales', 'Building C', 250000.00, 'SLS01', 'DEPT_SLS');
INSERT INTO departments (name, location, budget, office_code, internal_code) VALUES ('Marketing', 'Building C', 150000.00, 'MKT01', 'DEPT_MKT');
INSERT INTO departments (name, location, budget, office_code, internal_code) VALUES ('Finance', 'Building D', 300000.00, 'FIN01', 'DEPT_FIN');

INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) VALUES (2, 'Alice', 'Brown', 'alice.b@corp.com', 60000, 'HR Coordinator');
INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) VALUES (3, 'Bob', 'White', 'bob.w@corp.com', 70000, 'Sales Manager');
INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) VALUES (4, 'Charlie', 'Black', 'charlie.b@corp.com', 65000, 'Marketing Specialist');
INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) VALUES (5, 'Diana', 'Green', 'diana.g@corp.com', 95000, 'Financial Analyst');

INSERT INTO projects (name, status, priority_level, budget_allocated, description) VALUES ('Q4 Review', 'COMPLETED', 3, 10000, 'Quarterly report generation');
INSERT INTO projects (name, status, priority_level, budget_allocated, description) VALUES ('Market Research', 'IN_PROGRESS', 2, 35000, 'Regional trends analysis');

INSERT INTO tasks (project_id, assigned_to, task_name, due_date, estimated_hours, difficulty_rating) VALUES (3, 5, 'Audit Books', '2023-12-20 12:00:00', 100, 8);
INSERT INTO tasks (project_id, assigned_to, task_name, due_date, estimated_hours, difficulty_rating) VALUES (4, 4, 'Data collection', '2023-12-15 15:00:00', 60, 4);

ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'PLANNED';
ALTER TABLE tasks ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE employees ALTER COLUMN years_of_service SET DEFAULT 0;
ALTER TABLE project_assignments ALTER COLUMN approval_status SET DEFAULT FALSE;
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;

INSERT INTO departments (name, location, budget, office_code, internal_code) VALUES ('Legal', 'Building E', 120000.00, 'LGL01', 'DEPT_LGL');
INSERT INTO departments (name, location, budget, office_code, internal_code) VALUES ('Support', 'Building F', 80000.00, 'SUP01', 'DEPT_SUP');
INSERT INTO departments (name, location, budget, office_code, internal_code) VALUES ('Logistics', 'Building F', 110000.00, 'LOG01', 'DEPT_LOG');
INSERT INTO departments (name, location, budget, office_code, internal_code) VALUES ('Research', 'Building G', 400000.00, 'RES01', 'DEPT_RES');
INSERT INTO departments (name, location, budget, office_code, internal_code) VALUES ('Security', 'Building H', 200000.00, 'SEC01', 'DEPT_SEC');

INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) VALUES (6, 'Edward', 'Norton', 'edward.n@corp.com', 110000, 'Lead Counsel');
INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) VALUES (7, 'Frank', 'Castel', 'frank.c@corp.com', 45000, 'Technician');
INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) VALUES (8, 'Gina', 'Davis', 'gina.d@corp.com', 55000, 'Logistics Lead');
INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) VALUES (9, 'Hank', 'Pym', 'hank.p@corp.com', 120000, 'Research Scientist');
INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) VALUES (10, 'Ivy', 'Pepper', 'ivy.p@corp.com', 65000, 'Security Officer');

INSERT INTO projects (name, status, priority_level, budget_allocated, description) VALUES ('Patent Filing', 'PLANNING', 1, 15000, 'Legal patent protection');
INSERT INTO projects (name, status, priority_level, budget_allocated, description) VALUES ('System Audit', 'IN_PROGRESS', 2, 20000, 'Annual security review');
INSERT INTO projects (name, status, priority_level, budget_allocated, description) VALUES ('New Warehouse', 'PLANNED', 3, 200000, 'Expansion project');
INSERT INTO projects (name, status, priority_level, budget_allocated, description) VALUES ('Formula R&D', 'IN_PROGRESS', 1, 300000, 'Advanced chemical formula research');
INSERT INTO projects (name, status, priority_level, budget_allocated, description) VALUES ('Access Control', 'IN_PROGRESS', 2, 50000, 'Biometric locks setup');

INSERT INTO tasks (project_id, assigned_to, task_name, due_date, estimated_hours, difficulty_rating) VALUES (5, 6, 'Submit Filing', '2024-01-01 10:00:00', 30, 4);
INSERT INTO tasks (project_id, assigned_to, task_name, due_date, estimated_hours, difficulty_rating) VALUES (6, 10, 'Check firewalls', '2023-12-25 09:00:00', 50, 6);
INSERT INTO tasks (project_id, assigned_to, task_name, due_date, estimated_hours, difficulty_rating) VALUES (7, 8, 'Architect Design', '2024-02-01 08:00:00', 200, 9);
INSERT INTO tasks (project_id, assigned_to, task_name, due_date, estimated_hours, difficulty_rating) VALUES (8, 9, 'Lab Testing', '2024-03-01 12:00:00', 500, 10);
INSERT INTO tasks (project_id, assigned_to, task_name, due_date, estimated_hours, difficulty_rating) VALUES (9, 10, 'Camera Install', '2024-01-15 10:00:00', 40, 5);

INSERT INTO project_assignments (project_id, employee_id, role_description, hours_logged, assignment_date) VALUES (5, 6, 'Legal Counsel', 10, '2023-12-01');
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_logged, assignment_date) VALUES (6, 10, 'Security Specialist', 45, '2023-12-05');
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_logged, assignment_date) VALUES (7, 8, 'Manager', 150, '2023-12-10');
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_logged, assignment_date) VALUES (8, 9, 'Principal Researcher', 450, '2023-12-12');
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_logged, assignment_date) VALUES (9, 10, 'Tech Lead', 35, '2023-12-15');

ALTER TABLE departments ADD COLUMN head_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN is_urgent BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN completion_date DATE;

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM manager_user;
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM analyst_user;
GRANT SELECT, INSERT, UPDATE ON departments, employees, projects, tasks, project_assignments TO manager_user;
GRANT SELECT ON departments, employees, projects, tasks TO analyst_user