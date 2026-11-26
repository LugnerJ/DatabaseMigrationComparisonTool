DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS auditor_role;
DROP ROLE IF EXISTS hr_manager;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10),
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    performance_rating SMALLINT,
    manager_id INTEGER
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level SMALLINT,
    project_status VARCHAR(20),
    owner_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    estimated_hours INTEGER,
    deadline TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    assigned_user_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(50),
    allocation_percentage SMALLINT
);

CREATE ROLE manager_role;
CREATE ROLE auditor_role;
CREATE ROLE hr_manager WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO auditor_role;
GRANT SELECT, INSERT, UPDATE ON departments, employees, projects TO manager_role;
GRANT ALL PRIVILEGES ON TABLE employees TO hr_manager;

INSERT INTO departments (dept_id, dept_name, location_code, budget_limit) VALUES (1, 'Engineering', 'US-NY', 5000000.00);
INSERT INTO departments (dept_id, dept_name, location_code, budget_limit) VALUES (2, 'Human Resources', 'US-CA', 1000000.00);
INSERT INTO departments (dept_id, dept_name, location_code, budget_limit) VALUES (3, 'Finance', 'UK-LON', 2500000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, hire_date, performance_rating) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, 95000, '2020-01-15', 5);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, hire_date, performance_rating) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 2, 80000, '2019-05-20', 4);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, hire_date, performance_rating) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 1, 105000, '2021-03-10', 5);

INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, project_status, owner_id) VALUES (501, 'Migration Alpha', '2023-01-01', '2023-12-31', 1, 'IN_PROGRESS', 101);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, project_status, owner_id) VALUES (502, 'System Optimization', '2023-06-01', '2024-06-01', 2, 'PLANNED', 103);

INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, deadline, assigned_user_id) VALUES (1001, 501, 'Design Schema', 40, '2023-02-01 17:00:00+00', 101);
INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, deadline, assigned_user_id) VALUES (1002, 501, 'Implement API', 80, '2023-03-01 17:00:00+00', 103);

INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name, allocation_percentage) VALUES (1, 501, 101, 'Lead', 100);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name, allocation_percentage) VALUES (2, 501, 103, 'Developer', 50);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN start_date DATE;

UPDATE employees SET middle_name = 'Ann' WHERE emp_id = 101;
UPDATE projects SET internal_code = 'PROJ-ALPHA-01' WHERE project_id = 501;
UPDATE departments SET contact_email = 'dept.eng@company.com' WHERE dept_id = 1;
UPDATE project_tasks SET priority_label = 'HIGH' WHERE task_id = 1001;
UPDATE project_assignments SET start_date = '2023-01-01' WHERE assignment_id = 1;

ALTER TABLE employees ADD COLUMN department_head_id INTEGER;
ALTER TABLE projects ADD COLUMN last_updated_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN difficulty_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;

INSERT INTO departments (dept_id, dept_name, location_code, budget_limit, contact_email) VALUES (4, 'Sales', 'US-TX', 3000000.00, 'sales@company.com');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, hire_date, performance_rating, middle_name) VALUES (104, 'Diana', 'Prince', 'diana@company.com', 4, 90000, '2022-02-20', 4, 'Marie');
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, project_status, owner_id, internal_code) VALUES (503, 'Quarterly Review', '2023-09-01', '2023-09-30', 3, 'PLANNED', 104, 'Q-REVIEW-2023');
INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, deadline, assigned_user_id, priority_label, difficulty_score) VALUES (1003, 503, 'Data Cleanup', 20, '2023-09-15 17:00:00+00', 104, 'MEDIUM', 3);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name, allocation_percentage, start_date, notes) VALUES (3, 503, 104, 'Coordinator', 100, '2023-09-01', 'Primary stakeholder');

ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 3;
ALTER TABLE project_tasks ALTER COLUMN difficulty_score SET DEFAULT 1;
ALTER TABLE project_assignments ALTER COLUMN allocation_percentage SET DEFAULT 0;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, hire_date, performance_rating, middle_name) VALUES (105, 'Edward', 'Norton', 'ed@company.com', 3, 110000, '2018-11-01', 5, 'James');
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, project_status, owner_id, internal_code) VALUES (504, 'Audit 2023', '2023-10-01', '2023-10-31', 1, 'PLANNED', 105, 'AUDIT-2023');
INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, deadline, assigned_user_id, priority_label, difficulty_score) VALUES (1004, 504, 'Financial Review', 100, '2023-10-20 17:00:00+00', 105, 'CRITICAL', 5);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name, allocation_percentage, start_date, notes) VALUES (4, 504, 105, 'Lead Auditor', 100, '2023-10-01', 'Strict compliance check');

