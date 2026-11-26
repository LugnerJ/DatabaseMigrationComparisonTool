DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users_audit;
DROP USER IF EXISTS app_user_read;
DROP USER IF EXISTS app_user_write;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2)
);

CREATE TABLE employee_details (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employee_details(emp_id),
    priority_level INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    due_date DATE,
    status VARCHAR(50),
    assigned_to INTEGER REFERENCES employee_details(emp_id)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employee_details(emp_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users_audit (
    audit_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    changed_by VARCHAR(100),
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_write WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_read;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user_write;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', CURRENT_TIMESTAMP, 500000);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', CURRENT_TIMESTAMP, 250000);
INSERT INTO departments VALUES (3, 'Human Resources', 'Building C', CURRENT_TIMESTAMP, 100000);
INSERT INTO departments VALUES (4, 'Sales', 'Building D', CURRENT_TIMESTAMP, 300000);
INSERT INTO departments VALUES (5, 'Finance', 'Building E', CURRENT_TIMESTAMP, 400000);

INSERT INTO employee_details VALUES (101, 1, 'John', 'Doe', 'jdoe@corp.com', '2020-01-15', 85000, TRUE);
INSERT INTO employee_details VALUES (102, 1, 'Jane', 'Smith', 'jsmith@corp.com', '2021-03-22', 92000, TRUE);
INSERT INTO employee_details VALUES (103, 2, 'Alice', 'Brown', 'abrown@corp.com', '2019-11-05', 70000, TRUE);
INSERT INTO employee_details VALUES (104, 3, 'Bob', 'White', 'bwhite@corp.com', '2022-07-10', 65000, TRUE);
INSERT INTO employee_details VALUES (105, 4, 'Charlie', 'Green', 'cgreen@corp.com', '2021-09-18', 75000, TRUE);

INSERT INTO projects VALUES (1001, 'Cloud Migration', '2023-01-01', '2023-12-31', 101, 1);
INSERT INTO projects VALUES (1002, 'Marketing Campaign', '2023-02-01', '2023-06-01', 103, 2);
INSERT INTO projects VALUES (1003, 'Office Renovation', '2023-03-01', '2023-09-01', 104, 3);
INSERT INTO projects VALUES (1004, 'Q3 Sales Push', '2023-07-01', '2023-09-30', 105, 1);
INSERT INTO projects VALUES (1005, 'Annual Audit', '2023-10-01', '2023-12-01', 101, 2);

INSERT INTO project_tasks VALUES (5001, 1001, 'Setup Environment', '2023-02-01', 'Completed', 101);
INSERT INTO project_tasks VALUES (5002, 1001, 'Database Migration', '2023-04-01', 'In Progress', 102);
INSERT INTO project_tasks VALUES (5003, 1002, 'Social Media Ads', '2023-03-01', 'Pending', 103);
INSERT INTO project_tasks VALUES (5004, 1003, 'Furniture Purchase', '2023-05-01', 'Pending', 104);
INSERT INTO project_tasks VALUES (5005, 1004, 'CRM Update', '2023-08-01', 'Pending', 105);

INSERT INTO project_assignments VALUES (9001, 1001, 101, 'Lead Architect', CURRENT_TIMESTAMP);
INSERT INTO project_assignments VALUES (9002, 1001, 102, 'Developer', CURRENT_TIMESTAMP);
INSERT INTO project_assignments VALUES (9003, 1002, 103, 'Manager', CURRENT_TIMESTAMP);
INSERT INTO project_assignments VALUES (9004, 1003, 104, 'Coordinator', CURRENT_TIMESTAMP);
INSERT INTO project_assignments VALUES (9005, 1004, 105, 'Sales Lead', CURRENT_TIMESTAMP);

ALTER TABLE employee_details ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN performance_rating INTEGER;
ALTER TABLE employee_details ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employee_details ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN personal_email VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN sponsor VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN contact_person VARCHAR(100);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN task_description TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_weight INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE project_assignments ADD COLUMN approved_by INTEGER;
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(20)