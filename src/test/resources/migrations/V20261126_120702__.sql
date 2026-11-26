DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS department_projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_allocated NUMERIC(15, 2),
    manager_name VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100),
    status VARCHAR(50)
);

CREATE TABLE department_projects (
    project_id INTEGER PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    project_name VARCHAR(255),
    start_date DATE,
    deadline DATE,
    priority_level INTEGER
);

CREATE TABLE department_resources (
    resource_id INTEGER PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    resource_name VARCHAR(255),
    quantity_available INTEGER,
    maintenance_interval_days INTEGER
);

CREATE TABLE employee_performance (
    performance_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    review_date DATE,
    rating INTEGER,
    comments TEXT,
    reviewer_name VARCHAR(255)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES department_projects(project_id),
    role_description TEXT,
    hours_allocated INTEGER,
    is_lead BOOLEAN DEFAULT FALSE
);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON employees, department_projects, department_resources, project_assignments TO manager_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, 'Alice Smith', TRUE, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 250000.00, 'Bob Jones', TRUE, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (3, 'HR', 'Building C', 100000.00, 'Charlie Brown', TRUE, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (4, 'Sales', 'Building A', 300000.00, 'David Miller', TRUE, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (5, 'Legal', 'Building C', 150000.00, 'Eve Davis', TRUE, CURRENT_TIMESTAMP);

INSERT INTO employees VALUES (101, 'John', 'Doe', 'jdoe@corp.com', 1, '2020-01-15', 85000, 'Lead Dev', 'FullTime');
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jsmith@corp.com', 1, '2021-03-22', 75000, 'Dev', 'FullTime');
INSERT INTO employees VALUES (103, 'Mike', 'Brown', 'mbrown@corp.com', 2, '2019-06-10', 60000, 'Manager', 'FullTime');
INSERT INTO employees VALUES (104, 'Sara', 'Wilson', 'swilson@corp.com', 4, '2022-09-01', 55000, 'Sales Rep', 'PartTime');
INSERT INTO employees VALUES (105, 'Tom', 'Hardy', 'thardy@corp.com', 3, '2018-11-20', 65000, 'HR Specialist', 'FullTime');

INSERT INTO department_projects VALUES (1, 1, 'Cloud Migration', '2023-01-01', '2023-12-31', 1);
INSERT INTO department_projects VALUES (2, 2, 'Ad Campaign', '2023-02-01', '2023-06-01', 2);
INSERT INTO department_projects VALUES (3, 4, 'Regional Expansion', '2023-03-01', '2024-03-01', 1);
INSERT INTO department_projects VALUES (4, 1, 'Security Audit', '2023-05-01', '2023-08-01', 3);
INSERT INTO department_projects VALUES (5, 5, 'Compliance Review', '2023-06-01', '2023-12-01', 2);

INSERT INTO department_resources VALUES (1, 1, 'Server Rack', 10, 30);
INSERT INTO department_resources VALUES (2, 2, 'Display Monitors', 20, 60);
INSERT INTO department_resources VALUES (3, 4, 'Laptops', 50, 90);
INSERT INTO department_resources VALUES (4, 1, 'Test Devices', 15, 14);
INSERT INTO department_resources VALUES (5, 3, 'Printer', 5, 30);

INSERT INTO employee_performance VALUES (1, 101, '2023-12-15', 5, 'Excellent lead developer', 'Manager A');
INSERT INTO employee_performance VALUES (2, 102, '2023-12-15', 4, 'Great team player', 'Manager A');
INSERT INTO employee_performance VALUES (3, 103, '2023-12-15', 4, 'Solid marketing performance', 'Manager B');
INSERT INTO employee_performance VALUES (4, 104, '2023-12-15', 3, 'Needs improvement in targets', 'Manager D');
INSERT INTO employee_performance VALUES (5, 105, '2023-12-15', 5, 'Outstanding process management', 'Manager C');

INSERT INTO project_assignments VALUES (1, 101, 1, 'Architect', 1000, TRUE);
INSERT INTO project_assignments VALUES (2, 102, 1, 'Developer', 800, FALSE);
INSERT INTO project_assignments VALUES (3, 103, 2, 'Manager', 400, TRUE);
INSERT INTO project_assignments VALUES (4, 104, 3, 'Representative', 1200, TRUE);
INSERT INTO project_assignments VALUES (5, 105, 5, 'Consultant', 200, FALSE);

ALTER TABLE employees ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE department_projects ADD COLUMN project_status VARCHAR(50) DEFAULT 'Pending';
ALTER TABLE department_resources ADD COLUMN is_depreciated BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN completion_percentage INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employee_performance ADD COLUMN next_review_due DATE;
ALTER TABLE departments ADD COLUMN foundation_year INTEGER;
ALTER TABLE department_projects ADD COLUMN total_budget_used NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT FALSE;

UPDATE employees SET remote_work_eligibility = TRUE WHERE job_title = 'Dev';
UPDATE department_projects SET project_status = 'Active' WHERE project_id IN (1, 2, 3);
UPDATE departments SET foundation_year = 2000 WHERE department_id = 1;
UPDATE departments SET foundation_year = 2005 WHERE department_id = 2;
UPDATE departments SET foundation_year = 2010 WHERE department_id = 3;
UPDATE departments SET foundation_year = 2008 WHERE department_id = 4;
UPDATE departments SET foundation_year = 2012 WHERE department_id = 5;

INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary, job_title) VALUES (106, 'Kate', 'Winslet', 'kwins@corp.com', 2, 70000, 'Designer');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary, job_title) VALUES (107, 'Jack', 'Black', 'jblack@corp.com', 4, 60000, 'Sales Associate');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary, job_title) VALUES (108, 'Lisa', 'Kudrow', 'lkudrow@corp.com', 3, 50000, 'HR Asst');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary, job_title) VALUES (109, 'Matt', 'LeBlanc', 'mleb@corp.com', 1, 95000, 'Senior Eng');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary, job_title) VALUES (110, 'Courteney', 'Cox', 'ccox@corp.com', 2, 72000, 'Brand Mgr');

