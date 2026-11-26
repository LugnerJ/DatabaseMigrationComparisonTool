DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS staff_role;
DROP ROLE IF EXISTS reporting_user;
CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employee_departments (
    employee_id INT REFERENCES employees(employee_id),
    department_id INT REFERENCES departments(department_id),
    assignment_date DATE,
    PRIMARY KEY (employee_id, department_id)
);
CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    deadline DATE,
    priority_level INT
);
CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INT REFERENCES employees(employee_id),
    due_date DATE,
    status VARCHAR(20)
);
INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'HR', 'Building B', 100000.00, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (101, 'John', 'Doe', 'john@example.com', '2020-01-15', 75000.00, TRUE);
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jane@example.com', '2021-03-22', 82000.00, TRUE);
INSERT INTO projects VALUES (50, 'Cloud Migration', '2023-01-01', '2023-12-31', 1);
INSERT INTO project_tasks VALUES (1001, 50, 'Setup Server', 101, '2023-02-01', 'Completed');
CREATE ROLE manager_role;
CREATE ROLE staff_role;
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO reporting_user;
GRANT SELECT ON employees TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON project_tasks TO reporting_user;
ALTER TABLE departments ADD COLUMN description VARCHAR(255);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN head_of_department INT;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN manager_id INT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE project_tasks ADD COLUMN actual_hours INT;
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE departments ADD COLUMN active_status BOOLEAN;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN skills TEXT;
ALTER TABLE employees ADD COLUMN performance_rating INT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(150);
ALTER TABLE projects ADD COLUMN project_manager_email VARCHAR(100);
ALTER TABLE projects ADD COLUMN tags VARCHAR(200);
ALTER TABLE project_tasks ADD COLUMN difficulty_score INT;
ALTER TABLE project_tasks ADD COLUMN tech_stack VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE departments ADD COLUMN last_audit_date DATE;
ALTER TABLE departments ADD COLUMN audit_by VARCHAR(50);
ALTER TABLE departments ADD COLUMN compliance_flag BOOLEAN;
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE employees ADD COLUMN education_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE projects ADD COLUMN stakeholder_info TEXT;
ALTER TABLE projects ADD COLUMN project_vision TEXT;
ALTER TABLE project_tasks ADD COLUMN milestone_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE project_tasks ADD COLUMN comments TEXT;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN total_employees INT;
ALTER TABLE departments ADD COLUMN equipment_inventory TEXT;
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE employees ADD COLUMN office_desk_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN primary_language VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN feedback_summary TEXT;
ALTER TABLE project_tasks ADD COLUMN approval_date DATE;
ALTER TABLE project_tasks ADD COLUMN approved_by VARCHAR(50);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN business_unit VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE employees ADD COLUMN manager_id INT;
ALTER TABLE employees ADD COLUMN last_login_date TIMESTAMP;
ALTER TABLE employees ADD COLUMN badge_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN repository_link VARCHAR(255);
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sprint_number INT;
ALTER TABLE project_tasks ADD COLUMN epic_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN blocker_status BOOLEAN;