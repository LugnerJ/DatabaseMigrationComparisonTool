DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS observer_user;

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary_level INT
);

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100),
    location_code VARCHAR(10),
    manager_id INT REFERENCES employees(employee_id)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    budget DECIMAL(15, 2),
    dept_id INT REFERENCES departments(dept_id)
);

CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role_description TEXT
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_description TEXT,
    priority INT,
    due_date DATE
);

CREATE TABLE task_comments (
    comment_id INT PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    comment_text TEXT,
    author_id INT REFERENCES employees(employee_id),
    created_at TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    employee_id INT REFERENCES employees(employee_id),
    hours_allocated DECIMAL(5, 2)
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER observer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON employees TO observer_user;
GRANT SELECT ON projects TO observer_user;
GRANT SELECT ON project_tasks TO observer_user;

GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_role;

GRANT SELECT, INSERT ON project_tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN status_flag VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours DECIMAL(10, 2);
ALTER TABLE project_tasks ADD COLUMN actual_hours DECIMAL(10, 2);
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN start_date DATE;

INSERT INTO employees VALUES (1, 'John', 'Doe', 'john.doe@corp.com', '2020-01-01', TRUE, 5, 'Q', '555-0101', 'Jane Doe');
INSERT INTO employees VALUES (2, 'Alice', 'Smith', 'alice.smith@corp.com', '2021-02-15', TRUE, 4, 'M', '555-0102', 'Bob Smith');
INSERT INTO departments VALUES (101, 'Engineering', 'US-NY', 1, 'ENG-01');
INSERT INTO projects VALUES (1001, 'Cloud Migration', '2023-01-01', '2024-01-01', 500000.00, 101, 'ACTIVE', 1);
INSERT INTO project_tasks VALUES (5001, 1001, 'Database Schema Design', 1, '2023-03-01', 40.00, 35.50);
INSERT INTO task_comments VALUES (9001, 5001, 'Initial design complete', 1, '2023-02-01', 'PUBLIC');
INSERT INTO project_assignments VALUES (7001, 5001, 2, 40.00, '2023-02-01');

INSERT INTO employees VALUES (3, 'Charlie', 'Brown', 'c.brown@corp.com', '2022-05-10', TRUE, 3, 'X', '555-0103', 'Lucy V');
INSERT INTO employees VALUES (4, 'David', 'Miller', 'd.miller@corp.com', '2022-06-20', TRUE, 3, 'Y', '555-0104', 'Sarah M');
INSERT INTO departments VALUES (102, 'Marketing', 'US-CA', 2, 'MKT-01');
INSERT INTO projects VALUES (1002, 'Social Media Campaign', '2023-06-01', '2023-12-31', 150000.00, 102, 'PLANNED', 2);
INSERT INTO project_tasks VALUES (5002, 1002, 'Draft creative copy', 2, '2023-07-01', 20.00, 0.00);
INSERT INTO task_comments VALUES (9002, 5002, 'Waiting for assets', 2, '2023-06-15', 'INTERNAL');
INSERT INTO project_assignments VALUES (7002, 5002, 3, 20.00, '2023-06-05');

INSERT INTO employees VALUES (5, 'Eve', 'Davis', 'eve.davis@corp.com', '2023-01-10', TRUE, 2, 'Z', '555-0105', 'Frank D');
INSERT INTO employees VALUES (6, 'Frank', 'Wilson', 'f.wilson@corp.com', '2023-02-20', TRUE, 2, 'A', '555-0106', 'Grace W');
INSERT INTO departments VALUES (103, 'HR', 'UK-LN', 1, 'HR-01');
INSERT INTO projects VALUES (1003, 'Internal Training', '2023-09-01', '2024-03-01', 50000.00, 103, 'PLANNED', 3);
INSERT INTO project_tasks VALUES (5003, 1003, 'Update policies', 3, '2023-10-01', 10.00, 0.00);
INSERT INTO task_comments VALUES (9003, 5003, 'Requires legal review', 1, '2023-09-05', 'PUBLIC');
INSERT INTO project_assignments VALUES (7003, 5003, 5, 10.00, '2023-09-02');

INSERT INTO employees VALUES (7, 'Grace', 'Lee', 'g.lee@corp.com', '2023-03-05', TRUE, 1, 'B', '555-0107', 'Hank L');
INSERT INTO employees VALUES (8, 'Hank', 'Jones', 'h.jones@corp.com', '2023-04-10', TRUE, 1, 'C', '555-0108', 'Ivy J');
INSERT INTO departments VALUES (104, 'Sales', 'US-TX', 2, 'SLS-01');
INSERT INTO projects VALUES (1004, 'Regional Expansion', '2023-11-01', '2024-11-01', 250000.00, 104, 'PLANNED', 1);
INSERT INTO project_tasks VALUES (5004, 1004, 'Market research', 1, '2023-12-01', 50.00, 0.00);
INSERT INTO task_comments VALUES (9004, 5004, 'Need to contact regional leads', 2, '2023-11-05', 'INTERNAL');
INSERT INTO project_assignments VALUES (7004, 5004, 7, 50.00, '2023-11-02');

INSERT INTO employees VALUES (9, 'Ivy', 'Garcia', 'i.garcia@corp.com', '2023-05-01', TRUE, 3, 'D', '555-0109', 'Jack G');
INSERT INTO employees VALUES (10, 'Jack', 'Martinez', 'j.martinez@corp.com', '2023-06-01', TRUE, 3, 'E', '555-0110', 'Kelly M');
INSERT INTO departments VALUES (105, 'Finance', 'US-IL', 1, 'FIN-01');
INSERT INTO projects VALUES (1005, 'Audit Prep', '2023-12-01', '2024-02-01', 75000.00, 105, 'ACTIVE', 2);
INSERT INTO project_tasks VALUES (5005, 1005, 'Collect bank statements', 2, '2023-12-15', 30.00, 10.00);
INSERT INTO task_comments VALUES (9005, 5005, 'First batch done', 1, '2023-12-05', 'PRIVATE');
INSERT INTO project_assignments VALUES (7005, 5005, 9, 30.00, '2023-12-02');

ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN department_access_level INT;
ALTER TABLE departments ADD COLUMN budget_limit DECIMAL(15, 2);
ALTER TABLE projects ADD COLUMN owner_id INT REFERENCES employees(employee_id);
ALTER TABLE project_tasks ADD COLUMN subtask_count INT;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN completion_percentage INT;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);

