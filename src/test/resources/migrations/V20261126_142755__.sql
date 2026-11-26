DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_id INTEGER
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    job_title VARCHAR(100),
    years_of_experience INTEGER DEFAULT 0,
    performance_rating INTEGER,
    office_phone VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    budget_allocated INTEGER,
    department_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200) NOT NULL,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    assigned_employee_id INTEGER REFERENCES employees(emp_id),
    is_completed BOOLEAN DEFAULT FALSE,
    due_date TIMESTAMP,
    complexity_score INTEGER,
    notes TEXT
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(emp_id),
    role_description TEXT,
    assignment_date DATE DEFAULT CURRENT_DATE,
    is_primary_assignment BOOLEAN DEFAULT TRUE,
    hours_per_week INTEGER
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager_user;

GRANT SELECT ON departments TO data_analyst_user;
GRANT SELECT ON employees TO data_analyst_user;
GRANT SELECT ON projects TO data_analyst_user;
GRANT SELECT ON project_tasks TO data_analyst_user;
GRANT SELECT ON project_assignments TO data_analyst_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP, TRUE, 101);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 200000.00, CURRENT_TIMESTAMP, TRUE, 102);
INSERT INTO departments VALUES (3, 'HR', 'Building C', 100000.00, CURRENT_TIMESTAMP, TRUE, 103);

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 95000, 1, 'Software Lead', 10, 5, '555-0101');
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 80000, 2, 'Marketing Lead', 8, 4, '555-0102');
INSERT INTO employees VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', '2019-11-10', 75000, 3, 'HR Manager', 7, 5, '555-0103');
INSERT INTO employees VALUES (104, 'David', 'Davis', 'david@company.com', '2022-06-01', 65000, 1, 'Junior Developer', 2, 3, '555-0104');
INSERT INTO employees VALUES (105, 'Eve', 'Evans', 'eve@company.com', '2023-01-10', 60000, 2, 'Marketing Assistant', 1, 4, '555-0105');

INSERT INTO projects VALUES (501, 'Cloud Migration', 'Migrating data to cloud infrastructure', '2024-01-01', '2024-12-31', 1, 150000, 1, 'In Progress');
INSERT INTO projects VALUES (502, 'Brand Campaign', 'Global branding campaign', '2024-02-01', '2024-06-01', 2, 80000, 2, 'Planning');
INSERT INTO projects VALUES (503, 'Internal Portal', 'Developing new HR portal', '2024-03-01', '2024-09-01', 3, 40000, 3, 'Not Started');

INSERT INTO project_tasks VALUES (1001, 501, 'Architecture Design', 40, 35, 101, TRUE, '2024-02-15 17:00:00', 5, 'Requires final review');
INSERT INTO project_tasks VALUES (1002, 501, 'API Implementation', 80, 20, 104, FALSE, '2024-05-20 17:00:00', 4, 'In progress');
INSERT INTO project_tasks VALUES (1003, 502, 'Creative Assets', 60, 10, 102, FALSE, '2024-04-10 17:00:00', 3, 'Need high res images');
INSERT INTO project_tasks VALUES (1004, 503, 'Requirements Gathering', 20, 20, 103, TRUE, '2024-03-15 17:00:00', 2, 'Completed');

INSERT INTO project_assignments VALUES (2001, 501, 101, 'Lead Architect', '2024-01-01', TRUE, 40);
INSERT INTO project_assignments VALUES (2002, 501, 104, 'Developer', '2024-01-01', TRUE, 40);
INSERT INTO project_assignments VALUES (2003, 502, 102, 'Campaign Manager', '2024-02-01', TRUE, 30);
INSERT INTO project_assignments VALUES (2004, 502, 105, 'Marketing Support', '2024-02-01', FALSE, 20);
INSERT INTO project_assignments VALUES (2005, 503, 103, 'Project Owner', '2024-03-01', TRUE, 10);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN head_count_limit INTEGER;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE project_assignments ADD COLUMN skill_tags TEXT;

UPDATE employees SET middle_name = 'James' WHERE emp_id = 101;
UPDATE employees SET middle_name = 'Anne' WHERE emp_id = 102;
UPDATE employees SET middle_name = 'Lee' WHERE emp_id = 103;
UPDATE employees SET middle_name = 'Ray' WHERE emp_id = 104;
UPDATE employees SET middle_name = 'Marie' WHERE emp_id = 105;

