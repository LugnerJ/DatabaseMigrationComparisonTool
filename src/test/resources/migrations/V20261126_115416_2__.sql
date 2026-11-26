DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance_logs;
DROP TABLE IF EXISTS employee_skills;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS project_metadata;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_allocated NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER
);

CREATE TABLE employee_skills (
    skill_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    skill_name VARCHAR(100) NOT NULL,
    proficiency_level INTEGER,
    certification_date DATE,
    years_of_experience INTEGER
);

CREATE TABLE employee_performance_logs (
    log_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    review_date DATE NOT NULL,
    rating INTEGER,
    reviewer_comments TEXT,
    bonus_eligible BOOLEAN,
    last_updated TIMESTAMP
);

CREATE TABLE project_metadata (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    deadline_date DATE,
    priority_score INTEGER,
    total_estimated_hours INTEGER,
    internal_reference_code VARCHAR(50)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES project_metadata(project_id),
    assignment_role VARCHAR(100),
    assigned_at TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    project_phase VARCHAR(50)
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON employee_skills TO analyst_user;
GRANT SELECT ON employee_performance_logs TO analyst_user;
GRANT SELECT ON project_metadata TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_skills TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_performance_logs TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_metadata TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE employee_performance_logs ALTER COLUMN bonus_eligible SET DEFAULT FALSE;
ALTER TABLE project_assignments ALTER COLUMN is_lead SET DEFAULT FALSE;
ALTER TABLE departments ALTER COLUMN budget_allocated SET DEFAULT 0.00;
ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE employee_skills ALTER COLUMN years_of_experience SET DEFAULT 0;
ALTER TABLE project_metadata ALTER COLUMN priority_score SET DEFAULT 1;

INSERT INTO departments (department_id, department_name, office_location, budget_allocated) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_id, department_name, office_location, budget_allocated) VALUES (2, 'Human Resources', 'Building B', 150000.00);
INSERT INTO departments (department_id, department_name, office_location, budget_allocated) VALUES (3, 'Marketing', 'Building C', 250000.00);
INSERT INTO departments (department_id, department_name, office_location, budget_allocated) VALUES (4, 'Sales', 'Building D', 300000.00);
INSERT INTO departments (department_id, department_name, office_location, budget_allocated) VALUES (5, 'Finance', 'Building E', 200000.00);

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id, access_level) VALUES (101, 'John', 'Doe', 'john.doe@company.com', '2020-01-15', 75000, 1, 3);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id, access_level) VALUES (102, 'Jane', 'Smith', 'jane.smith@company.com', '2019-05-20', 82000, 1, 3);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id, access_level) VALUES (103, 'Alice', 'Brown', 'alice.brown@company.com', '2021-03-10', 60000, 2, 2);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id, access_level) VALUES (104, 'Bob', 'Wilson', 'bob.wilson@company.com', '2018-11-02', 95000, 4, 4);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id, access_level) VALUES (105, 'Charlie', 'Davis', 'charlie.davis@company.com', '2022-07-25', 55000, 3, 1);

INSERT INTO project_metadata (project_id, project_name, start_date, deadline_date, priority_score, total_estimated_hours, internal_reference_code) VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 5, 2000, 'PRJ-001');
INSERT INTO project_metadata (project_id, project_name, start_date, deadline_date, priority_score, total_estimated_hours, internal_reference_code) VALUES (2, 'HR Portal Update', '2023-02-01', '2023-06-01', 3, 500, 'PRJ-002');
INSERT INTO project_metadata (project_id, project_name, start_date, deadline_date, priority_score, total_estimated_hours, internal_reference_code) VALUES (3, 'Global Marketing', '2023-03-01', '2023-09-01', 4, 800, 'PRJ-003');
INSERT INTO project_metadata (project_id, project_name, start_date, deadline_date, priority_score, total_estimated_hours, internal_reference_code) VALUES (4, 'Sales Expansion', '2023-04-01', '2023-11-01', 5, 1200, 'PRJ-004');
INSERT INTO project_metadata (project_id, project_name, start_date, deadline_date, priority_score, total_estimated_hours, internal_reference_code) VALUES (5, 'Financial Audit', '2023-05-01', '2023-08-01', 2, 300, 'PRJ-005');

INSERT INTO employee_skills (skill_id, employee_id, skill_name, proficiency_level, years_of_experience) VALUES (1, 101, 'Java', 5, 5);
INSERT INTO employee_skills (skill_id, employee_id, skill_name, proficiency_level, years_of_experience) VALUES (2, 101, 'PostgreSQL', 4, 4);
INSERT INTO employee_skills (skill_id, employee_id, skill_name, proficiency_level, years_of_experience) VALUES (3, 102, 'Python', 5, 6);
INSERT INTO employee_skills (skill_id, employee_id, skill_name, proficiency_level, years_of_experience) VALUES (4, 103, 'Communication', 5, 10);
INSERT INTO employee_skills (skill_id, employee_id, skill_name, proficiency_level, years_of_experience) VALUES (5, 104, 'Strategy', 4, 8);

INSERT INTO employee_performance_logs (log_id, employee_id, review_date, rating, bonus_eligible) VALUES (1, 101, '2023-01-10', 4, TRUE);
INSERT INTO employee_performance_logs (log_id, employee_id, review_date, rating, bonus_eligible) VALUES (2, 102, '2023-01-11', 5, TRUE);
INSERT INTO employee_performance_logs (log_id, employee_id, review_date, rating, bonus_eligible) VALUES (3, 103, '2023-02-15', 3, FALSE);
INSERT INTO employee_performance_logs (log_id, employee_id, review_date, rating, bonus_eligible) VALUES (4, 104, '2023-03-20', 5, TRUE);
INSERT INTO employee_performance_logs (log_id, employee_id, review_date, rating, bonus_eligible) VALUES (5, 105, '2023-04-10', 4, FALSE);

INSERT INTO project_assignments (assignment_id, employee_id, project_id, assignment_role, assigned_at, is_lead) VALUES (1, 101, 1, 'Developer', CURRENT_TIMESTAMP, TRUE);
INSERT INTO project_assignments (assignment_id, employee_id, project_id, assignment_role, assigned_at, is_lead) VALUES (2, 102, 1, 'Developer', CURRENT_TIMESTAMP, FALSE);
INSERT INTO project_assignments (assignment_id, employee_id, project_id, assignment_role, assigned_at, is_lead) VALUES (3, 103, 2, 'Coordinator', CURRENT_TIMESTAMP, TRUE);
INSERT INTO project_assignments (assignment_id, employee_id, project_id, assignment_role, assigned_at, is_lead) VALUES (4, 104, 4, 'Lead Sales', CURRENT_TIMESTAMP, TRUE);
INSERT INTO project_assignments (assignment_id, employee_id, project_id, assignment_role, assigned_at, is_lead) VALUES (5, 105, 3, 'Specialist', CURRENT_TIMESTAMP, FALSE);