DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    established_date DATE,
    department_code CHAR(10)
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100),
    years_of_experience INTEGER,
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id),
    budget_allocated INTEGER,
    priority_level INTEGER,
    status VARCHAR(50),
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_confidential BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_assigned VARCHAR(100),
    joined_date DATE,
    hours_allocated INTEGER,
    performance_score FLOAT,
    is_lead BOOLEAN DEFAULT FALSE,
    comments TEXT
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_level INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    phase_name VARCHAR(100),
    review_date DATE,
    notes TEXT
);

CREATE ROLE manager_role;
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN last_modified_by VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);

INSERT INTO departments VALUES (1, 'Engineering', 500000.00, 'Building A', '2020-01-01', 'ENG', 'INT-01');
INSERT INTO departments VALUES (2, 'HR', 100000.00, 'Building B', '2021-02-01', 'HR', 'INT-02');
INSERT INTO departments VALUES (3, 'Sales', 250000.00, 'Building C', '2019-05-10', 'SAL', 'INT-03');
INSERT INTO employees VALUES (101, 'John', 'Doe', 'j.doe@company.com', '2020-02-01', 80000, 1, TRUE, 'Lead Engineer', 5, '555-0101', 'A');
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'j.smith@company.com', '2021-03-15', 75000, 1, TRUE, 'DevOps', 4, '555-0102', 'B');
INSERT INTO employees VALUES (103, 'Bob', 'Brown', 'b.brown@company.com', '2022-01-10', 60000, 2, TRUE, 'Recruiter', 3, '555-0103', 'C');
INSERT INTO projects VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 101, 100000, 1, 'In Progress', 'Migrate to AWS', CURRENT_TIMESTAMP, FALSE, 'Admin');
INSERT INTO projects VALUES (2, 'Onboarding Portal', '2023-02-01', '2023-06-30', 103, 50000, 2, 'Planned', 'Build new portal', CURRENT_TIMESTAMP, FALSE, 'Admin');
INSERT INTO project_tasks VALUES (1001, 1, 'Analyze Infrastructure', 101, '2023-02-01', FALSE, 5, 40, 0, 'Planning', '2023-02-05', 'N/A', 'High');
INSERT INTO project_tasks VALUES (1002, 1, 'Setup CI/CD', 102, '2023-03-01', FALSE, 4, 80, 0, 'Execution', '2023-03-05', 'N/A', 'Critical');
INSERT INTO project_tasks VALUES (1003, 2, 'UI Mockups', 103, '2023-03-15', FALSE, 3, 20, 0, 'Design', '2023-03-20', 'N/A', 'Medium');
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_floor INTEGER;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE project_members ADD COLUMN feedback_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(3);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN is_recurring BOOLEAN;
ALTER TABLE project_members ADD COLUMN contract_type VARCHAR(20)