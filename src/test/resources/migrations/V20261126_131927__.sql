DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS report_generator;
DROP USER IF EXISTS data_analyst;

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100),
    manager_id INT
);

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100),
    location VARCHAR(100),
    budget NUMERIC(15, 2)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    priority INT,
    department_id INT REFERENCES departments(department_id)
);

CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(255),
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT
);

CREATE USER report_generator WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON employees TO report_generator;
GRANT SELECT ON departments TO report_generator;
GRANT SELECT ON projects TO report_generator;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments VALUES (2, 'Sales', 'Building B', 200000.00);
INSERT INTO departments VALUES (3, 'HR', 'Building C', 100000.00);

INSERT INTO employees VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-10', 85000.00, TRUE, 'Senior Engineer', NULL);
INSERT INTO employees VALUES (2, 'Bob', 'Jones', 'bob@company.com', '2021-05-15', 70000.00, TRUE, 'Developer', 1);
INSERT INTO employees VALUES (3, 'Charlie', 'Brown', 'charlie@company.com', '2022-03-01', 65000.00, TRUE, 'Developer', 1);

INSERT INTO projects VALUES (101, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 1);
INSERT INTO projects VALUES (102, 'Sales CRM', '2023-06-01', '2024-06-01', 2, 2);

INSERT INTO project_members VALUES (1, 101, 1, 'Lead', '2023-01-01 09:00:00');
INSERT INTO project_members VALUES (2, 101, 2, 'Developer', '2023-01-02 10:00:00');
INSERT INTO project_members VALUES (3, 102, 3, 'Developer', '2023-06-05 11:00:00');

INSERT INTO project_tasks VALUES (1001, 101, 'Setup AWS', '2023-02-01', TRUE, 40);
INSERT INTO project_tasks VALUES (1002, 101, 'Migrate DB', '2023-03-01', FALSE, 80);
INSERT INTO project_tasks VALUES (1003, 102, 'Setup Frontend', '2023-07-01', FALSE, 120);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room_number VARCHAR(10);
ALTER TABLE departments ADD COLUMN phone_extension VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE project_tasks ADD COLUMN priority_level INT;
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INT;
ALTER TABLE project_tasks ADD COLUMN assigned_to INT REFERENCES employees(employee_id);
ALTER TABLE project_members ADD COLUMN hours_allocated INT;
ALTER TABLE project_members ADD COLUMN overtime_eligible BOOLEAN;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN github_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_manager_id INT REFERENCES employees(employee_id);
ALTER TABLE project_tasks ADD COLUMN dependencies VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE project_tasks ADD COLUMN comments TEXT;
ALTER TABLE project_members ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE project_members ADD COLUMN local_time_zone VARCHAR(50);
ALTER TABLE employees ADD COLUMN skills TEXT;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE departments ADD COLUMN business_unit VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN compliance_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN audit_trail_id INT;
ALTER TABLE project_members ADD COLUMN access_level_code INT;
ALTER TABLE project_members ADD COLUMN security_clearance_level INT;
ALTER TABLE employees ADD COLUMN internal_rank INT;
ALTER TABLE employees ADD COLUMN performance_rating FLOAT;
ALTER TABLE departments ADD COLUMN internal_audit_required BOOLEAN;
ALTER TABLE projects ADD COLUMN financial_account_id INT;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN sprint_id INT;
ALTER TABLE project_tasks ADD COLUMN block_reason TEXT;
ALTER TABLE project_members ADD COLUMN equipment_issued TEXT;
ALTER TABLE project_members ADD COLUMN contract_type VARCHAR(50)