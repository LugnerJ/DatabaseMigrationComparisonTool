DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS project_data;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS analyst_user;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    budget_allocation NUMERIC(15, 2),
    location_code CHAR(5),
    manager_name VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary INTEGER,
    hire_date DATE,
    dept_id INTEGER,
    active_status BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);
CREATE TABLE project_data (
    project_id INTEGER PRIMARY KEY,
    project_title VARCHAR(255),
    start_date DATE,
    end_date DATE,
    complexity_level INTEGER,
    project_owner VARCHAR(255)
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER,
    project_id INTEGER,
    role_description TEXT,
    hours_allocated INTEGER,
    FOREIGN KEY (emp_id) REFERENCES employees(emp_id),
    FOREIGN KEY (project_id) REFERENCES project_data(project_id)
);
CREATE TABLE employee_performance (
    review_id INTEGER PRIMARY KEY,
    emp_id INTEGER,
    performance_score INTEGER,
    review_date DATE,
    reviewer_comments TEXT,
    FOREIGN KEY (emp_id) REFERENCES employees(emp_id)
);
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
INSERT INTO departments VALUES (1, 'Engineering', 500000.00, 'NYC01', 'Alice Smith', CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Sales', 250000.00, 'LAX02', 'Bob Jones', CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (3, 'Marketing', 150000.00, 'CHI03', 'Charlie Brown', CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (101, 'John', 'Doe', 'jdoe@example.com', 85000, '2020-01-15', 1, TRUE);
INSERT INTO employees VALUES (102, 'Jane', 'Roe', 'jroe@example.com', 95000, '2019-03-22', 1, TRUE);
INSERT INTO employees VALUES (103, 'Sam', 'Smith', 'ssmith@example.com', 60000, '2021-06-10', 2, TRUE);
INSERT INTO project_data VALUES (5001, 'Cloud Migration', '2023-01-01', '2023-12-31', 5, 'Alice Smith');
INSERT INTO project_data VALUES (5002, 'Data Warehouse', '2023-02-01', '2023-11-30', 4, 'Bob Jones');
INSERT INTO project_assignments VALUES (1001, 101, 5001, 'Lead Developer', 40);
INSERT INTO project_assignments VALUES (1002, 102, 5001, 'Architect', 40);
INSERT INTO project_assignments VALUES (1003, 103, 5002, 'Analyst', 20);
INSERT INTO employee_performance VALUES (9001, 101, 9, '2023-12-01', 'Exceeds expectations');
INSERT INTO employee_performance VALUES (9002, 102, 8, '2023-12-01', 'Meets expectations');
INSERT INTO employee_performance VALUES (9003, 103, 7, '2023-12-01', 'Good performance');
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON project_data TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_data TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_performance TO manager_user;
ALTER TABLE employees ADD COLUMN seniority_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_data ADD COLUMN budget_total NUMERIC(15, 2);
ALTER TABLE project_data ADD COLUMN status_flag VARCHAR(20);
ALTER TABLE employee_performance ADD COLUMN next_review_date DATE;
ALTER TABLE employee_performance ADD COLUMN supervisor_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
UPDATE employees SET seniority_level = 'Senior' WHERE salary > 80000;
UPDATE employees SET seniority_level = 'Junior' WHERE salary <= 80000;
UPDATE project_data SET budget_total = 100000.00 WHERE project_id = 5001;
UPDATE project_data SET budget_total = 50000.00 WHERE project_id = 5002;
UPDATE project_data SET status_flag = 'ACTIVE';
UPDATE departments SET internal_code = 'ENG-01' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'SAL-01' WHERE dept_id = 2;
UPDATE departments SET internal_code = 'MKT-01' WHERE dept_id = 3;
UPDATE employee_performance SET next_review_date = '2024-12-01';
UPDATE project_assignments SET start_date = '2023-01-01', end_date = '2023-12-31';
ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE project_data ALTER COLUMN project_title SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN role_description SET NOT NULL;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE employee_performance ALTER COLUMN performance_score SET NOT NULL;
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE project_data ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_assignments ADD COLUMN priority_rank INTEGER;
ALTER TABLE employee_performance ADD COLUMN bonus_amount NUMERIC(12, 2);
ALTER TABLE employees ADD COLUMN language_skill VARCHAR(50);
ALTER TABLE project_data ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN task_summary TEXT;
ALTER TABLE employee_performance ADD COLUMN review_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE project_data ADD COLUMN meeting_room VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN assigned_by VARCHAR(100);
ALTER TABLE employee_performance ADD COLUMN reviewer_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE project_data ADD COLUMN team_size INTEGER;
ALTER TABLE departments ADD COLUMN open_positions INTEGER;
ALTER TABLE project_assignments ADD COLUMN completion_percentage INTEGER;
ALTER TABLE employee_performance ADD COLUMN peer_feedback_required BOOLEAN;
ALTER TABLE employees ALTER COLUMN active_status SET DEFAULT TRUE;
ALTER TABLE project_data ALTER COLUMN team_size SET DEFAULT 0;
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE project_assignments ALTER COLUMN completion_percentage SET DEFAULT 0;
ALTER TABLE employee_performance ALTER COLUMN peer_feedback_required SET DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN probation_end_date DATE;
ALTER TABLE project_data ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE departments ADD COLUMN building_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN billable_hours BOOLEAN;
ALTER TABLE employee_performance ADD COLUMN career_path_notes TEXT;
ALTER TABLE employees ADD COLUMN entry_exit_code VARCHAR(20);
ALTER TABLE project_data ADD COLUMN tech_stack_primary VARCHAR(100);
ALTER TABLE departments ADD COLUMN work_from_home_policy VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN project_phase VARCHAR(50);
ALTER TABLE employee_performance ADD COLUMN potential_rating INTEGER;
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE project_data ADD COLUMN objective_statement TEXT;
ALTER TABLE departments ADD COLUMN parking_spot_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN deliverable_type VARCHAR(50);
ALTER TABLE employee_performance ADD COLUMN mentor_assigned VARCHAR(100);
ALTER TABLE employees ADD COLUMN health_insurance_id VARCHAR(50);
ALTER TABLE project_data ADD COLUMN documentation_link VARCHAR(255);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN dependency_id INTEGER;
ALTER TABLE employee_performance ADD COLUMN training_recommendation TEXT;