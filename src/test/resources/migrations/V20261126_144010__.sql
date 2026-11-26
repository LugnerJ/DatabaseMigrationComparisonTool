DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE project_members (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    assigned_at DATE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    hours_allocated INTEGER
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;

INSERT INTO departments (department_id, department_name, office_location, budget) VALUES (1, 'Engineering', 'Building A', 500000);
INSERT INTO departments (department_id, department_name, office_location, budget) VALUES (2, 'Marketing', 'Building B', 250000);
INSERT INTO departments (department_id, department_name, office_location, budget) VALUES (3, 'HR', 'Building C', 100000);

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, salary, job_title) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 1, 85000, 'Senior Developer');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, salary, job_title) VALUES (2, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 1, 95000, 'Team Lead');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, salary, job_title) VALUES (3, 'Alice', 'Brown', 'alice.brown@corp.com', '2019-06-10', 2, 70000, 'Specialist');

INSERT INTO projects (project_id, project_name, start_date, end_date, status, department_id) VALUES (101, 'Cloud Migration', '2023-01-01', '2023-12-31', 'In Progress', 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, department_id) VALUES (102, 'Brand Refresh', '2023-06-01', '2023-09-01', 'Planning', 2);

INSERT INTO project_members (project_id, employee_id, role, assigned_at) VALUES (101, 1, 'DevOps', '2023-01-05');
INSERT INTO project_members (project_id, employee_id, role, assigned_at) VALUES (101, 2, 'Lead', '2023-01-05');
INSERT INTO project_members (project_id, employee_id, role, assigned_at) VALUES (102, 3, 'Marketing Lead', '2023-06-05');

INSERT INTO project_tasks (task_id, project_id, task_description, priority, deadline, is_completed) VALUES (1001, 101, 'Database Schema Setup', 1, '2023-02-01 17:00:00', TRUE);
INSERT INTO project_tasks (task_id, project_id, task_description, priority, deadline, is_completed) VALUES (1002, 101, 'Load Balancer Config', 2, '2023-03-01 17:00:00', FALSE);
INSERT INTO project_tasks (task_id, project_id, task_description, priority, deadline, is_completed) VALUES (1003, 102, 'Asset Creation', 1, '2023-07-01 17:00:00', FALSE);

INSERT INTO project_assignments (task_id, employee_id, hours_allocated) VALUES (1001, 1, 40);
INSERT INTO project_assignments (task_id, employee_id, hours_allocated) VALUES (1002, 2, 20);
INSERT INTO project_assignments (task_id, employee_id, hours_allocated) VALUES (1003, 3, 60);

ALTER TABLE employees ALTER COLUMN salary TYPE NUMERIC(15, 2);
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20) DEFAULT 'Normal';
ALTER TABLE departments ADD COLUMN contact_person VARCHAR(100) DEFAULT 'Not Assigned';
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20) DEFAULT 'N/A';
ALTER TABLE project_assignments ADD COLUMN completion_date DATE;
ALTER TABLE project_members ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Not Started';
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE project_members ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE projects ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN approved_by_manager BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN clearance_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN risk_score INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN severity_level VARCHAR(10);
ALTER TABLE project_members ADD COLUMN supervisor_id INTEGER;
ALTER TABLE projects ADD COLUMN external_reference_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN resource_type VARCHAR(20);
ALTER TABLE project_members ADD COLUMN performance_rating INTEGER;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE employees ADD COLUMN education_level VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_assignments ADD COLUMN cost_code VARCHAR(50);
ALTER TABLE project_members ADD COLUMN previous_role VARCHAR(100);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN error_log TEXT;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE departments ADD COLUMN has_parking BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN override_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN remote_work_status BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN visibility_setting VARCHAR(20);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN allocation_date DATE;
ALTER TABLE project_members ADD COLUMN probation_period_end DATE;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN retry_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN dietary_restriction VARCHAR(255);
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN project_phase VARCHAR(50);
ALTER TABLE project_members ADD COLUMN skill_set VARCHAR(255);
ALTER TABLE projects ADD COLUMN milestone_date DATE;
ALTER TABLE project_tasks ADD COLUMN validation_status VARCHAR(20) DEFAULT 'Pending';
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN revenue_contribution NUMERIC(15, 2);
ALTER TABLE project_assignments ADD COLUMN worker_type VARCHAR(20);
ALTER TABLE project_members ADD COLUMN bonus_percentage NUMERIC(5, 2);
ALTER TABLE projects ADD COLUMN quality_score NUMERIC(5, 2);
ALTER TABLE project_tasks ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN language_proficiency VARCHAR(255);
ALTER TABLE departments ADD COLUMN website_url VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN shift_type VARCHAR(20);
ALTER TABLE project_members ADD COLUMN certification_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN stakeholder_group VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN workflow_id INTEGER;
ALTER TABLE employees ADD COLUMN driving_license VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_mail_stop VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE project_members ADD COLUMN retirement_plan_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN milestone_id INTEGER;
ALTER TABLE employees ADD COLUMN home_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN primary_system VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN access_key VARCHAR(100);
ALTER TABLE project_members ADD COLUMN training_required BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_score NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE departments ADD COLUMN head_of_department VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN task_category VARCHAR(50);
ALTER TABLE project_members ADD COLUMN vacation_days_remaining INTEGER;
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN hardware_requirements TEXT;
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN priority_weight INTEGER DEFAULT 1;
ALTER TABLE project_members ADD COLUMN project_entry_date DATE;
ALTER TABLE projects ADD COLUMN complexity_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN execution_environment VARCHAR(50);
ALTER TABLE employees ADD COLUMN union_member BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN primary_currency VARCHAR(5);
ALTER TABLE project_assignments ADD COLUMN approval_date TIMESTAMP;
ALTER TABLE project_members ADD COLUMN access_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN success_metric VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN testing_required BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN business_unit VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN assignment_status VARCHAR(20);
ALTER TABLE project_members ADD COLUMN team_lead_id INTEGER;
ALTER TABLE projects ADD COLUMN legacy_system_id VARCHAR(50)