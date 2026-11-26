DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS analyst_user;
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    job_title VARCHAR(100)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    status VARCHAR(50)
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    deadline DATE
);
CREATE TABLE employee_performance (
    performance_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    review_date DATE,
    rating INTEGER,
    comments TEXT
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    assigned_date DATE,
    role VARCHAR(100)
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON employee_performance TO analyst_user;
INSERT INTO departments (department_id, department_name, office_location, budget) VALUES (1, 'Engineering', 'Building A', 500000);
INSERT INTO departments (department_id, department_name, office_location, budget) VALUES (2, 'Human Resources', 'Building B', 100000);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES (101, 'Alice', 'Smith', 'alice.smith@company.com', '2020-01-15', 85000, 1, 'Senior Engineer');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES (102, 'Bob', 'Jones', 'bob.jones@company.com', '2021-03-22', 70000, 1, 'Junior Developer');
INSERT INTO projects (project_id, project_name, start_date, end_date, department_id, status) VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 'In Progress');
INSERT INTO project_tasks (task_id, project_id, task_description, priority, deadline) VALUES (500, 1, 'Setup VPC', 1, '2023-02-15');
INSERT INTO project_tasks (task_id, project_id, task_description, priority, deadline) VALUES (501, 1, 'Data Backup', 2, '2023-03-01');
INSERT INTO employee_performance (performance_id, employee_id, review_date, rating, comments) VALUES (1001, 101, '2023-01-10', 5, 'Excellent performance.');
INSERT INTO project_assignments (assignment_id, employee_id, project_id, assigned_date, role) VALUES (5001, 101, 1, '2023-01-02', 'Lead');
INSERT INTO project_assignments (assignment_id, employee_id, project_id, assigned_date, role) VALUES (5002, 102, 1, '2023-01-02', 'Developer');
INSERT INTO departments (department_id, department_name, office_location, budget) VALUES (3, 'Finance', 'Building C', 300000);
INSERT INTO departments (department_id, department_name, office_location, budget) VALUES (4, 'Marketing', 'Building A', 200000);
INSERT INTO departments (department_id, department_name, office_location, budget) VALUES (5, 'Sales', 'Building B', 250000);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES (103, 'Charlie', 'Brown', 'charlie.b@company.com', '2019-05-10', 95000, 3, 'Analyst');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES (104, 'Diana', 'Prince', 'diana.p@company.com', '2022-02-20', 60000, 4, 'Coordinator');
INSERT INTO projects (project_id, project_name, start_date, end_date, department_id, status) VALUES (2, 'Q1 Audit', '2023-01-01', '2023-04-01', 3, 'Completed');
INSERT INTO projects (project_id, project_name, start_date, end_date, department_id, status) VALUES (3, 'Market Expansion', '2023-06-01', '2024-06-01', 4, 'Planned');
INSERT INTO employee_performance (performance_id, employee_id, review_date, rating, comments) VALUES (1002, 103, '2023-05-01', 4, 'Very detailed report.');
INSERT INTO employee_performance (performance_id, employee_id, review_date, rating, comments) VALUES (1003, 104, '2023-06-01', 3, 'Steady improvement.');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employee_performance ADD COLUMN feedback_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Not Started';
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE employees ALTER COLUMN hire_date SET DEFAULT CURRENT_DATE;
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE project_assignments ALTER COLUMN assigned_date SET DEFAULT CURRENT_DATE;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE employee_performance ADD COLUMN weight INTEGER;
ALTER TABLE project_assignments ADD COLUMN active_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN risk_factor INTEGER;
ALTER TABLE project_tasks ADD COLUMN creation_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employee_performance ADD COLUMN reviewer_employee_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN note TEXT;
ALTER TABLE departments ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN remote_worker BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN security_level INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN milestone_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_performance ADD COLUMN development_plan TEXT;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE employee_performance ADD COLUMN growth_index NUMERIC(5, 2);
ALTER TABLE project_assignments ADD COLUMN full_time_equivalent NUMERIC(3, 2);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE employees ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE projects ADD COLUMN owner_group VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE employee_performance ADD COLUMN manager_feedback_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN billable_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(255);
ALTER TABLE projects ADD COLUMN public_description TEXT;
ALTER TABLE project_tasks ADD COLUMN status_code VARCHAR(20);
ALTER TABLE employee_performance ADD COLUMN peer_review_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN bonus_percentage NUMERIC(5, 2);
ALTER TABLE departments ADD COLUMN mailing_address TEXT;
ALTER TABLE employees ADD COLUMN health_insurance_plan VARCHAR(100);
ALTER TABLE projects ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN sequence_number INTEGER;
ALTER TABLE employee_performance ADD COLUMN promotion_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN project_role_id INTEGER;
ALTER TABLE departments ADD COLUMN country VARCHAR(100);
ALTER TABLE employees ADD COLUMN spouse_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE employee_performance ADD COLUMN self_assessment_text TEXT;
ALTER TABLE project_assignments ADD COLUMN hourly_burden_rate NUMERIC(10, 2)