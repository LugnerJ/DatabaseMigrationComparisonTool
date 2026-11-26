DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS hr_analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100),
    manager_id INTEGER REFERENCES employees(emp_id),
    bio TEXT
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    total_estimated_hours INTEGER
);

CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(200),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_notes TEXT
);

CREATE TABLE employee_tasks (
    task_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_date DATE,
    deadline DATE,
    hours_logged INTEGER,
    task_complexity VARCHAR(20)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    assignment_role VARCHAR(100),
    allocation_percentage INTEGER,
    start_date DATE,
    end_date DATE
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER hr_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO hr_analyst_user;
GRANT SELECT, INSERT, UPDATE ON employees TO hr_analyst_user;
GRANT SELECT ON projects TO hr_analyst_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_milestones TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'HR', 'Building B', 100000.00, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (3, 'Marketing', 'Building C', 250000.00, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO employees VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-01', 95000.00, 1, TRUE, 'Lead Engineer', NULL, 'Highly skilled developer');
INSERT INTO employees VALUES (2, 'Bob', 'Jones', 'bob@company.com', '2021-05-15', 85000.00, 1, TRUE, 'Senior Developer', 1, 'Java expert');
INSERT INTO employees VALUES (3, 'Charlie', 'Davis', 'charlie@company.com', '2022-03-10', 60000.00, 2, TRUE, 'HR Assistant', NULL, 'Talented recruiter');

INSERT INTO projects VALUES (101, 'Cloud Migration', '2023-01-01', '2023-12-31', 'In Progress', 1, 1, 1000);
INSERT INTO projects VALUES (102, 'Brand Overhaul', '2023-06-01', '2024-06-01', 'Planned', 2, 3, 500);

INSERT INTO project_milestones VALUES (1, 101, 'Architectural Design', '2023-03-01', TRUE, 'Approved by CTO');
INSERT INTO project_milestones VALUES (2, 101, 'Beta Deployment', '2023-08-01', FALSE, 'Pending review');

INSERT INTO employee_tasks VALUES (1, 2, 101, 'Setup CI/CD', '2023-02-01', '2023-02-28', 40, 'High');
INSERT INTO employee_tasks VALUES (2, 2, 101, 'Write Terraform scripts', '2023-03-01', '2023-04-01', 120, 'Medium');

INSERT INTO project_assignments VALUES (1, 101, 1, 'Technical Lead', 100, '2023-01-01', NULL);
INSERT INTO project_assignments VALUES (2, 101, 2, 'Developer', 80, '2023-01-01', NULL);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_total NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE employee_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN milestone_weight INTEGER;
ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_floor INTEGER;
ALTER TABLE departments ADD COLUMN internal_mail_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE employee_tasks ADD COLUMN review_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN work_from_home BOOLEAN;
ALTER TABLE projects ADD COLUMN technical_debt_index INTEGER;
ALTER TABLE departments ADD COLUMN requires_clearance BOOLEAN;
ALTER TABLE employees ADD COLUMN passport_number_hash VARCHAR(64);
ALTER TABLE project_milestones ADD COLUMN budget_impact NUMERIC(12, 2);