DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    dept_location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE,
    performance_rating INTEGER
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level VARCHAR(20),
    department_id INTEGER REFERENCES departments(dept_id),
    total_budget_allocated INTEGER,
    status_code VARCHAR(10)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    task_priority INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER,
    verification_code VARCHAR(50)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(50),
    hours_logged INTEGER,
    assignment_date DATE DEFAULT CURRENT_DATE,
    assignment_status VARCHAR(20)
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'HR', 'Building B', 200000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (3, 'Sales', 'Building C', 350000.00, CURRENT_TIMESTAMP);

INSERT INTO employees VALUES (101, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 85000, 1, TRUE, 5);
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', '2019-03-22', 92000, 1, TRUE, 4);
INSERT INTO employees VALUES (103, 'Alice', 'Brown', 'alice.brown@corp.com', '2021-06-01', 75000, 2, TRUE, 5);

INSERT INTO projects VALUES (501, 'Cloud Migration', '2023-01-01', '2023-12-31', 'High', 1, 150000, 'ACTIVE');
INSERT INTO projects VALUES (502, 'Onboarding Portal', '2023-05-01', '2023-08-30', 'Medium', 2, 80000, 'PLANNING');

INSERT INTO tasks VALUES (1001, 501, 'AWS RDS Setup', 101, '2023-02-15', 40, 35, 1, TRUE, 3, 'TASK-A-01');
INSERT INTO tasks VALUES (1002, 501, 'Network Topology', 102, '2023-03-01', 60, 55, 1, TRUE, 5, 'TASK-A-02');
INSERT INTO tasks VALUES (1003, 502, 'Documentation', 103, '2023-06-15', 20, 0, 2, FALSE, 2, 'TASK-B-01');

INSERT INTO project_assignments VALUES (5001, 501, 101, 'Lead Architect', 120, '2023-01-05', 'ASSIGNED');
INSERT INTO project_assignments VALUES (5002, 501, 102, 'Network Engineer', 100, '2023-01-05', 'ASSIGNED');
INSERT INTO project_assignments VALUES (5003, 502, 103, 'HR Coordinator', 40, '2023-05-10', 'ASSIGNED');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE departments ADD COLUMN regional_head VARCHAR(100);
ALTER TABLE tasks ADD COLUMN comments TEXT;
ALTER TABLE project_assignments ADD COLUMN skill_level INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN hourly_rate_multiplier NUMERIC(3, 2);
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN target_audience VARCHAR(100);
ALTER TABLE departments ADD COLUMN total_headcount INTEGER;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN assigned_role_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE projects ADD COLUMN tech_stack_primary VARCHAR(50);
ALTER TABLE departments ADD COLUMN foundation_year INTEGER;
ALTER TABLE tasks ADD COLUMN category_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN approval_date DATE;
ALTER TABLE employees ADD COLUMN vacation_days_accrued INTEGER;
ALTER TABLE projects ADD COLUMN market_sector VARCHAR(50);
ALTER TABLE departments ADD COLUMN mailing_address TEXT;
ALTER TABLE tasks ADD COLUMN priority_weighting INTEGER;
ALTER TABLE project_assignments ADD COLUMN supervisor_emp_id INTEGER;
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE tasks ADD COLUMN ticket_system_id VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN project_milestone_id INTEGER;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(3);
ALTER TABLE projects ADD COLUMN resource_group_id INTEGER;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN dependency_graph_node VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN internal_rate_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN hobby_description TEXT;
ALTER TABLE projects ADD COLUMN phase_id INTEGER;
ALTER TABLE departments ADD COLUMN office_building_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN validation_required BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN system_log_id VARCHAR(30);
ALTER TABLE employees ADD COLUMN travel_eligibility BOOLEAN;
ALTER TABLE projects ADD COLUMN stakeholder_group VARCHAR(100);
ALTER TABLE departments ADD COLUMN building_security_level INTEGER;
ALTER TABLE tasks ADD COLUMN audit_trail_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN billing_cycle_id INTEGER;
ALTER TABLE employees ADD COLUMN shoe_size INTEGER;
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(20);
ALTER TABLE departments ADD COLUMN department_group_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN issue_tracking_link TEXT;
ALTER TABLE project_assignments ADD COLUMN work_shift_type VARCHAR(20)