DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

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
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE
);

CREATE TABLE employee_details (
    detail_id INTEGER PRIMARY KEY,
    employee_id INTEGER UNIQUE REFERENCES employees(employee_id),
    social_security_number VARCHAR(20),
    emergency_contact_name VARCHAR(255),
    emergency_contact_phone VARCHAR(50),
    years_of_experience INTEGER
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE project_members (
    membership_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    priority_level INTEGER,
    assigned_to INTEGER REFERENCES employees(employee_id),
    completion_status VARCHAR(50)
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Human Resources', 'Building B', 150000.00, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (101, 'John', 'Doe', 'john.doe@company.com', 1, '2020-01-15');
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jane.smith@company.com', 1, '2021-03-22');
INSERT INTO employee_details VALUES (1, 101, '000-00-0001', 'Alice Doe', '555-0101', 5);
INSERT INTO projects VALUES (501, 'Cloud Migration', '2023-01-01', '2023-12-31', 1);
INSERT INTO project_members VALUES (1001, 501, 101, 'Lead Architect');
INSERT INTO project_tasks VALUES (9001, 501, 'Setup VPC', 1, 101, 'In Progress');
INSERT INTO project_tasks VALUES (9002, 501, 'Configure Database', 2, 102, 'Pending');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employee_details ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE employees ALTER COLUMN first_name SET DATA TYPE VARCHAR(150);
ALTER TABLE projects ALTER COLUMN project_name SET DATA TYPE VARCHAR(500);
ALTER TABLE project_tasks ALTER COLUMN task_name SET DATA TYPE VARCHAR(500);
ALTER TABLE departments ALTER COLUMN department_name SET DATA TYPE VARCHAR(300);
ALTER TABLE employees RENAME COLUMN middle_name TO middle_initial;
ALTER TABLE projects RENAME COLUMN project_name TO project_title;
ALTER TABLE departments RENAME COLUMN office_location TO campus_building;
ALTER TABLE project_tasks RENAME COLUMN priority_level TO urgency_score;
ALTER TABLE employee_details RENAME COLUMN social_security_number TO tax_id;
ALTER TABLE employees DROP COLUMN active;
ALTER TABLE departments DROP COLUMN internal_code;
ALTER TABLE projects DROP COLUMN is_confidential;
ALTER TABLE employee_details DROP COLUMN certification_level;
ALTER TABLE project_tasks DROP COLUMN estimated_hours;
ALTER TABLE employees RENAME TO staff_members;
ALTER TABLE staff_members RENAME TO employees;
ALTER TABLE employees RENAME COLUMN middle_initial TO m_init;
ALTER TABLE employees RENAME COLUMN m_init TO middle_name;
ALTER TABLE employees DROP COLUMN middle_name;
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE employees ALTER COLUMN email SET DEFAULT 'not@provided.com';
ALTER TABLE projects ALTER COLUMN start_date SET DEFAULT CURRENT_DATE;
ALTER TABLE project_tasks ALTER COLUMN completion_status SET DEFAULT 'Pending';
ALTER TABLE departments ALTER COLUMN budget SET DEFAULT 0.00;
ALTER TABLE employees ALTER COLUMN hire_date SET DEFAULT CURRENT_DATE;
ALTER TABLE project_tasks ADD COLUMN deadline_date DATE;
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE project_members ADD COLUMN joined_date DATE DEFAULT CURRENT_DATE;
ALTER TABLE employee_details ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE departments ALTER COLUMN department_name TYPE VARCHAR(255);
ALTER TABLE projects ALTER COLUMN funding_source TYPE VARCHAR(255);
ALTER TABLE project_members ADD COLUMN assigned_role_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN salary_grade INTEGER;
ALTER TABLE employee_details ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE employee_details ADD COLUMN city VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN status VARCHAR(50);
ALTER TABLE projects RENAME COLUMN status TO project_status;
ALTER TABLE departments ADD COLUMN regional_office VARCHAR(100);
ALTER TABLE employees ADD COLUMN access_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN archieved BOOLEAN DEFAULT FALSE;
ALTER TABLE projects RENAME COLUMN archieved TO archived;
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employee_details ADD COLUMN emergency_email VARCHAR(255);
ALTER TABLE project_members ADD COLUMN is_primary_contact BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN creation_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ADD COLUMN head_office_id INTEGER;
ALTER TABLE employees ADD COLUMN employee_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN labels VARCHAR(255);
ALTER TABLE employee_details ADD COLUMN previous_employer VARCHAR(255);
ALTER TABLE project_members ADD COLUMN work_load_percentage INTEGER;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(100);
ALTER TABLE departments ADD COLUMN tax_id_number VARCHAR(50)