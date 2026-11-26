DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS intern_user;

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE intern_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    salary NUMERIC(12, 2),
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(50) DEFAULT 'active',
    emergency_contact VARCHAR(255),
    years_experience INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    lead_emp_id INTEGER REFERENCES employees(emp_id),
    priority_level INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    description TEXT,
    estimated_hours INTEGER,
    client_name VARCHAR(255)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(100),
    assigned_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(emp_id),
    deadline DATE,
    completion_percentage INTEGER DEFAULT 0,
    is_completed BOOLEAN DEFAULT FALSE,
    notes TEXT,
    priority_order INTEGER,
    created_by VARCHAR(100)
);

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT ON departments TO developer_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT ON projects TO intern_user;
GRANT SELECT ON project_tasks TO intern_user;

ALTER TABLE employees ADD COLUMN middle_initial CHAR(1);
ALTER TABLE employees ADD COLUMN bonus_percentage NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE projects ADD COLUMN budget_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN audit_trail_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN verification_code VARCHAR(20);

INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (2, 'Design', 'Building B', 250000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, job_title) VALUES (1, 'John', 'Doe', 'john@company.com', 85000, 'Lead Engineer');
INSERT INTO projects (project_id, project_name, lead_emp_id, priority_level) VALUES (101, 'Alpha', 1, 1);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to) VALUES (1001, 101, 'Setup DB', 1);

UPDATE employees SET salary = salary * 1.05 WHERE dept_id = 1;
UPDATE projects SET is_active = FALSE WHERE end_date < CURRENT_DATE;
UPDATE project_tasks SET completion_percentage = 100, is_completed = TRUE WHERE task_id = 1001;

INSERT INTO employees (emp_id, first_name, last_name, email, salary, job_title) VALUES (2, 'Jane', 'Smith', 'jane@company.com', 75000, 'Designer');
INSERT INTO project_members (member_id, project_id, emp_id, role_name) VALUES (1, 101, 2, 'UI Specialist');

ALTER TABLE projects ADD COLUMN department_assignment INTEGER;
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN;
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN internal_review_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN;
ALTER TABLE departments ADD COLUMN contact_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);

-- Finalizing structural integrity
ALTER TABLE employees ALTER COLUMN status SET DEFAULT 'active';
ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 3;
ALTER TABLE project_tasks ALTER COLUMN completion_percentage SET DEFAULT 0;
ALTER TABLE project_tasks ALTER COLUMN is_completed SET DEFAULT FALSE;

-- Ensure constraints remain consistent
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (3, 'HR', 'Building C', 150000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, job_title, dept_id) VALUES (3, 'Bob', 'Ross', 'bob@company.com', 60000, 'HR Admin', 3);

-- Perform metadata cleanup simulation
UPDATE departments SET dept_name = UPPER(dept_name);
UPDATE employees SET email = LOWER(email);

-- Final Table constraints modification
ALTER TABLE employees ADD COLUMN hire_quarter INTEGER;
ALTER TABLE employees ADD COLUMN active_project_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN estimation_accuracy INTEGER;
ALTER TABLE departments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;

-- End of migration script
SELECT count(*) FROM employees;