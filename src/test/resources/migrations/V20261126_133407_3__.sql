DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    dept_name VARCHAR(100),
    location_code VARCHAR(10)
);

CREATE TABLE department_employees (
    emp_id INT REFERENCES employees(employee_id),
    dept_id INT REFERENCES departments(department_id),
    assigned_date DATE,
    PRIMARY KEY (emp_id, dept_id)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2)
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(255),
    priority INT,
    status VARCHAR(50)
);

CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    employee_id INT REFERENCES employees(employee_id),
    hours_allocated INT
);

INSERT INTO employees VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-01', 75000.00, TRUE);
INSERT INTO employees VALUES (2, 'Bob', 'Jones', 'bob@company.com', '2021-05-15', 82000.00, TRUE);
INSERT INTO employees VALUES (3, 'Charlie', 'Brown', 'charlie@company.com', '2022-03-10', 65000.00, TRUE);
INSERT INTO departments VALUES (101, 'Engineering', 'NYC');
INSERT INTO departments VALUES (102, 'Marketing', 'SF');
INSERT INTO projects VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 500000.00);
INSERT INTO project_tasks VALUES (1, 1, 'Infrastructure Setup', 1, 'In Progress');
INSERT INTO project_assignments VALUES (1, 1, 1, 40);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN department_code VARCHAR(5);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN performance_rating INT;
ALTER TABLE employees ADD COLUMN current_project_id INT;
ALTER TABLE employees ADD COLUMN last_login_time TIMESTAMP;
ALTER TABLE employees ADD COLUMN internal_rank INT;
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(10);
ALTER TABLE departments ADD COLUMN budget_center VARCHAR(20);
ALTER TABLE departments ADD COLUMN contact_person VARCHAR(100);
ALTER TABLE departments ADD COLUMN building_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE departments ADD COLUMN primary_software VARCHAR(50);
ALTER TABLE departments ADD COLUMN audit_required BOOLEAN;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(5);
ALTER TABLE departments ADD COLUMN max_headcount INT;
ALTER TABLE departments ADD COLUMN yearly_goal_text TEXT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN security_level INT;
ALTER TABLE projects ADD COLUMN estimated_hours INT;
ALTER TABLE projects ADD COLUMN lead_employee_id INT;
ALTER TABLE projects ADD COLUMN sub_contractor_count INT;
ALTER TABLE projects ADD COLUMN is_billable BOOLEAN;
ALTER TABLE projects ADD COLUMN phase_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE projects ADD COLUMN status_color_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN actual_hours_spent INT;
ALTER TABLE project_tasks ADD COLUMN blocker_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN resource_requirements TEXT;
ALTER TABLE project_tasks ADD COLUMN quality_score INT;
ALTER TABLE project_tasks ADD COLUMN last_update_user VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_rework_needed BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN task_category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN completion_percentage INT;
ALTER TABLE project_tasks ADD COLUMN automation_script_path TEXT;
ALTER TABLE project_assignments ADD COLUMN role_description VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN assignment_start_date DATE;
ALTER TABLE project_assignments ADD COLUMN assignment_end_date DATE;
ALTER TABLE project_assignments ADD COLUMN approved_by_manager_id INT;
ALTER TABLE project_assignments ADD COLUMN utilization_rate NUMERIC(5,2);
ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN specialized_tools_required TEXT;
ALTER TABLE project_assignments ADD COLUMN primary_skill_tag VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN training_needed BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN comments TEXT;