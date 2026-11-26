DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS hr_admin;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned',
    priority INTEGER DEFAULT 1
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(100),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    deadline DATE
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_description TEXT,
    assigned_on DATE DEFAULT CURRENT_DATE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER hr_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO hr_admin;
GRANT SELECT, INSERT, UPDATE ON departments TO hr_admin;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'New York', 500000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Human Resources', 'London', 200000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'Marketing', 'Tokyo', 300000);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, job_title) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, 95000, 'Senior Engineer');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, job_title) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, 85000, 'Junior Engineer');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, job_title) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, 75000, 'HR Specialist');

INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority) VALUES (1, 'Cloud Migration', '2024-01-01', '2024-06-30', 'in-progress', 5);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority) VALUES (2, 'Internal Portal', '2024-02-01', '2024-08-30', 'planned', 3);

INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, actual_hours, deadline) VALUES (1001, 1, 'Infrastructure Setup', 40, 35, '2024-01-15');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, actual_hours, deadline) VALUES (1002, 1, 'Data Migration', 80, 0, '2024-03-01');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, actual_hours, deadline) VALUES (1003, 2, 'Design Phase', 20, 10, '2024-02-15');

INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_description) VALUES (5001, 101, 1, 'Lead Developer');
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_description) VALUES (5002, 102, 1, 'Backend Support');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN internal_phone_extension VARCHAR(10);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN access_level INTEGER DEFAULT 1;
ALTER TABLE employees ADD COLUMN office_building_code VARCHAR(5);
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN primary_language VARCHAR(20);

ALTER TABLE projects ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_sponsor VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(100);
ALTER TABLE projects ADD COLUMN security_compliance_required BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN infrastructure_requirements TEXT;
ALTER TABLE projects ADD COLUMN maintenance_period_months INTEGER;

ALTER TABLE departments ADD COLUMN regional_manager_id INTEGER;
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(50);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE departments ADD COLUMN building_number INTEGER;
ALTER TABLE departments ADD COLUMN total_desk_count INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN parking_zone_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN has_kitchen_facility BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN external_site_id INTEGER;
ALTER TABLE departments ADD COLUMN corporate_entity_code VARCHAR(10);

ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN task_category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN assigned_manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN required_skill_set TEXT;
ALTER TABLE project_tasks ADD COLUMN approval_date DATE;
ALTER TABLE project_tasks ADD COLUMN iteration_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN jira_ticket_reference VARCHAR(50);

ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN billable_hours BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN supervisor_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN internal_billing_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN leave_approved BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN equipment_issued_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN security_badge_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN remote_access_granted BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN task_list_scope TEXT;
ALTER TABLE project_assignments ADD COLUMN termination_notice_given BOOLEAN DEFAULT FALSE;