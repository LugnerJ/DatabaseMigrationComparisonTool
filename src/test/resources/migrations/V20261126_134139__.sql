DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    employee_role VARCHAR(50)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id),
    priority_level INTEGER
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    assignment_date DATE DEFAULT CURRENT_DATE,
    role_in_project VARCHAR(100),
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255),
    status VARCHAR(50),
    due_date TIMESTAMP WITH TIME ZONE,
    assigned_to INTEGER REFERENCES employees(id),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completion_percentage INTEGER
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO project_manager;

GRANT SELECT ON TABLE departments TO data_analyst;
GRANT SELECT ON TABLE employees TO data_analyst;
GRANT SELECT ON TABLE projects TO data_analyst;
GRANT SELECT ON TABLE project_members TO data_analyst;
GRANT SELECT ON TABLE project_tasks TO data_analyst;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO departments (name, budget) VALUES ('HR', 100000.00);
INSERT INTO departments (name, budget) VALUES ('Finance', 150000.00);
INSERT INTO departments (name, budget) VALUES ('Operations', 300000.00);

INSERT INTO employees (first_name, last_name, email, department_id, salary, employee_role) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000, 'Senior Developer');
INSERT INTO employees (first_name, last_name, email, department_id, salary, employee_role) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 85000, 'Developer');
INSERT INTO employees (first_name, last_name, email, department_id, salary, employee_role) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 75000, 'Marketing Specialist');
INSERT INTO employees (first_name, last_name, email, department_id, salary, employee_role) VALUES ('David', 'Davis', 'david@company.com', 3, 65000, 'HR Manager');
INSERT INTO employees (first_name, last_name, email, department_id, salary, employee_role) VALUES ('Eve', 'Evans', 'eve@company.com', 4, 90000, 'Accountant');

INSERT INTO projects (title, description, department_id, priority_level) VALUES ('Cloud Migration', 'Move all servers to AWS', 1, 1);
INSERT INTO projects (title, description, department_id, priority_level) VALUES ('Brand Refresh', 'New logo and color palette', 2, 2);
INSERT INTO projects (title, description, department_id, priority_level) VALUES ('Hiring Drive', 'Recruit 10 new engineers', 3, 3);
INSERT INTO projects (title, description, department_id, priority_level) VALUES ('Budget Audit', 'Internal financial review', 4, 1);
INSERT INTO projects (title, description, department_id, priority_level) VALUES ('Office Renovation', 'Update office furniture', 5, 4);

INSERT INTO project_tasks (project_id, task_name, status, assigned_to, estimated_hours) VALUES (1, 'Setup VPC', 'In Progress', 1, 20);
INSERT INTO project_tasks (project_id, task_name, status, assigned_to, estimated_hours) VALUES (1, 'Database Migration', 'Pending', 2, 40);
INSERT INTO project_tasks (project_id, task_name, status, assigned_to, estimated_hours) VALUES (2, 'Design Draft', 'Completed', 3, 10);
INSERT INTO project_tasks (project_id, task_name, status, assigned_to, estimated_hours) VALUES (3, 'Job Posting', 'Pending', 4, 5);
INSERT INTO project_tasks (project_id, task_name, status, assigned_to, estimated_hours) VALUES (4, 'Compile Reports', 'In Progress', 5, 30);
INSERT INTO project_tasks (project_id, task_name, status, assigned_to, estimated_hours) VALUES (1, 'Review Code', 'Pending', 1, 15);
INSERT INTO project_tasks (project_id, task_name, status, assigned_to, estimated_hours) VALUES (2, 'Review Draft', 'Pending', 3, 5);
INSERT INTO project_tasks (project_id, task_name, status, assigned_to, estimated_hours) VALUES (5, 'Ordering Tables', 'Pending', 5, 2);
INSERT INTO project_tasks (project_id, task_name, status, assigned_to, estimated_hours) VALUES (3, 'Schedule Interviews', 'Pending', 4, 20);
INSERT INTO project_tasks (project_id, task_name, status, assigned_to, estimated_hours) VALUES (4, 'Finalize Budget', 'Pending', 5, 10);

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(id);
ALTER TABLE project_tasks ADD COLUMN priority_value INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN note TEXT;
ALTER TABLE departments ADD COLUMN regional_office VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_work BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN audit_log_id INTEGER;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER REFERENCES employees(id);
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN task_category VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_international BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE departments ADD COLUMN location_city VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER REFERENCES employees(id);
ALTER TABLE project_tasks ADD COLUMN validation_required BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE projects ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN tag_category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN task_version INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN has_external_contractors BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN bank_account_iban VARCHAR(34);
ALTER TABLE projects ADD COLUMN project_phase VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN feedback_score INTEGER;
ALTER TABLE departments ADD COLUMN tax_id_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN is_funded BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN documentation_link TEXT;
ALTER TABLE departments ADD COLUMN main_warehouse_location VARCHAR(50);
ALTER TABLE employees ADD COLUMN has_security_clearance BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER REFERENCES employees(id);
ALTER TABLE departments ADD COLUMN inventory_count INTEGER;
ALTER TABLE employees ADD COLUMN vacation_days_left INTEGER DEFAULT 20;
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN is_recurring BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN peak_hours_start TIME;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE projects ADD COLUMN total_tasks_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN tag_list TEXT;
ALTER TABLE departments ADD COLUMN primary_system_id INTEGER;
ALTER TABLE employees ADD COLUMN skills_list TEXT;
ALTER TABLE projects ADD COLUMN creation_reason VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN is_urgent BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN facility_manager VARCHAR(100);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN archive_date DATE;
ALTER TABLE project_tasks ADD COLUMN attachment_path TEXT;
ALTER TABLE departments ADD COLUMN total_staff_count INTEGER;
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN stakeholders_list TEXT;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE departments ADD COLUMN office_access_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN has_company_car BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE project_tasks ADD COLUMN time_spent_total INTEGER;
ALTER TABLE departments ADD COLUMN average_salary_level NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER REFERENCES employees(id);
ALTER TABLE projects ADD COLUMN cost_center_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN visibility_setting VARCHAR(50)