UPDATE employees SET department_access_level = 1 WHERE salary_level > 3;
UPDATE employees SET department_access_level = 2 WHERE salary_level <= 3;
UPDATE departments SET budget_limit = 1000000.00;
UPDATE projects SET owner_id = 1;
UPDATE project_tasks SET subtask_count = 0;
UPDATE project_assignments SET status = 'IN-PROGRESS', completion_percentage = 0;

ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN bio TEXT;
ALTER TABLE departments ADD COLUMN hr_contact_id INT REFERENCES employees(employee_id);
ALTER TABLE projects ADD COLUMN tags VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN complexity_score INT;
ALTER TABLE task_comments ADD COLUMN reaction_count INT;
ALTER TABLE project_assignments ADD COLUMN hourly_rate DECIMAL(10, 2);
ALTER TABLE project_assignments ADD COLUMN currency VARCHAR(3);
ALTER TABLE employees ADD COLUMN timezone VARCHAR(50);
ALTER TABLE employees ADD COLUMN language_preference VARCHAR(10);

UPDATE employees SET timezone = 'UTC', language_preference = 'en-US';
UPDATE projects SET tags = 'Corporate';
UPDATE project_tasks SET complexity_score = 5;
UPDATE task_comments SET reaction_count = 0;
UPDATE project_assignments SET hourly_rate = 50.00, currency = 'USD';

ALTER TABLE employees ADD COLUMN office_room_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN workstation_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN operational_cost DECIMAL(15, 2);
ALTER TABLE projects ADD COLUMN risk_level INT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE project_assignments ADD COLUMN internal_note TEXT;
ALTER TABLE employees ADD COLUMN security_clearance_level INT;
ALTER TABLE employees ADD COLUMN payroll_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN parent_dept_id INT;

UPDATE employees SET security_clearance_level = 1;
UPDATE projects SET risk_level = 1;
UPDATE departments SET operational_cost = 50000.00;

ALTER TABLE employees ADD COLUMN vacation_days_balance INT;
ALTER TABLE employees ADD COLUMN sick_days_balance INT;
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN sponsor_id INT REFERENCES employees(employee_id);
ALTER TABLE project_tasks ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN sentiment_score DECIMAL(3, 2);
ALTER TABLE project_assignments ADD COLUMN overtime_hours DECIMAL(5, 2);
ALTER TABLE employees ADD COLUMN access_key VARCHAR(100);
ALTER TABLE employees ADD COLUMN device_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_number INT;

UPDATE employees SET vacation_days_balance = 20, sick_days_balance = 10;
UPDATE projects SET sponsor_id = 1;
UPDATE project_assignments SET overtime_hours = 0.00;

ALTER TABLE employees ADD COLUMN manager_approval_id INT REFERENCES employees(employee_id);
ALTER TABLE employees ADD COLUMN bonus_tier INT;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN revenue_projection DECIMAL(15, 2);
ALTER TABLE project_tasks ADD COLUMN sprint_id INT;
ALTER TABLE task_comments ADD COLUMN flag_for_review BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN shift_pattern VARCHAR(20);
ALTER TABLE employees ADD COLUMN certificate_list TEXT;
ALTER TABLE employees ADD COLUMN training_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(20);

UPDATE employees SET bonus_tier = 1;
UPDATE projects SET revenue_projection = 0.00;
UPDATE project_assignments SET shift_pattern = '9-5';

ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN rehire_eligible BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN establishment_date DATE;
ALTER TABLE projects ADD COLUMN client_id INT;
ALTER TABLE project_tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN delete_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN task_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN company_car_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN region_id INT;

UPDATE departments SET establishment_date = '2000-01-01', region_id = 1;
UPDATE project_assignments SET task_type = 'DEVELOPMENT';

ALTER TABLE employees ADD COLUMN work_from_home_eligible BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN equipment_issued_list TEXT;
ALTER TABLE departments ADD COLUMN site_manager_id INT REFERENCES employees(employee_id);
ALTER TABLE projects ADD COLUMN launch_phase VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN error_count INT;
ALTER TABLE task_comments ADD COLUMN approved_by_id INT REFERENCES employees(employee_id);
ALTER TABLE project_assignments ADD COLUMN compliance_check BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN pension_plan_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN stock_options_granted INT;
ALTER TABLE departments ADD COLUMN max_headcount INT;

UPDATE employees SET stock_options_granted = 0;
UPDATE departments SET max_headcount = 100;
UPDATE project_tasks SET error_count = 0;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_role;
REVOKE ALL ON employees FROM developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT ON departments TO developer_role