UPDATE projects SET progress_percentage = 25 WHERE project_id = 501;
UPDATE projects SET progress_percentage = 10 WHERE project_id = 502;
UPDATE projects SET progress_percentage = 0 WHERE project_id = 503;

UPDATE project_tasks SET priority_label = 'High' WHERE task_id = 1001;
UPDATE project_tasks SET priority_label = 'Medium' WHERE task_id = 1002;
UPDATE project_tasks SET priority_label = 'Medium' WHERE task_id = 1003;
UPDATE project_tasks SET priority_label = 'Low' WHERE task_id = 1004;

UPDATE departments SET internal_code = 'ENG01' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'MKT01' WHERE dept_id = 2;
UPDATE departments SET internal_code = 'HR01' WHERE dept_id = 3;

UPDATE departments SET head_count_limit = 50 WHERE dept_id = 1;
UPDATE departments SET head_count_limit = 30 WHERE dept_id = 2;
UPDATE departments SET head_count_limit = 20 WHERE dept_id = 3;

UPDATE project_assignments SET skill_tags = 'Architecture, Cloud' WHERE assignment_id = 2001;
UPDATE project_assignments SET skill_tags = 'Coding, Testing' WHERE assignment_id = 2002;
UPDATE project_assignments SET skill_tags = 'Strategy' WHERE assignment_id = 2003;
UPDATE project_assignments SET skill_tags = 'Writing' WHERE assignment_id = 2004;
UPDATE project_assignments SET skill_tags = 'Management' WHERE assignment_id = 2005;

COMMENT ON TABLE departments IS 'Department organizational structure';
COMMENT ON TABLE employees IS 'Full time employee registry';
COMMENT ON TABLE projects IS 'Active company projects';
COMMENT ON TABLE project_tasks IS 'Granular task tracking for projects';
COMMENT ON TABLE project_assignments IS 'Resource allocation mapping';

ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN remote_work_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependencies TEXT;
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_role_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN access_level_code INTEGER;

UPDATE projects SET objective = 'Efficiency gain' WHERE project_id = 501;
UPDATE projects SET objective = 'Customer reach' WHERE project_id = 502;
UPDATE projects SET objective = 'Employee experience' WHERE project_id = 503;

UPDATE departments SET region = 'North America' WHERE dept_id = 1;
UPDATE departments SET region = 'EMEA' WHERE dept_id = 2;
UPDATE departments SET region = 'APAC' WHERE dept_id = 3;

UPDATE project_assignments SET project_role_level = 1 WHERE assignment_id = 2001;
UPDATE project_assignments SET project_role_level = 2 WHERE assignment_id = 2002;
UPDATE project_assignments SET project_role_level = 1 WHERE assignment_id = 2003;
UPDATE project_assignments SET project_role_level = 3 WHERE assignment_id = 2004;
UPDATE project_assignments SET project_role_level = 1 WHERE assignment_id = 2005;

ALTER TABLE employees ADD COLUMN contract_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(20);
ALTER TABLE projects ADD COLUMN external_contractor_involved BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN milestone_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN file_path VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN is_milestone BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(100);
ALTER TABLE departments ADD COLUMN is_shared_service BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN feedback_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN DEFAULT TRUE;

UPDATE employees SET contract_type = 'Permanent' WHERE emp_id = 101;
UPDATE employees SET contract_type = 'Permanent' WHERE emp_id = 102;
UPDATE employees SET contract_type = 'Permanent' WHERE emp_id = 103;
UPDATE employees SET contract_type = 'Contract' WHERE emp_id = 104;
UPDATE employees SET contract_type = 'Permanent' WHERE emp_id = 105;

UPDATE projects SET milestone_count = 5 WHERE project_id = 501;
UPDATE projects SET milestone_count = 3 WHERE project_id = 502;
UPDATE projects SET milestone_count = 2 WHERE project_id = 503;

UPDATE departments SET contact_email = 'eng-support@company.com' WHERE dept_id = 1;
UPDATE departments SET contact_email = 'mkt-support@company.com' WHERE dept_id = 2;
UPDATE departments SET contact_email = 'hr-support@company.com' WHERE dept_id = 3;