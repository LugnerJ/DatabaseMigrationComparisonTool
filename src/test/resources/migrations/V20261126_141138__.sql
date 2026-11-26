DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS analyst_user;

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100),
    location VARCHAR(100),
    manager_id INT,
    FOREIGN KEY (manager_id) REFERENCES employees(employee_id)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    dept_id INT,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT,
    task_description TEXT,
    priority INT,
    assigned_to INT,
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (assigned_to) REFERENCES employees(employee_id)
);

CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    employee_id INT,
    project_id INT,
    role_description TEXT,
    assignment_date TIMESTAMP,
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id),
    FOREIGN KEY (project_id) REFERENCES projects(project_id)
);

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON employees TO service_app;
GRANT SELECT, INSERT, UPDATE ON departments TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO service_app;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'John', 'Doe', 'john.doe@example.com', '2020-01-15', 75000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (2, 'Jane', 'Smith', 'jane.smith@example.com', '2019-03-22', 82000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (3, 'Alice', 'Brown', 'alice.brown@example.com', '2021-06-10', 68000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (4, 'Bob', 'Davis', 'bob.davis@example.com', '2018-11-05', 90000.00);

INSERT INTO departments (dept_id, dept_name, location, manager_id) VALUES (101, 'Engineering', 'Building A', 2);
INSERT INTO departments (dept_id, dept_name, location, manager_id) VALUES (102, 'Marketing', 'Building B', 4);

INSERT INTO projects (project_id, project_name, start_date, end_date, budget, dept_id) VALUES (1001, 'Cloud Migration', '2023-01-01', '2023-12-31', 500000.00, 101);
INSERT INTO projects (project_id, project_name, start_date, end_date, budget, dept_id) VALUES (1002, 'Brand Redesign', '2023-02-01', '2023-08-01', 150000.00, 102);

INSERT INTO project_tasks (task_id, project_id, task_description, priority, assigned_to) VALUES (5001, 1001, 'Setup AWS environment', 1, 1);
INSERT INTO project_tasks (task_id, project_id, task_description, priority, assigned_to) VALUES (5002, 1001, 'Migrate database', 2, 3);
INSERT INTO project_tasks (task_id, project_id, task_description, priority, assigned_to) VALUES (5003, 1002, 'Design new logo', 1, 2);

INSERT INTO project_assignments (assignment_id, employee_id, project_id, role_description, assignment_date) VALUES (10001, 1, 1001, 'Lead Developer', '2023-01-05 09:00:00');
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role_description, assignment_date) VALUES (10002, 3, 1001, 'Database Admin', '2023-01-06 10:00:00');
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role_description, assignment_date) VALUES (10003, 2, 1002, 'Project Manager', '2023-02-05 11:00:00');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN country VARCHAR(100);
ALTER TABLE employees ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN gender CHAR(1);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN status VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_level INT;
ALTER TABLE projects ADD COLUMN project_lead INT;
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE projects ADD COLUMN delivery_date DATE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN last_audit_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN total_hours_allocated INT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE project_tasks ADD COLUMN actual_hours INT;
ALTER TABLE project_tasks ADD COLUMN status_update TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE project_tasks ADD COLUMN complexity_score INT;
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN review_comments TEXT;
ALTER TABLE project_tasks ADD COLUMN verified_by INT;
ALTER TABLE project_tasks ADD COLUMN milestone_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN last_status_change TIMESTAMP;
ALTER TABLE departments ADD COLUMN budget_allocation NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN total_headcount INT;
ALTER TABLE departments ADD COLUMN office_floor INT;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE departments ADD COLUMN department_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN foundation_date DATE;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN internal_website_url VARCHAR(500);
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN assignment_status VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN skill_level INT;
ALTER TABLE project_assignments ADD COLUMN approval_id INT;
ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN assigned_manager INT;
ALTER TABLE project_assignments ADD COLUMN feedback_score INT;
ALTER TABLE project_assignments ADD COLUMN team_role_alias VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN is_remote BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN shift_pattern VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN security_clearance_level INT;
ALTER TABLE project_assignments ADD COLUMN verification_code VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN performance_metric_id INT;
ALTER TABLE project_assignments ADD COLUMN task_scope_description TEXT;
ALTER TABLE project_assignments ADD COLUMN resource_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN capacity_percentage INT;
ALTER TABLE project_assignments ADD COLUMN availability_start_date DATE;
ALTER TABLE project_assignments ADD COLUMN availability_end_date DATE;
ALTER TABLE project_assignments ADD COLUMN equipment_required BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN software_licenses_needed TEXT;
ALTER TABLE project_assignments ADD COLUMN training_required_flag BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN onboarding_completed BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN supervisor_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN project_phase VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN reporting_line_manager_id INT;
ALTER TABLE project_assignments ADD COLUMN last_performance_review_date DATE;
ALTER TABLE project_assignments ADD COLUMN promotion_eligibility_date DATE;
ALTER TABLE project_assignments ADD COLUMN target_bonus_percentage NUMERIC(5, 2)