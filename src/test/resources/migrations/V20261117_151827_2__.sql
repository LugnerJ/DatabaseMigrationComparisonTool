DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS db_admin_user;
DROP USER IF EXISTS db_report_user;

CREATE USER db_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER db_report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100)
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    estimated_hours INTEGER
);

CREATE TABLE department_resources (
    resource_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    resource_name VARCHAR(100),
    quantity INTEGER
);

CREATE TABLE employee_performance (
    perf_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    review_date DATE,
    rating INTEGER,
    comments TEXT
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role VARCHAR(50),
    assigned_date DATE
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO db_admin_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO db_report_user;

INSERT INTO departments VALUES (1, 'Engineering', 500000, 'Building A');
INSERT INTO departments VALUES (2, 'Marketing', 200000, 'Building B');
INSERT INTO departments VALUES (3, 'HR', 100000, 'Building C');
INSERT INTO departments VALUES (4, 'Sales', 300000, 'Building D');
INSERT INTO departments VALUES (5, 'Finance', 250000, 'Building E');

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 80000);
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 75000);
INSERT INTO employees VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, '2019-11-05', 65000);
INSERT INTO employees VALUES (104, 'Diana', 'Prince', 'diana@company.com', 3, '2022-06-10', 70000);
INSERT INTO employees VALUES (105, 'Evan', 'Wright', 'evan@company.com', 4, '2023-02-14', 60000);

INSERT INTO projects VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 'Active');
INSERT INTO projects VALUES (2, 'Brand Refresh', '2023-04-01', '2023-09-01', 'Active');
INSERT INTO projects VALUES (3, 'Internal Audit', '2023-07-01', '2023-08-01', 'Completed');

INSERT INTO project_tasks VALUES (1, 1, 'Server Setup', 1, 40);
INSERT INTO project_tasks VALUES (2, 1, 'Data Backup', 2, 20);
INSERT INTO project_tasks VALUES (3, 2, 'Logo Design', 1, 60);
INSERT INTO project_tasks VALUES (4, 3, 'Expense Review', 3, 30);
INSERT INTO project_tasks VALUES (5, 2, 'Ad Campaign', 2, 50);

INSERT INTO employee_performance VALUES (1, 101, '2023-01-01', 5, 'Excellent performance');
INSERT INTO employee_performance VALUES (2, 102, '2023-01-01', 4, 'Good performance');
INSERT INTO employee_performance VALUES (3, 103, '2023-01-01', 3, 'Meets expectations');
INSERT INTO employee_performance VALUES (4, 104, '2023-01-01', 5, 'Outstanding');
INSERT INTO employee_performance VALUES (5, 105, '2023-01-01', 4, 'Very good');

INSERT INTO project_assignments VALUES (1, 101, 1, 'Lead Architect', '2023-01-01');
INSERT INTO project_assignments VALUES (2, 102, 1, 'Developer', '2023-01-02');
INSERT INTO project_assignments VALUES (3, 103, 2, 'Designer', '2023-04-01');
INSERT INTO project_assignments VALUES (4, 104, 3, 'Auditor', '2023-07-01');
INSERT INTO project_assignments VALUES (5, 105, 2, 'Marketer', '2023-04-05');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE employee_performance ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE department_resources ADD COLUMN acquisition_date DATE;
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE projects ADD COLUMN budget_total INTEGER;
ALTER TABLE project_tasks ADD COLUMN status_code INTEGER;
ALTER TABLE employee_performance ADD COLUMN follow_up_date DATE;
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE employee_performance ADD COLUMN peer_feedback TEXT;
ALTER TABLE project_assignments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN category_id INTEGER;
ALTER TABLE employee_performance ADD COLUMN self_assessment TEXT;
ALTER TABLE project_assignments ADD COLUMN project_lead_id INTEGER;
ALTER TABLE departments ADD COLUMN external_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN milestone_name VARCHAR(100);
ALTER TABLE employee_performance ADD COLUMN bonus_amount INTEGER;
ALTER TABLE project_assignments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_satellite BOOLEAN;
ALTER TABLE employees ADD COLUMN social_security_num VARCHAR(20);
ALTER TABLE projects ADD COLUMN estimated_cost INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN;
ALTER TABLE employee_performance ADD COLUMN hr_approval BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN project_phase VARCHAR(20);
ALTER TABLE departments ADD COLUMN capacity_max INTEGER;
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN assigned_group_id INTEGER;
ALTER TABLE employee_performance ADD COLUMN next_review_due DATE;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN region_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependencies_text TEXT;
ALTER TABLE employee_performance ADD COLUMN rating_history TEXT;
ALTER TABLE project_assignments ADD COLUMN billing_rate NUMERIC(10,2)