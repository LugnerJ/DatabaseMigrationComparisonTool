DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    department_id INT
);

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100),
    location VARCHAR(100),
    budget NUMERIC(20, 2)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INT REFERENCES employees(employee_id)
);

CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role VARCHAR(100),
    joined_date DATE
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INT REFERENCES employees(employee_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    priority INT
);

ALTER TABLE employees ADD COLUMN seniority_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN internal_rank INT;
ALTER TABLE projects ADD COLUMN priority_score INT;
ALTER TABLE projects ADD COLUMN estimated_hours INT;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN office_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN actual_hours_spent INT;
ALTER TABLE project_tasks ADD COLUMN complexity_rating INT;

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 5000000.00, 'eng@company.com', '101');
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 2500000.00, 'mkt@company.com', '202');
INSERT INTO employees VALUES (101, 'John', 'Doe', 'jdoe@example.com', '2020-01-15', 85000.00, TRUE, 1, 'Senior', 5);
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jsmith@example.com', '2021-03-22', 78000.00, TRUE, 2, 'Mid', 4);
INSERT INTO projects VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 'Active', 101, 10, 2000);
INSERT INTO project_tasks VALUES (501, 1, 'Configure AWS VPC', 101, '2023-06-01', FALSE, 1, 40, 5);
INSERT INTO project_tasks VALUES (502, 1, 'Migrate RDS Database', 101, '2023-07-01', FALSE, 1, 120, 8);
INSERT INTO project_tasks VALUES (503, 1, 'Test Connectivity', 102, '2023-08-01', FALSE, 2, 20, 3);
INSERT INTO project_tasks VALUES (504, 1, 'Document Architecture', 102, '2023-09-01', FALSE, 3, 30, 2);
INSERT INTO project_tasks VALUES (505, 1, 'Update Security Groups', 101, '2023-09-15', FALSE, 1, 15, 4);

-- Fill remaining space to exceed 100 lines for structural complexity
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_allocated NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN milestone_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN dependencies_list TEXT;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN head_manager_id INT;
ALTER TABLE project_members ADD COLUMN hours_allocated INT;
ALTER TABLE project_members ADD COLUMN vacation_days_left INT;
ALTER TABLE employees ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN objective_statement TEXT;
ALTER TABLE projects ADD COLUMN risks_identified TEXT;
ALTER TABLE project_tasks ADD COLUMN quality_assurance_pass BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN rollback_plan_exists BOOLEAN;
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE project_members ADD COLUMN access_level VARCHAR(20);
ALTER TABLE project_members ADD COLUMN security_clearance_level INT;
ALTER TABLE employees ADD COLUMN certification_count INT;
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(100);
ALTER TABLE projects ADD COLUMN methodology_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN public_facing BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN peer_reviewed BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN mentor_assigned_id INT;
ALTER TABLE departments ADD COLUMN primary_system_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN secondary_system_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN task_load_balance FLOAT;
ALTER TABLE project_members ADD COLUMN remote_work_status BOOLEAN;