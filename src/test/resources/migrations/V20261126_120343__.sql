DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS companies;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;

CREATE TABLE companies (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    tax_id VARCHAR(50) UNIQUE NOT NULL,
    founded_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE,
    region VARCHAR(100),
    headquarters_city VARCHAR(100)
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    company_id INTEGER NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    job_title VARCHAR(100),
    is_manager BOOLEAN DEFAULT FALSE,
    FOREIGN KEY (company_id) REFERENCES companies(id)
);

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    company_id INTEGER NOT NULL,
    manager_id INTEGER,
    dept_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    floor_number INTEGER,
    FOREIGN KEY (company_id) REFERENCES companies(id),
    FOREIGN KEY (manager_id) REFERENCES employees(id)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    dept_id INTEGER NOT NULL,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    deadline DATE,
    status VARCHAR(50),
    priority_level INTEGER DEFAULT 1,
    description TEXT,
    FOREIGN KEY (dept_id) REFERENCES departments(id)
);

CREATE TABLE project_members (
    project_id INTEGER NOT NULL,
    employee_id INTEGER NOT NULL,
    role_assigned VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    PRIMARY KEY (project_id, employee_id),
    FOREIGN KEY (project_id) REFERENCES projects(id),
    FOREIGN KEY (employee_id) REFERENCES employees(id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    assigned_to INTEGER,
    task_name VARCHAR(255) NOT NULL,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    notes TEXT,
    estimated_hours INTEGER,
    FOREIGN KEY (project_id) REFERENCES projects(id),
    FOREIGN KEY (assigned_to) REFERENCES employees(id)
);

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON companies TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_user;

GRANT SELECT ON companies TO reporting_user;
GRANT SELECT ON employees TO reporting_user;
GRANT SELECT ON departments TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON project_members TO reporting_user;
GRANT SELECT ON project_tasks TO reporting_user;

INSERT INTO companies (name, tax_id, region, headquarters_city) VALUES ('Tech Corp', 'TC-998877', 'North', 'New York');
INSERT INTO employees (company_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'John', 'Doe', 'john.doe@techcorp.com', '2020-01-15', 85000.00, 'Developer');
INSERT INTO employees (company_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'Jane', 'Smith', 'jane.smith@techcorp.com', '2019-05-20', 95000.00, 'Manager');
INSERT INTO departments (company_id, manager_id, dept_name, budget, floor_number) VALUES (1, 2, 'Engineering', 500000.00, 3);
INSERT INTO projects (dept_id, project_name, start_date, status, priority_level) VALUES (1, 'Alpha Upgrade', '2023-01-01', 'In Progress', 2);
INSERT INTO project_members (project_id, employee_id, role_assigned, is_lead) VALUES (1, 1, 'Full-stack Engineer', FALSE);
INSERT INTO project_members (project_id, employee_id, role_assigned, is_lead) VALUES (1, 2, 'Project Lead', TRUE);
INSERT INTO project_tasks (project_id, assigned_to, task_name, due_date, is_completed, estimated_hours) VALUES (1, 1, 'Setup DB', '2023-02-01', TRUE, 10);
INSERT INTO project_tasks (project_id, assigned_to, task_name, due_date, is_completed, estimated_hours) VALUES (1, 1, 'API Integration', '2023-03-01', FALSE, 40);
INSERT INTO companies (name, tax_id, region, headquarters_city) VALUES ('Global Logistics', 'GL-112233', 'West', 'Los Angeles');
INSERT INTO employees (company_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (2, 'Alice', 'Johnson', 'alice.j@globallog.com', '2021-06-10', 70000.00, 'Analyst');
INSERT INTO departments (company_id, manager_id, dept_name, budget, floor_number) VALUES (2, 3, 'Logistics', 300000.00, 1);
INSERT INTO projects (dept_id, project_name, start_date, status, priority_level) VALUES (2, 'Fleet Optimization', '2023-04-01', 'Planned', 1);
INSERT INTO project_members (project_id, employee_id, role_assigned, is_lead) VALUES (2, 3, 'Lead Analyst', TRUE);
INSERT INTO project_tasks (project_id, assigned_to, task_name, due_date, is_completed, estimated_hours) VALUES (2, 3, 'Data Audit', '2023-05-01', FALSE, 20);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE companies ADD COLUMN website_url VARCHAR(255);
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
UPDATE employees SET middle_name = 'Middle' WHERE id = 1;
UPDATE companies SET website_url = 'https://techcorp.com' WHERE id = 1;
UPDATE departments SET description = 'Core engineering team' WHERE id = 1;
UPDATE projects SET budget_estimate = 150000.00 WHERE id = 1;
UPDATE project_tasks SET priority_label = 'High' WHERE id = 1;
INSERT INTO employees (company_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'Robert', 'Brown', 'robert.b@techcorp.com', '2022-02-22', 60000.00, 'Intern');
INSERT INTO project_members (project_id, employee_id, role_assigned, is_lead) VALUES (1, 3, 'Helper', FALSE);
INSERT INTO project_tasks (project_id, assigned_to, task_name, due_date, is_completed, estimated_hours, priority_label) VALUES (1, 3, 'Documentation', '2023-06-01', FALSE, 5, 'Low');
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
UPDATE projects SET internal_code = 'PROJ-A1' WHERE id = 1;
UPDATE projects SET internal_code = 'PROJ-B2' WHERE id = 2;
INSERT INTO companies (name, tax_id, region, headquarters_city) VALUES ('Alpha Health', 'AH-445566', 'East', 'Boston');
INSERT INTO employees (company_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (3, 'Charlie', 'Davis', 'charlie.d@alphahealth.com', '2022-09-09', 110000.00, 'Director');
INSERT INTO departments (company_id, manager_id, dept_name, budget, floor_number) VALUES (3, 4, 'Operations', 750000.00, 5);
INSERT INTO projects (dept_id, project_name, start_date, status, priority_level) VALUES (3, 'Patient Portal', '2023-08-01', 'Active', 3);
INSERT INTO project_members (project_id, employee_id, role_assigned, is_lead) VALUES (3, 4, 'Program Manager', TRUE);
INSERT INTO project_tasks (project_id, assigned_to, task_name, due_date, is_completed, estimated_hours) VALUES (3, 4, 'Requirement gathering', '2023-09-01', TRUE, 30);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
UPDATE departments SET internal_code = 'ENG' WHERE id = 1;
UPDATE departments SET internal_code = 'LOG' WHERE id = 2;
UPDATE departments SET internal_code = 'OPS' WHERE id = 3;
INSERT INTO employees (company_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (3, 'Eve', 'White', 'eve.w@alphahealth.com', '2023-01-10', 80000.00, 'Analyst');
INSERT INTO project_members (project_id, employee_id, role_assigned, is_lead) VALUES (3, 5, 'Researcher', FALSE);
INSERT INTO project_tasks (project_id, assigned_to, task_name, due_date, is_completed, estimated_hours, priority_label) VALUES (3, 5, 'Market Analysis', '2023-10-01', FALSE, 50, 'Medium');
ALTER TABLE companies ADD COLUMN email_contact VARCHAR(255);
ALTER TABLE companies ADD COLUMN phone_number VARCHAR(20);
UPDATE companies SET email_contact = 'info@techcorp.com', phone_number = '555-0101' WHERE id = 1;
UPDATE companies SET email_contact = 'info@globallog.com', phone_number = '555-0202' WHERE id = 2;
UPDATE companies SET email_contact = 'contact@alphahealth.com', phone_number = '555-0303' WHERE id = 3;
INSERT INTO project_tasks (project_id, assigned_to, task_name, due_date, is_completed, estimated_hours, priority_label) VALUES (2, 3, 'Simulation', '2023-11-01', FALSE, 100, 'High');
UPDATE projects SET status = 'Completed' WHERE id = 1;
UPDATE projects SET status = 'Active' WHERE id = 2;
UPDATE projects SET status = 'Paused' WHERE id = 3;
INSERT INTO project_tasks (project_id, assigned_to, task_name, due_date, is_completed, estimated_hours, priority_label) VALUES (3, 4, 'Final Review', '2023-12-01', FALSE, 15, 'Medium');
DELETE FROM project_tasks WHERE id = 1;
UPDATE employees SET salary = salary * 1.05 WHERE company_id = 1;
UPDATE departments SET budget = budget * 1.10 WHERE dept_name = 'Engineering';
INSERT INTO companies (name, tax_id, region, headquarters_city) VALUES ('Beta Solutions', 'BS-778899', 'South', 'Austin');
INSERT INTO employees (company_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (4, 'Frank', 'Miller', 'frank.m@betasol.com', '2023-03-15', 92000.00, 'Architect');
INSERT INTO departments (company_id, manager_id, dept_name, budget, floor_number) VALUES (4, 6, 'Development', 450000.00, 2);
INSERT INTO projects (dept_id, project_name, start_date, status, priority_level) VALUES (4, 'Cloud Migration', '2023-12-01', 'Planned', 2);
INSERT INTO project_members (project_id, employee_id, role_assigned, is_lead) VALUES (4, 6, 'Tech Lead', TRUE);
INSERT INTO project_tasks (project_id, assigned_to, task_name, due_date, is_completed, estimated_hours, priority_label) VALUES (4, 6, 'Design', '2024-01-01', FALSE, 60, 'High');
UPDATE project_tasks SET is_completed = TRUE WHERE project_id = 1 AND is_completed = FALSE;
UPDATE employees SET job_title = 'Senior Developer' WHERE id = 1;
UPDATE companies SET name = 'Tech Corp Inc.' WHERE id = 1;
DELETE FROM project_members WHERE employee_id = 3 AND project_id = 2;
INSERT INTO project_members (project_id, employee_id, role_assigned, is_lead) VALUES (2, 5, 'Assistant Analyst', FALSE);
UPDATE projects SET description = 'Migration of legacy to cloud' WHERE id = 4;
INSERT INTO project_tasks (project_id, assigned_to, task_name, due_date, is_completed, estimated_hours, priority_label) VALUES (4, 6, 'Assessment', '2024-02-01', FALSE, 20, 'Medium');
UPDATE projects SET priority_level = 5 WHERE id = 4;
ALTER TABLE companies ADD COLUMN country VARCHAR(50);
UPDATE companies SET country = 'USA' WHERE id > 0;
INSERT INTO employees (company_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'Grace', 'Hopper', 'grace.h@techcorp.com', '2023-05-01', 120000.00, 'Consultant');
UPDATE departments SET budget = 600000.00 WHERE id = 1;
INSERT INTO project_tasks (project_id, assigned_to, task_name, due_date, is_completed, estimated_hours, priority_label) VALUES (1, 7, 'Code Refactoring', '2024-03-01', FALSE, 80, 'High');
UPDATE employees SET salary = 125000.00 WHERE id = 7;
INSERT INTO project_members (project_id, employee_id, role_assigned, is_lead) VALUES (1, 7, 'Senior Consultant', TRUE)