DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS staff_members;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP USER IF EXISTS auditor_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    budget_limit NUMERIC(15, 2),
    location_code CHAR(5),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    phone_number VARCHAR(20),
    division_head_id INTEGER
);

CREATE TABLE staff_members (
    staff_id INTEGER PRIMARY KEY,
    given_name VARCHAR(50) NOT NULL,
    family_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    annual_pay INTEGER DEFAULT 50000,
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    middle_name VARCHAR(50),
    active_status BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_title VARCHAR(255),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES staff_members(staff_id),
    priority_level SMALLINT DEFAULT 3,
    budget_total NUMERIC(15, 2),
    project_status VARCHAR(20) DEFAULT 'PLANNING'
);

CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    description TEXT,
    due_date DATE NOT NULL,
    completion_status BOOLEAN DEFAULT FALSE,
    internal_notes TEXT
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES staff_members(staff_id),
    role_description VARCHAR(100),
    hours_allocated INTEGER DEFAULT 0,
    entry_date DATE DEFAULT CURRENT_DATE
);

CREATE ROLE manager_role;
CREATE USER auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

INSERT INTO departments VALUES (1, 'Engineering', 500000.00, 'NYC01', CURRENT_TIMESTAMP, '555-0001', 101);
INSERT INTO departments VALUES (2, 'Marketing', 250000.00, 'LA002', CURRENT_TIMESTAMP, '555-0002', NULL);
INSERT INTO departments VALUES (3, 'Finance', 300000.00, 'CHI03', CURRENT_TIMESTAMP, '555-0003', 104);
INSERT INTO departments VALUES (4, 'HR', 150000.00, 'NYC02', CURRENT_TIMESTAMP, '555-0004', NULL);
INSERT INTO departments VALUES (5, 'Operations', 400000.00, 'SEA01', CURRENT_TIMESTAMP, '555-0005', NULL);
INSERT INTO departments VALUES (6, 'Sales', 200000.00, 'DAL01', CURRENT_TIMESTAMP, '555-0100', NULL);
INSERT INTO departments VALUES (7, 'R&D', 800000.00, 'BOS01', CURRENT_TIMESTAMP, '555-0200', NULL);
INSERT INTO departments VALUES (8, 'Legal', 120000.00, 'DC001', CURRENT_TIMESTAMP, '555-0300', NULL);
INSERT INTO departments VALUES (9, 'Support', 90000.00, 'DEN01', CURRENT_TIMESTAMP, '555-0400', NULL);
INSERT INTO departments VALUES (10, 'IT', 400000.00, 'ATL01', CURRENT_TIMESTAMP, '555-0500', NULL);

INSERT INTO staff_members (staff_id, given_name, family_name, email, annual_pay, hire_date, dept_id, middle_name) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 99750, '2020-01-15', 1, 'Middle');
INSERT INTO staff_members (staff_id, given_name, family_name, email, annual_pay, hire_date, dept_id, middle_name) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 89250, '2020-03-10', 1, 'Middle');
INSERT INTO staff_members (staff_id, given_name, family_name, email, annual_pay, hire_date, dept_id, middle_name) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 75000, '2021-06-20', 2, 'Middle');
INSERT INTO staff_members (staff_id, given_name, family_name, email, annual_pay, hire_date, dept_id, middle_name) VALUES (104, 'Diana', 'Prince', 'diana@company.com', 110000, '2019-11-05', 3, 'Middle');
INSERT INTO staff_members (staff_id, given_name, family_name, email, annual_pay, hire_date, dept_id, middle_name) VALUES (105, 'Edward', 'Norton', 'ed@company.com', 65000, '2022-02-12', 4, 'Middle');
INSERT INTO staff_members (staff_id, given_name, family_name, email, annual_pay, hire_date, dept_id, middle_name) VALUES (106, 'Fiona', 'Gallagher', 'fiona@company.com', 94760, '2021-08-30', 5, 'Middle');
INSERT INTO staff_members (staff_id, given_name, family_name, email, annual_pay, hire_date, dept_id, middle_name) VALUES (107, 'George', 'Miller', 'george@company.com', 81900, '2023-01-05', 1, 'Middle');
INSERT INTO staff_members (staff_id, given_name, family_name, email, annual_pay, hire_date, dept_id, middle_name) VALUES (108, 'Hannah', 'Abbott', 'hannah@company.com', 72000, '2023-04-12', 2, 'Middle');
INSERT INTO staff_members (staff_id, given_name, family_name, email, annual_pay, hire_date, dept_id, middle_name) VALUES (109, 'Ian', 'Wright', 'ian@company.com', 88000, '2020-12-01', 3, 'Middle');
INSERT INTO staff_members (staff_id, given_name, family_name, email, annual_pay, hire_date, dept_id, middle_name) VALUES (110, 'Jane', 'Doe', 'jane@company.com', 98880, '2018-05-20', 5, 'Middle');
INSERT INTO staff_members (staff_id, given_name, family_name, annual_pay, dept_id) VALUES (201, 'Kevin', 'Hart', 70000, 6);
INSERT INTO staff_members (staff_id, given_name, family_name, annual_pay, dept_id) VALUES (202, 'Lisa', 'Kudrow', 80000, 7);
INSERT INTO staff_members (staff_id, given_name, family_name, annual_pay, dept_id) VALUES (203, 'Mike', 'Myers', 95000, 8);
INSERT INTO staff_members (staff_id, given_name, family_name, annual_pay, dept_id) VALUES (204, 'Nancy', 'Drew', 60000, 9);
INSERT INTO staff_members (staff_id, given_name, family_name, annual_pay, dept_id) VALUES (205, 'Oscar', 'Isaac', 120000, 10);

