DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    department_code VARCHAR(10) UNIQUE NOT NULL,
    department_name VARCHAR(100) NOT NULL,
    location_city VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_profiles (
    id SERIAL PRIMARY KEY,
    employee_id UUID DEFAULT gen_random_uuid(),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(id),
    hire_date DATE NOT NULL,
    salary_level INTEGER,
    remote_eligible BOOLEAN DEFAULT FALSE,
    years_of_service INTEGER DEFAULT 0
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_title VARCHAR(200) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employee_profiles(id),
    priority_rank INTEGER,
    status_code VARCHAR(20)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_description TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    assigned_to INTEGER REFERENCES employee_profiles(id)
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employee_profiles(id),
    role_description TEXT,
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    allocation_percentage INTEGER
);

ALTER TABLE employee_profiles ADD COLUMN internal_notes TEXT;
ALTER TABLE employee_profiles ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employee_profiles ADD COLUMN home_phone VARCHAR(20);
ALTER TABLE employee_profiles ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE employee_profiles ADD COLUMN office_floor INTEGER;
ALTER TABLE employee_profiles ADD COLUMN access_key VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN security_clearance_required BOOLEAN;
ALTER TABLE projects ADD COLUMN last_audit_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN storage_bucket_url TEXT;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_profiles TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_user;
GRANT SELECT ON departments TO reporting_user;
GRANT SELECT ON employee_profiles TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON project_tasks TO reporting_user;
GRANT SELECT ON project_assignments TO reporting_user;

INSERT INTO departments (department_code, department_name, location_city) VALUES ('ENG', 'Engineering', 'San Francisco');
INSERT INTO departments (department_code, department_name, location_city) VALUES ('HR', 'Human Resources', 'New York');
INSERT INTO departments (department_code, department_name, location_city) VALUES ('MKT', 'Marketing', 'Chicago');
INSERT INTO departments (department_code, department_name, location_city) VALUES ('SLS', 'Sales', 'Austin');
INSERT INTO departments (department_code, department_name, location_city) VALUES ('OPS', 'Operations', 'Seattle');
INSERT INTO departments (department_code, department_name, location_city) VALUES ('FIN', 'Finance', 'Boston');
INSERT INTO departments (department_code, department_name, location_city) VALUES ('RND', 'Research', 'Palo Alto');
INSERT INTO departments (department_code, department_name, location_city) VALUES ('IT', 'Information Tech', 'Denver');
INSERT INTO departments (department_code, department_name, location_city) VALUES ('LEG', 'Legal', 'Washington');
INSERT INTO departments (department_code, department_name, location_city) VALUES ('PRD', 'Product', 'Austin');

INSERT INTO employee_profiles (first_name, last_name, email, dept_id, hire_date) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15');
INSERT INTO employee_profiles (first_name, last_name, email, dept_id, hire_date) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 2, '2019-03-22');
INSERT INTO employee_profiles (first_name, last_name, email, dept_id, hire_date) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', 3, '2021-06-01');
INSERT INTO employee_profiles (first_name, last_name, email, dept_id, hire_date) VALUES ('Bob', 'Wilson', 'bob.wilson@corp.com', 4, '2018-11-12');
INSERT INTO employee_profiles (first_name, last_name, email, dept_id, hire_date) VALUES ('Charlie', 'Davis', 'charlie.davis@corp.com', 5, '2022-02-28');
INSERT INTO employee_profiles (first_name, last_name, email, dept_id, hire_date) VALUES ('Diana', 'Evans', 'diana.evans@corp.com', 1, '2020-09-10');
INSERT INTO employee_profiles (first_name, last_name, email, dept_id, hire_date) VALUES ('Evan', 'Foster', 'evan.foster@corp.com', 6, '2017-05-20');
INSERT INTO employee_profiles (first_name, last_name, email, dept_id, hire_date) VALUES ('Fiona', 'Green', 'fiona.green@corp.com', 8, '2021-12-05');
INSERT INTO employee_profiles (first_name, last_name, email, dept_id, hire_date) VALUES ('George', 'Harris', 'george.harris@corp.com', 10, '2023-01-18');
INSERT INTO employee_profiles (first_name, last_name, email, dept_id, hire_date) VALUES ('Hannah', 'Ives', 'hannah.ives@corp.com', 7, '2016-08-30');

