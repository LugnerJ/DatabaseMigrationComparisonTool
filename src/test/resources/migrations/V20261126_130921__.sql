DROP TABLE IF EXISTS employee_performance_logs;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_budget_history;
DROP TABLE IF EXISTS company_projects;
DROP TABLE IF EXISTS employee_contact_info;
DROP TABLE IF EXISTS department_hierarchy;
DROP TABLE IF EXISTS corporate_departments;
DROP TABLE IF EXISTS staff_members;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE staff_members (
    staff_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    date_of_birth DATE NOT NULL,
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    employment_status VARCHAR(50) DEFAULT 'active',
    salary_grade SMALLINT DEFAULT 1
);

CREATE TABLE corporate_departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location_code VARCHAR(10),
    budget_allocation NUMERIC(15, 2)
);

CREATE TABLE department_hierarchy (
    parent_dept_id INTEGER REFERENCES corporate_departments(dept_id),
    child_dept_id INTEGER REFERENCES corporate_departments(dept_id),
    hierarchy_level INTEGER DEFAULT 1,
    PRIMARY KEY (parent_dept_id, child_dept_id)
);

CREATE TABLE employee_contact_info (
    staff_id INTEGER REFERENCES staff_members(staff_id),
    email_address VARCHAR(255) UNIQUE,
    phone_number VARCHAR(20),
    emergency_contact_name VARCHAR(255),
    mailing_address TEXT
);

CREATE TABLE company_projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    estimated_completion_date DATE,
    priority_level SMALLINT DEFAULT 0
);

CREATE TABLE project_budget_history (
    record_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES company_projects(project_id),
    adjustment_amount NUMERIC(15, 2),
    adjustment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    reason_code VARCHAR(50)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    staff_id INTEGER REFERENCES staff_members(staff_id),
    project_id INTEGER REFERENCES company_projects(project_id),
    role_description VARCHAR(255),
    allocation_percentage NUMERIC(5, 2)
);

CREATE TABLE employee_performance_logs (
    log_id SERIAL PRIMARY KEY,
    staff_id INTEGER REFERENCES staff_members(staff_id),
    evaluation_date DATE,
    performance_score INTEGER,
    comments TEXT,
    reviewer_name VARCHAR(255),
    internal_tag VARCHAR(100)
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON staff_members TO analyst_user;
GRANT SELECT ON corporate_departments TO analyst_user;
GRANT SELECT ON company_projects TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
GRANT SELECT ON project_budget_history TO analyst_user;
GRANT SELECT ON employee_performance_logs TO analyst_user;

GRANT SELECT, INSERT, UPDATE ON staff_members TO manager_user;
GRANT SELECT, INSERT, UPDATE ON corporate_departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON company_projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_budget_history TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_performance_logs TO manager_user;
GRANT SELECT, INSERT, UPDATE ON department_hierarchy TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_contact_info TO manager_user;

ALTER TABLE staff_members ADD COLUMN last_updated_by VARCHAR(100) DEFAULT 'system_admin';
ALTER TABLE corporate_departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE company_projects ADD COLUMN managed_by_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_primary_role BOOLEAN DEFAULT FALSE;

INSERT INTO corporate_departments VALUES (1, 'Engineering', 'HQ-01', 500000.00, TRUE);
INSERT INTO corporate_departments VALUES (2, 'Human Resources', 'HQ-02', 150000.00, TRUE);
INSERT INTO corporate_departments VALUES (3, 'Finance', 'HQ-03', 250000.00, TRUE);

INSERT INTO staff_members (staff_id, first_name, last_name, date_of_birth, hire_date, salary_grade) VALUES (101, 'John', 'Doe', '1985-05-15', '2010-01-01', 5);
INSERT INTO staff_members (staff_id, first_name, last_name, date_of_birth, hire_date, salary_grade) VALUES (102, 'Jane', 'Smith', '1990-08-22', '2015-03-10', 4);

INSERT INTO company_projects (project_id, project_name, start_date, priority_level, managed_by_id) VALUES (5001, 'Cloud Migration', '2023-01-01', 1, 101);
INSERT INTO company_projects (project_id, project_name, start_date, priority_level, managed_by_id) VALUES (5002, 'Data Warehouse', '2023-06-01', 2, 102);

INSERT INTO project_assignments (staff_id, project_id, role_description, allocation_percentage, is_primary_role) VALUES (101, 5001, 'Lead Architect', 100.00, TRUE);
INSERT INTO project_assignments (staff_id, project_id, role_description, allocation_percentage, is_primary_role) VALUES (102, 5002, 'Data Scientist', 80.00, TRUE);

INSERT INTO project_budget_history (project_id, adjustment_amount, reason_code) VALUES (5001, 50000.00, 'Initial Funding');
INSERT INTO project_budget_history (project_id, adjustment_amount, reason_code) VALUES (5002, 25000.00, 'Phase 1 Increase');

INSERT INTO employee_performance_logs (staff_id, evaluation_date, performance_score, comments, internal_tag) VALUES (101, '2023-12-31', 9, 'Excellent leadership', 'Q4-2023');
INSERT INTO employee_performance_logs (staff_id, evaluation_date, performance_score, comments, internal_tag) VALUES (102, '2023-12-31', 8, 'Strong technical skills', 'Q4-2023');

INSERT INTO employee_contact_info (staff_id, email_address, phone_number) VALUES (101, 'jdoe@company.com', '555-0101');
INSERT INTO employee_contact_info (staff_id, email_address, phone_number) VALUES (102, 'jsmith@company.com', '555-0102');

INSERT INTO department_hierarchy (parent_dept_id, child_dept_id, hierarchy_level) VALUES (1, 1, 0);
INSERT INTO department_hierarchy (parent_dept_id, child_dept_id, hierarchy_level) VALUES (3, 2, 1);