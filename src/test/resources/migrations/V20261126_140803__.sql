DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS auditor_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    internal_code VARCHAR(20) UNIQUE
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    status VARCHAR(20),
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE employee_details (
    employee_id INTEGER PRIMARY KEY REFERENCES employees(employee_id),
    address VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    emergency_contact_name VARCHAR(100),
    emergency_contact_phone VARCHAR(50),
    notes TEXT
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    department_id INTEGER REFERENCES departments(department_id),
    status VARCHAR(20)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(50),
    assigned_date DATE DEFAULT CURRENT_DATE,
    hours_allocated INTEGER
);

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_details TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_user;

GRANT SELECT ON departments TO auditor_user;
GRANT SELECT ON employees TO auditor_user;
GRANT SELECT ON employee_details TO auditor_user;
GRANT SELECT ON projects TO auditor_user;
GRANT SELECT ON project_tasks TO auditor_user;
GRANT SELECT ON project_assignments TO auditor_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, TRUE, 'ENG-001');
INSERT INTO departments VALUES (2, 'Human Resources', 'Building B', 150000.00, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, TRUE, 'HR-002');

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id, status) 
VALUES (101, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 85000, 1, 'Full-time');

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id, status) 
VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-03-10', 92000, 1, 'Full-time');

INSERT INTO employee_details (employee_id, address, city, postal_code, emergency_contact_name, emergency_contact_phone)
VALUES (101, '123 Maple St', 'New York', '10001', 'Alice Doe', '555-0101');

INSERT INTO projects (project_id, project_name, start_date, end_date, priority, department_id, status)
VALUES (50, 'System Upgrade', '2023-01-01', '2023-12-31', 2, 1, 'In Progress');

INSERT INTO project_tasks (task_id, project_id, title, description, assigned_to, due_date, is_completed, estimated_hours)
VALUES (1001, 50, 'Database Migration', 'Migrate old records to new schema', 101, '2023-06-30', FALSE, 40);

INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_name, hours_allocated)
VALUES (1, 50, 101, 'Lead Developer', 120);

ALTER TABLE departments ADD COLUMN internal_note TEXT;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN birth_date DATE;
ALTER TABLE departments ADD COLUMN head_of_department INTEGER;
ALTER TABLE employees ADD COLUMN office_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE employee_details ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE departments ADD COLUMN building_code VARCHAR(5);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE employee_details ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN security_clearance VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN qa_owner_id INTEGER;
ALTER TABLE employee_details ADD COLUMN emergency_email VARCHAR(100);
ALTER TABLE departments ADD COLUMN extension_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN work_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN primary_technology VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE employee_details ADD COLUMN spouse_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN remote_enabled BOOLEAN;
ALTER TABLE projects ADD COLUMN external_reference VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_blocker BOOLEAN;
ALTER TABLE employee_details ADD COLUMN hobbies TEXT;
ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN parking_spot_id VARCHAR(10);
ALTER TABLE projects ADD COLUMN documentation_link TEXT;
ALTER TABLE project_tasks ADD COLUMN severity_level INTEGER;
ALTER TABLE employee_details ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE departments ADD COLUMN audit_required BOOLEAN;
ALTER TABLE employees ADD COLUMN vacation_days_remaining INTEGER;
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN effort_actual INTEGER;
ALTER TABLE employee_details ADD COLUMN education_level VARCHAR(50);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN stakeholder_group VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN peer_review_required BOOLEAN;
ALTER TABLE employee_details ADD COLUMN referral_source VARCHAR(100);
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(50);
ALTER TABLE employees ADD COLUMN profile_picture_path VARCHAR(255);
ALTER TABLE projects ADD COLUMN governance_model VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN archived_status BOOLEAN;
ALTER TABLE employee_details ADD COLUMN years_experience INTEGER;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN personal_web_page VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN created_by_user_id INTEGER;
ALTER TABLE employee_details ADD COLUMN dietary_restrictions TEXT