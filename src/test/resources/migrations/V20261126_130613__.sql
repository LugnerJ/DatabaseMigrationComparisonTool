DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS intern_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_city VARCHAR(100),
    budget_code VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary_level INTEGER,
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    deadline DATE,
    priority_rating INTEGER,
    project_manager_id INTEGER REFERENCES employees(emp_id),
    status_code VARCHAR(20)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    estimated_hours NUMERIC(10, 2),
    assigned_to INTEGER REFERENCES employees(emp_id),
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    start_date DATE,
    end_date DATE
);

CREATE ROLE manager_role;
CREATE ROLE intern_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT ON departments TO intern_user;
GRANT SELECT ON projects TO intern_user;

INSERT INTO departments (dept_id, dept_name, location_city, budget_code) VALUES (1, 'Engineering', 'Berlin', 'BUD-001');
INSERT INTO departments (dept_id, dept_name, location_city, budget_code) VALUES (2, 'Marketing', 'Munich', 'BUD-002');
INSERT INTO departments (dept_id, dept_name, location_city, budget_code) VALUES (3, 'Sales', 'Hamburg', 'BUD-003');
INSERT INTO departments (dept_id, dept_name, location_city, budget_code) VALUES (4, 'Human Resources', 'Frankfurt', 'BUD-004');
INSERT INTO departments (dept_id, dept_name, location_city, budget_code) VALUES (5, 'Support', 'Cologne', 'BUD-005');

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary_level, job_title) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 5, 'Lead Engineer');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary_level, job_title) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 2, '2021-03-22', 4, 'Marketer');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary_level, job_title) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 1, '2022-06-10', 3, 'Dev');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary_level, job_title) VALUES (104, 'David', 'Davis', 'david@company.com', 3, '2019-11-05', 4, 'Accountant');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary_level, job_title) VALUES (105, 'Eve', 'Evans', 'eve@company.com', 5, '2023-01-20', 2, 'Intern');

INSERT INTO projects (project_id, project_name, deadline, priority_rating, project_manager_id, status_code) VALUES (5001, 'Alpha', '2025-12-31', 1, 101, 'ACTIVE');
INSERT INTO projects (project_id, project_name, deadline, priority_rating, project_manager_id, status_code) VALUES (5002, 'Beta', '2025-06-30', 2, 102, 'PENDING');
INSERT INTO projects (project_id, project_name, deadline, priority_rating, project_manager_id, status_code) VALUES (5003, 'Gamma', '2026-01-01', 3, 103, 'ACTIVE');
INSERT INTO projects (project_id, project_name, deadline, priority_rating, project_manager_id, status_code) VALUES (5004, 'Delta', '2025-08-15', 1, 101, 'IN_PROGRESS');
INSERT INTO projects (project_id, project_name, deadline, priority_rating, project_manager_id, status_code) VALUES (5005, 'Epsilon', '2026-05-20', 2, 104, 'PLANNED');

INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, assigned_to, is_completed) VALUES (9001, 5001, 'Setup DB', 10.5, 101, TRUE);
INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, assigned_to, is_completed) VALUES (9002, 5001, 'API Design', 20.0, 103, FALSE);
INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, assigned_to, is_completed) VALUES (9003, 5002, 'Market Research', 40.0, 102, FALSE);
INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, assigned_to, is_completed) VALUES (9004, 5003, 'QA Testing', 15.75, 101, FALSE);
INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, assigned_to, is_completed) VALUES (9005, 5004, 'Client Meeting', 5.0, 104, FALSE);

INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, start_date, end_date) VALUES (7001, 5001, 101, 'Manager', '2024-01-01', '2025-12-31');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, start_date, end_date) VALUES (7002, 5001, 103, 'Developer', '2024-01-01', '2025-12-31');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, start_date, end_date) VALUES (7003, 5002, 102, 'Manager', '2024-02-01', '2025-06-30');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, start_date, end_date) VALUES (7004, 5003, 103, 'Manager', '2024-03-01', '2026-01-01');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, start_date, end_date) VALUES (7005, 5005, 104, 'Manager', '2024-04-01', '2026-05-20');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_total NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_assignments ADD COLUMN assignment_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE projects ADD COLUMN category_id INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN version_number VARCHAR(5);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN resource_group VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN hours_allocated NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN archive_status BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN sector_type VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN approval_date DATE;
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(50);
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN location_site VARCHAR(50);
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN license_key VARCHAR(100);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN feedback_note TEXT;
ALTER TABLE project_assignments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE employees ADD COLUMN vacation_days INTEGER;
ALTER TABLE projects ADD COLUMN roadmap_url TEXT;
ALTER TABLE departments ADD COLUMN contact_extension VARCHAR(5);
ALTER TABLE project_tasks ADD COLUMN verification_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN supervisor_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE employees ADD COLUMN bank_account VARCHAR(30);
ALTER TABLE projects ADD COLUMN last_audit_date DATE;
ALTER TABLE departments ADD COLUMN office_area_sqm NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN recurrence_rule VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN training_required BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(3);
ALTER TABLE projects ADD COLUMN security_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN power_supply_grid VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN target_environment VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN language_spoken VARCHAR(20);
ALTER TABLE projects ADD COLUMN stakeholder_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN cleaning_crew_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN batch_processing BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN travel_allowance NUMERIC(10, 2)