ALTER TABLE employees ADD COLUMN office_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN business_unit VARCHAR(50);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;

UPDATE employees SET office_number = 'A-101' WHERE emp_id = 101;
UPDATE projects SET business_unit = 'IT' WHERE project_id = 501;
UPDATE departments SET region = 'North America' WHERE dept_id = 1;
UPDATE project_tasks SET parent_task_id = 1001 WHERE task_id = 1002;
UPDATE project_assignments SET end_date = '2023-12-31' WHERE assignment_id = 1;

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, hire_date, performance_rating, middle_name, office_number) VALUES (106, 'Fiona', 'Gallagher', 'fiona@company.com', 4, 75000, '2023-01-10', 3, 'Rose', 'B-202');
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, project_status, owner_id, internal_code, business_unit) VALUES (505, 'Market Expansion', '2024-01-01', '2024-12-31', 2, 'PLANNED', 106, 'MARKET-24', 'Sales');
INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, deadline, assigned_user_id, priority_label, difficulty_score, parent_task_id) VALUES (1005, 505, 'Market Research', 60, '2024-02-01 17:00:00+00', 106, 'MEDIUM', 4, NULL);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name, allocation_percentage, start_date, notes, end_date) VALUES (5, 505, 106, 'Analyst', 100, '2024-01-01', 'Expansive research', '2024-12-31');

ALTER TABLE employees RENAME COLUMN middle_name TO legal_middle_name;
ALTER TABLE projects RENAME COLUMN priority_level TO importance_index;
ALTER TABLE departments RENAME COLUMN location_code TO building_code;
ALTER TABLE project_tasks RENAME COLUMN task_description TO summary;
ALTER TABLE project_assignments RENAME COLUMN role_name TO job_title;

ALTER TABLE employees ADD COLUMN remote_work BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN sponsor_id INTEGER;
ALTER TABLE departments ADD COLUMN min_headcount INTEGER;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);

GRANT USAGE ON SCHEMA public TO manager_role;
GRANT SELECT, UPDATE ON ALL TABLES IN SCHEMA public TO hr_manager;
REVOKE ALL ON TABLE project_tasks FROM auditor_role;
GRANT SELECT(project_id, project_name, internal_code) ON TABLE projects TO auditor_role;
GRANT EXECUTE ON ALL FUNCTIONS IN SCHEMA public TO manager_role;

ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN kpi_goal VARCHAR(255);
ALTER TABLE departments ADD COLUMN fiscal_year_end VARCHAR(5);
ALTER TABLE project_tasks ADD COLUMN tech_stack TEXT;
ALTER TABLE project_assignments ADD COLUMN timesheet_required BOOLEAN DEFAULT TRUE;

INSERT INTO departments (dept_id, dept_name, building_code, budget_limit, contact_email, region, min_headcount, fiscal_year_end) VALUES (5, 'Research', 'US-WA', 4000000.00, 'research@company.com', 'North America', 10, '12-31');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, hire_date, performance_rating, legal_middle_name, office_number, remote_work, emergency_contact) VALUES (107, 'George', 'Lucas', 'george@company.com', 5, 120000, '2023-05-01', 5, 'Arthur', 'C-303', FALSE, 'Mary Lucas');
INSERT INTO projects (project_id, project_name, start_date, end_date, importance_index, project_status, owner_id, internal_code, business_unit, sponsor_id, kpi_goal) VALUES (506, 'NextGen Tech', '2024-06-01', '2025-06-01', 1, 'PLANNED', 107, 'NEXT-GEN', 'R&D', 103, 'Reduce latency by 50%');
INSERT INTO project_tasks (task_id, project_id, summary, estimated_hours, deadline, assigned_user_id, priority_label, difficulty_score, parent_task_id, completion_percentage, tech_stack) VALUES (1006, 506, 'Prototypes', 200, '2024-12-01 17:00:00+00', 107, 'CRITICAL', 5, NULL, 0, 'Rust, Kubernetes');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, job_title, allocation_percentage, start_date, notes, end_date, hourly_rate, timesheet_required) VALUES (6, 506, 107, 'Architect', 100, '2024-06-01', 'Core Lead', '2025-06-01', 75.00, TRUE)