INSERT INTO projects (project_title, budget, status_code) VALUES ('Alpha Migration', 50000.00, 'OPEN');
INSERT INTO projects (project_title, budget, status_code) VALUES ('Beta Integration', 75000.00, 'IN_PROGRESS');
INSERT INTO projects (project_title, budget, status_code) VALUES ('Gamma Research', 120000.00, 'PLANNING');
INSERT INTO projects (project_title, budget, status_code) VALUES ('Delta Infrastructure', 95000.00, 'OPEN');
INSERT INTO projects (project_title, budget, status_code) VALUES ('Epsilon Analytics', 45000.00, 'CLOSED');
INSERT INTO projects (project_title, budget, status_code) VALUES ('Zeta Cloud', 200000.00, 'IN_PROGRESS');
INSERT INTO projects (project_title, budget, status_code) VALUES ('Eta Marketing', 30000.00, 'OPEN');
INSERT INTO projects (project_title, budget, status_code) VALUES ('Theta Security', 85000.00, 'PLANNING');
INSERT INTO projects (project_title, budget, status_code) VALUES ('Iota Finance', 55000.00, 'IN_PROGRESS');
INSERT INTO projects (project_title, budget, status_code) VALUES ('Kappa Service', 65000.00, 'OPEN');

INSERT INTO project_tasks (project_id, task_description, estimated_hours) VALUES (1, 'Initial Setup', 40);
INSERT INTO project_tasks (project_id, task_description, estimated_hours) VALUES (1, 'Data Mapping', 80);
INSERT INTO project_tasks (project_id, task_description, estimated_hours) VALUES (2, 'API Design', 120);
INSERT INTO project_tasks (project_id, task_description, estimated_hours) VALUES (2, 'Testing', 60);
INSERT INTO project_tasks (project_id, task_description, estimated_hours) VALUES (3, 'Literature Review', 200);
INSERT INTO project_tasks (project_id, task_description, estimated_hours) VALUES (4, 'Network Config', 90);
INSERT INTO project_tasks (project_id, task_description, estimated_hours) VALUES (5, 'Report Gen', 30);
INSERT INTO project_tasks (project_id, task_description, estimated_hours) VALUES (6, 'Cloud Setup', 150);
INSERT INTO project_tasks (project_id, task_description, estimated_hours) VALUES (7, 'Campaign Launch', 50);
INSERT INTO project_tasks (project_id, task_description, estimated_hours) VALUES (8, 'Threat Analysis', 100);

INSERT INTO project_assignments (project_id, employee_id, allocation_percentage) VALUES (1, 1, 100);
INSERT INTO project_assignments (project_id, employee_id, allocation_percentage) VALUES (1, 6, 50);
INSERT INTO project_assignments (project_id, employee_id, allocation_percentage) VALUES (2, 2, 80);
INSERT INTO project_assignments (project_id, employee_id, allocation_percentage) VALUES (3, 10, 100);
INSERT INTO project_assignments (project_id, employee_id, allocation_percentage) VALUES (4, 5, 60);
INSERT INTO project_assignments (project_id, employee_id, allocation_percentage) VALUES (5, 3, 100);
INSERT INTO project_assignments (project_id, employee_id, allocation_percentage) VALUES (6, 8, 90);
INSERT INTO project_assignments (project_id, employee_id, allocation_percentage) VALUES (7, 4, 70);
INSERT INTO project_assignments (project_id, employee_id, allocation_percentage) VALUES (8, 9, 100);
INSERT INTO project_assignments (project_id, employee_id, allocation_percentage) VALUES (9, 7, 50);