UPDATE project_assignments SET completion_percentage = 50 WHERE assignment_id = 1;
UPDATE project_assignments SET completion_percentage = 75 WHERE assignment_id = 2;
UPDATE project_assignments SET completion_percentage = 100 WHERE assignment_id = 3;
UPDATE project_assignments SET completion_percentage = 25 WHERE assignment_id = 4;
UPDATE project_assignments SET completion_percentage = 90 WHERE assignment_id = 5;

INSERT INTO department_projects (project_id, department_id, project_name, total_budget_used) VALUES (6, 2, 'Summer Promo', 10000.00);
INSERT INTO department_projects (project_id, department_id, project_name, total_budget_used) VALUES (7, 4, 'Lead Gen', 20000.00);
INSERT INTO department_projects (project_id, department_id, project_name, total_budget_used) VALUES (8, 1, 'Refactor', 50000.00);
INSERT INTO department_projects (project_id, department_id, project_name, total_budget_used) VALUES (9, 3, 'Employee Handbook', 5000.00);
INSERT INTO department_projects (project_id, department_id, project_name, total_budget_used) VALUES (10, 5, 'Legal Filing', 15000.00);

UPDATE department_resources SET is_depreciated = TRUE WHERE quantity_available < 10;
UPDATE employees SET emergency_contact = 'General Office' WHERE department_id = 1;
UPDATE employees SET emergency_contact = 'Emergency Services' WHERE department_id = 2;
UPDATE employees SET emergency_contact = 'HR Manager' WHERE department_id = 3;
UPDATE employees SET emergency_contact = 'Sales Lead' WHERE department_id = 4;
UPDATE employees SET emergency_contact = 'Legal Counsel' WHERE department_id = 5;

UPDATE departments SET contact_phone = '555-0101' WHERE department_id = 1;
UPDATE departments SET contact_phone = '555-0102' WHERE department_id = 2;
UPDATE departments SET contact_phone = '555-0103' WHERE department_id = 3;
UPDATE departments SET contact_phone = '555-0104' WHERE department_id = 4;
UPDATE departments SET contact_phone = '555-0105' WHERE department_id = 5;

INSERT INTO employee_performance (performance_id, employee_id, rating, next_review_due) VALUES (6, 106, 5, '2024-12-15');
INSERT INTO employee_performance (performance_id, employee_id, rating, next_review_due) VALUES (7, 107, 4, '2024-12-15');
INSERT INTO employee_performance (performance_id, employee_id, rating, next_review_due) VALUES (8, 108, 4, '2024-12-15');
INSERT INTO employee_performance (performance_id, employee_id, rating, next_review_due) VALUES (9, 109, 5, '2024-12-15');
INSERT INTO employee_performance (performance_id, employee_id, rating, next_review_due) VALUES (10, 110, 3, '2024-12-15');

ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN head_count_limit INTEGER DEFAULT 100;
ALTER TABLE department_resources ADD COLUMN purchase_date DATE;
ALTER TABLE department_projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE employee_performance ADD COLUMN promotion_eligibility BOOLEAN DEFAULT FALSE;

UPDATE departments SET head_count_limit = 50 WHERE department_id = 1;
UPDATE departments SET head_count_limit = 30 WHERE department_id = 2;
UPDATE departments SET head_count_limit = 20 WHERE department_id = 3;
UPDATE departments SET head_count_limit = 40 WHERE department_id = 4;
UPDATE departments SET head_count_limit = 10 WHERE department_id = 5;

UPDATE department_projects SET funding_source = 'Internal' WHERE department_id < 3;
UPDATE department_projects SET funding_source = 'Grant' WHERE department_id >= 3;

UPDATE employee_performance SET promotion_eligibility = TRUE WHERE rating = 5;
UPDATE employees SET tax_id = 'TAX-' || employee_id WHERE employee_id <= 110;

INSERT INTO project_assignments (assignment_id, employee_id, project_id, role_description, hours_allocated) VALUES (6, 106, 2, 'Designer', 500);
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role_description, hours_allocated) VALUES (7, 107, 3, 'Support', 300);
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role_description, hours_allocated) VALUES (8, 108, 9, 'Admin', 100);
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role_description, hours_allocated) VALUES (9, 109, 1, 'Senior Dev', 1000);
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role_description, hours_allocated) VALUES (10, 110, 2, 'Branding', 200)