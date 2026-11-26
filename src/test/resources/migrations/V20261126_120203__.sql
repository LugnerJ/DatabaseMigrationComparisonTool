DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS junior_dev;

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INT,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    CONSTRAINT fk_department FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    budget_allocated NUMERIC(15, 2),
    priority_level INT
);

CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    employee_id INT,
    project_id INT,
    role_name VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_employee FOREIGN KEY (employee_id) REFERENCES employees(employee_id),
    CONSTRAINT fk_project FOREIGN KEY (project_id) REFERENCES projects(project_id)
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT,
    task_description TEXT,
    assigned_employee_id INT,
    due_date DATE,
    status VARCHAR(50),
    complexity_score INT,
    CONSTRAINT fk_project_task FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_employee_task FOREIGN KEY (assigned_employee_id) REFERENCES employees(employee_id)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO junior_dev;
GRANT SELECT ON employees TO junior_dev;
GRANT SELECT ON projects TO junior_dev;
GRANT SELECT ON project_tasks TO junior_dev;

INSERT INTO departments (department_id, department_name, budget) VALUES (1, 'Engineering', 500000.00);
INSERT INTO departments (department_id, department_name, budget) VALUES (2, 'Design', 250000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, 95000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, 85000.00);
INSERT INTO projects (project_id, project_name, start_date, budget_allocated, priority_level) VALUES (500, 'Cloud Migration', '2023-01-01', 100000.00, 1);
INSERT INTO projects (project_id, project_name, start_date, budget_allocated, priority_level) VALUES (501, 'Interface Redesign', '2023-02-15', 50000.00, 2);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_employee_id, due_date, status, complexity_score) VALUES (1000, 500, 'Setup VPC', 101, '2023-03-01', 'In Progress', 5);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_employee_id, due_date, status, complexity_score) VALUES (1001, 500, 'Configure IAM', 102, '2023-03-15', 'Pending', 3);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_employee_id, due_date, status, complexity_score) VALUES (1002, 501, 'User Research', 101, '2023-04-01', 'Pending', 8);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_lead_id INT;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE project_tasks ADD COLUMN actual_hours INT;
ALTER TABLE departments ADD COLUMN office_location VARCHAR(200);
ALTER TABLE departments ADD COLUMN head_of_dept INT;
ALTER TABLE project_members ADD COLUMN hours_per_week INT;
ALTER TABLE project_members ADD COLUMN is_manager BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN last_reviewed_by INT;
ALTER TABLE project_tasks ADD COLUMN quality_rating INT;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN parent_dept_id INT;
ALTER TABLE project_members ADD COLUMN vacation_days_used INT;
ALTER TABLE project_members ADD COLUMN skill_level INT;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN region VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE departments ADD COLUMN building_id INT;
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE project_members ADD COLUMN team_name VARCHAR(100);
ALTER TABLE project_members ADD COLUMN security_clearance_level INT;
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN tax_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN delivery_phase VARCHAR(50);
ALTER TABLE projects ADD COLUMN sustainability_score INT;
ALTER TABLE project_tasks ADD COLUMN deployment_env VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN auto_test_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(100);
ALTER TABLE departments ADD COLUMN requires_badge BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE project_members ADD COLUMN remote_work_status BOOLEAN DEFAULT TRUE;