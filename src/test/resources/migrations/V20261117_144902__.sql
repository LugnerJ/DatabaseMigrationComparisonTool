DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS company_projects;
DROP TABLE IF EXISTS company_employees;
DROP TABLE IF EXISTS department_offices;
DROP TABLE IF EXISTS company_departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS team_lead;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER team_lead WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE company_departments (
department_id INT PRIMARY KEY,
department_name VARCHAR(255) NOT NULL,
budget_allocation NUMERIC(15, 2),
created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE department_offices (
office_id INT PRIMARY KEY,
department_id INT REFERENCES company_departments(department_id),
location_city VARCHAR(100),
floor_number INT
);
CREATE TABLE company_employees (
employee_id INT PRIMARY KEY,
full_name VARCHAR(255) NOT NULL,
hire_date DATE,
salary INT,
department_id INT REFERENCES company_departments(department_id)
);
CREATE TABLE company_projects (
project_id INT PRIMARY KEY,
project_name VARCHAR(255),
deadline DATE,
priority_level INT
);
CREATE TABLE employee_projects (
assignment_id INT PRIMARY KEY,
employee_id INT REFERENCES company_employees(employee_id),
project_id INT REFERENCES company_projects(project_id),
role_assigned VARCHAR(100)
);
CREATE TABLE project_tasks (
task_id INT PRIMARY KEY,
project_id INT REFERENCES company_projects(project_id),
task_description TEXT,
estimated_hours INT,
status_flag VARCHAR(50)
);
INSERT INTO company_departments VALUES (1, 'Engineering', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO company_departments VALUES (2, 'Marketing', 250000.00, CURRENT_TIMESTAMP);
INSERT INTO company_employees VALUES (101, 'Alice Smith', '2020-01-15', 85000, 1);
INSERT INTO company_employees VALUES (102, 'Bob Jones', '2021-03-22', 75000, 1);
INSERT INTO company_projects VALUES (50, 'Cloud Migration', '2025-12-31', 1);
INSERT INTO company_projects VALUES (51, 'Web Portal', '2025-06-30', 2);
INSERT INTO employee_projects VALUES (1, 101, 50, 'Lead Architect');
INSERT INTO employee_projects VALUES (2, 102, 51, 'Developer');
INSERT INTO project_tasks VALUES (1001, 50, 'Setup VPC', 40, 'In Progress');
INSERT INTO project_tasks VALUES (1002, 51, 'Refactor UI', 120, 'Pending');
GRANT SELECT, INSERT, UPDATE ON company_departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON company_employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON company_projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employee_projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON company_departments TO team_lead;
GRANT SELECT ON company_employees TO team_lead;
GRANT SELECT, UPDATE ON project_tasks TO team_lead;
ALTER TABLE company_employees ADD COLUMN email_address VARCHAR(255);
ALTER TABLE company_employees ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE company_employees ADD COLUMN performance_rating INT;
ALTER TABLE company_employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE company_projects ADD COLUMN manager_id INT;
ALTER TABLE company_projects ADD COLUMN budget_limit INT;
ALTER TABLE company_projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE company_projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN priority_weight INT;
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN severity_score INT;
ALTER TABLE company_departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE company_departments ADD COLUMN division_head VARCHAR(255);
ALTER TABLE company_departments ADD COLUMN compliance_level INT;
ALTER TABLE company_departments ADD COLUMN parent_dept_id INT;
ALTER TABLE department_offices ADD COLUMN square_footage INT;
ALTER TABLE department_offices ADD COLUMN is_leased BOOLEAN;
ALTER TABLE department_offices ADD COLUMN max_occupancy INT;
ALTER TABLE department_offices ADD COLUMN has_parking BOOLEAN;
ALTER TABLE employee_projects ADD COLUMN start_date DATE;
ALTER TABLE employee_projects ADD COLUMN end_date DATE;
ALTER TABLE employee_projects ADD COLUMN utilization_percentage INT;
ALTER TABLE employee_projects ADD COLUMN performance_review_score INT;
UPDATE company_employees SET performance_rating = 5 WHERE employee_id = 101;
UPDATE company_employees SET performance_rating = 4 WHERE employee_id = 102;
UPDATE project_tasks SET severity_score = 10 WHERE task_id = 1001;
UPDATE project_tasks SET severity_score = 5 WHERE task_id = 1002;
UPDATE company_projects SET budget_limit = 100000 WHERE project_id = 50;
UPDATE company_projects SET budget_limit = 50000 WHERE project_id = 51;
UPDATE company_departments SET compliance_level = 1 WHERE department_id = 1;
UPDATE company_departments SET compliance_level = 2 WHERE department_id = 2;
INSERT INTO department_offices VALUES (1, 1, 'New York', 10, 5000, TRUE, 100, TRUE);
INSERT INTO department_offices VALUES (2, 2, 'London', 5, 3000, FALSE, 50, FALSE);