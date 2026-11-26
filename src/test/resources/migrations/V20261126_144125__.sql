DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS user_audit_logs;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone_number VARCHAR(20),
    hire_date DATE NOT NULL,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    manager_id INTEGER REFERENCES employees(employee_id),
    priority_level INTEGER
);

CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(100),
    target_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    comments TEXT
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    milestone_id INTEGER REFERENCES project_milestones(milestone_id),
    task_description VARCHAR(500),
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    priority_code CHAR(1)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(100),
    allocation_percentage INTEGER,
    start_date DATE,
    end_date DATE
);

CREATE TABLE user_audit_logs (
    log_id SERIAL PRIMARY KEY,
    username VARCHAR(50),
    action_performed VARCHAR(100),
    execution_time TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    table_affected VARCHAR(50),
    record_id INTEGER
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;

INSERT INTO departments (department_id, department_name, office_location) VALUES (1, 'Engineering', 'Building A');
INSERT INTO departments (department_id, department_name, office_location) VALUES (2, 'Marketing', 'Building B');
INSERT INTO departments (department_id, department_name, office_location) VALUES (3, 'Human Resources', 'Building C');
INSERT INTO departments (department_id, department_name, office_location) VALUES (4, 'Sales', 'Building D');
INSERT INTO departments (department_id, department_name, office_location) VALUES (5, 'Research', 'Building E');

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, job_title) 
VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-01', 1, 'Senior Engineer');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, job_title) 
VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-02-15', 1, 'Junior Engineer');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, job_title) 
VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', '2019-05-20', 2, 'Marketing Lead');

INSERT INTO projects (project_id, project_name, status, manager_id) VALUES (1001, 'Cloud Migration', 'In Progress', 101);
INSERT INTO projects (project_id, project_name, status, manager_id) VALUES (1002, 'Brand Refresh', 'Planning', 103);
INSERT INTO projects (project_id, project_name, status, manager_id) VALUES (1003, 'Internal Tools', 'Active', 101);

INSERT INTO project_milestones (milestone_id, project_id, milestone_name, target_date) VALUES (5001, 1001, 'Phase 1', '2024-06-01');
INSERT INTO project_milestones (milestone_id, project_id, milestone_name, target_date) VALUES (5002, 1001, 'Phase 2', '2024-09-01');

INSERT INTO project_tasks (task_id, milestone_id, task_description, assigned_to, priority_code) VALUES (9001, 5001, 'Review Architecture', 101, 'H');
INSERT INTO project_tasks (task_id, milestone_id, task_description, assigned_to, priority_code) VALUES (9002, 5001, 'Prepare Environment', 102, 'M');

INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description) VALUES (7001, 1001, 101, 'Project Lead');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description) VALUES (7002, 1001, 102, 'Backend Developer');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(11);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12,2);
ALTER TABLE project_tasks ADD COLUMN status_label VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN is_primary_role BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN complexity_score INTEGER;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_reference VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN weight_factor NUMERIC(3,2);
ALTER TABLE project_tasks ADD COLUMN blocker_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN quality_assurance_check BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE projects ADD COLUMN regulatory_compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE projects ADD COLUMN external_partner_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE project_tasks ADD COLUMN automation_script_path VARCHAR(255);