INSERT INTO projects VALUES (1001, 'Cloud Migration', '2024-01-01', '2024-12-31', 101, 1, 100000.00, 'ACTIVE');
INSERT INTO projects VALUES (1002, 'Brand Refresh', '2024-02-01', '2024-08-01', 103, 2, 50000.00, 'ACTIVE');
INSERT INTO projects VALUES (1003, 'Audit Automation', '2024-03-01', '2024-09-01', 104, 1, 75000.00, 'ACTIVE');
INSERT INTO projects VALUES (1004, 'Employee Portal', '2024-04-01', '2024-10-01', 105, 3, 25000.00, 'ACTIVE');
INSERT INTO projects VALUES (1005, 'Logistics Optimization', '2024-05-01', '2024-12-01', 106, 2, 60000.00, 'ACTIVE');

INSERT INTO project_milestones VALUES (5001, 1001, 'Infrastructure Provisioning', '2024-03-31', TRUE, NULL);
INSERT INTO project_milestones VALUES (5002, 1001, 'Data Migration', '2024-06-30', FALSE, 'Critical path item');
INSERT INTO project_milestones VALUES (5003, 1002, 'Design Draft', '2024-04-15', TRUE, NULL);
INSERT INTO project_milestones VALUES (5004, 1003, 'Module Integration', '2024-07-15', FALSE, 'Critical path item');
INSERT INTO project_milestones VALUES (5005, 1004, 'UI Prototype', '2024-06-01', FALSE, 'Critical path item');

INSERT INTO project_assignments VALUES (9001, 1001, 101, 'Lead Architect', 160, CURRENT_DATE);
INSERT INTO project_assignments VALUES (9002, 1001, 102, 'Developer', 160, CURRENT_DATE);
INSERT INTO project_assignments VALUES (9003, 1002, 103, 'Marketing Specialist', 80, CURRENT_DATE);
INSERT INTO project_assignments VALUES (9004, 1003, 104, 'Financial Analyst', 120, CURRENT_DATE);
INSERT INTO project_assignments VALUES (9005, 1004, 105, 'HR Consultant', 40, CURRENT_DATE);
INSERT INTO project_assignments VALUES (9006, 1005, 106, 'Ops Manager', 120, CURRENT_DATE);
INSERT INTO project_assignments VALUES (9007, 1001, 107, 'QA Tester', 100, CURRENT_DATE);
INSERT INTO project_assignments VALUES (9008, 1002, 108, 'Content Creator', 90, CURRENT_DATE);
INSERT INTO project_assignments VALUES (9009, 1003, 109, 'Data Scientist', 140, CURRENT_DATE);
INSERT INTO project_assignments VALUES (9010, 1005, 110, 'Systems Admin', 110, CURRENT_DATE);
INSERT INTO project_assignments VALUES (9011, 1001, 205, 'Cloud Migration Consultant', 200, CURRENT_DATE);
INSERT INTO project_assignments VALUES (9012, 1005, 201, 'Sales Liaison', 50, CURRENT_DATE);

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON staff_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO auditor_user