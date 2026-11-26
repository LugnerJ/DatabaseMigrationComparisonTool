DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_allocation DECIMAL(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    salary DECIMAL(12, 2),
    job_title VARCHAR(100),
    dept_id INTEGER REFERENCES departments(department_id),
    status VARCHAR(50),
    performance_rating INTEGER,
    last_login TIMESTAMP
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id),
    priority_level INTEGER,
    budget DECIMAL(15, 2),
    description TEXT,
    tags VARCHAR(500)
);

CREATE TABLE project_members (
    membership_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    assigned_role VARCHAR(100),
    allocation_percentage INTEGER,
    joining_date DATE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    due_date DATE,
    assigned_to INTEGER REFERENCES employees(employee_id),
    status VARCHAR(50),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    priority VARCHAR(50)
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager_user;

GRANT SELECT ON departments TO data_analyst_user;
GRANT SELECT ON employees TO data_analyst_user;
GRANT SELECT ON projects TO data_analyst_user;
GRANT SELECT ON project_tasks TO data_analyst_user;

INSERT INTO departments (department_id, department_name, office_location, budget_allocation) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_id, department_name, office_location, budget_allocation) VALUES (2, 'Marketing', 'Building B', 250000.00);

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, job_title, dept_id) VALUES (101, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 95000.00, 'Lead Dev', 1);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, job_title, dept_id) VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 88000.00, 'Manager', 2);

INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, priority_level, budget) VALUES (1, 'Infrastructure Upgrade', '2023-01-01', '2023-12-31', 101, 1, 100000.00);
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, priority_level, budget) VALUES (2, 'New Web Portal', '2023-06-01', '2024-06-01', 101, 2, 75000.00);

INSERT INTO project_members (membership_id, project_id, employee_id, assigned_role, allocation_percentage, joining_date) VALUES (1, 1, 101, 'Lead', 100, '2023-01-01');
INSERT INTO project_members (membership_id, project_id, employee_id, assigned_role, allocation_percentage, joining_date) VALUES (2, 2, 102, 'Coordinator', 50, '2023-06-01');

INSERT INTO project_tasks (task_id, project_id, task_name, due_date, assigned_to, status, estimated_hours) VALUES (1, 1, 'Server Migrations', '2023-05-01', 101, 'In Progress', 40);
INSERT INTO project_tasks (task_id, project_id, task_name, due_date, assigned_to, status, estimated_hours) VALUES (2, 2, 'UI Design', '2023-09-01', 102, 'Pending', 80);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN progress_pct INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE employees ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN region_code VARCHAR(5);
ALTER TABLE project_members ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE departments ADD COLUMN head_of_department VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE employees ADD COLUMN remote_work BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN audit_trail TEXT;
ALTER TABLE departments ADD COLUMN region_office VARCHAR(100);
ALTER TABLE project_members ADD COLUMN skill_set TEXT;
ALTER TABLE project_tasks ADD COLUMN is_critical BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_members ADD COLUMN overtime_eligible BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE projects ADD COLUMN sponsor VARCHAR(255);
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(50);
ALTER TABLE project_members ADD COLUMN manager_approval BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN completion_notes TEXT;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN project_lead_notes TEXT;
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE project_members ADD COLUMN access_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN automated_testing BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN status_log TEXT;
ALTER TABLE departments ADD COLUMN facility_manager VARCHAR(100);
ALTER TABLE project_members ADD COLUMN temporary_access BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN rollback_plan TEXT;
ALTER TABLE employees ADD COLUMN work_station_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN quarterly_review_passed BOOLEAN;
ALTER TABLE departments ADD COLUMN ventilation_code VARCHAR(10);
ALTER TABLE project_members ADD COLUMN project_history TEXT;
ALTER TABLE project_tasks ADD COLUMN maintenance_window VARCHAR(100);
ALTER TABLE employees ADD COLUMN language_spoken VARCHAR(100);
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN security_clearance_required VARCHAR(50);
ALTER TABLE project_members ADD COLUMN previous_projects_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN final_verdict VARCHAR(50);
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE projects ADD COLUMN financial_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN total_desk_capacity INTEGER;
ALTER TABLE project_members ADD COLUMN feedback_score DECIMAL(3, 2);
ALTER TABLE project_tasks ADD COLUMN task_dependency_id INTEGER;
ALTER TABLE employees ADD COLUMN hobby_list TEXT;
ALTER TABLE projects ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE departments ADD COLUMN parking_spot_quota INTEGER;
ALTER TABLE project_members ADD COLUMN availability_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN workflow_stage VARCHAR(50);
ALTER TABLE employees ADD COLUMN dietary_restriction VARCHAR(255);
ALTER TABLE projects ADD COLUMN risk_rating VARCHAR(20);
ALTER TABLE departments ADD COLUMN primary_software_stack TEXT;
ALTER TABLE project_members ADD COLUMN work_hours_preference VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN verification_code VARCHAR(50)