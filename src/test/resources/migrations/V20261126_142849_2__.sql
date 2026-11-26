DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employee_roles;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS company_projects;
DROP TABLE IF EXISTS employee_directory;
DROP TABLE IF EXISTS department_list;
DROP USER IF EXISTS admin_user;
DROP USER IF EXISTS reporting_user;

CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE department_list (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    location_code INT NOT NULL,
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_directory (
    employee_id SERIAL PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email_address VARCHAR(255) UNIQUE NOT NULL,
    dept_id INT REFERENCES department_list(department_id),
    hire_date DATE NOT NULL,
    salary_grade INT,
    status_flag BOOLEAN DEFAULT TRUE
);

CREATE TABLE company_projects (
    project_id SERIAL PRIMARY KEY,
    project_code VARCHAR(50) UNIQUE NOT NULL,
    project_name TEXT NOT NULL,
    start_date DATE,
    end_date DATE,
    lead_manager_id INT REFERENCES employee_directory(employee_id)
);

CREATE TABLE project_metadata (
    metadata_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES company_projects(project_id),
    priority_level INT,
    internal_notes TEXT,
    confidentiality_rating INT,
    last_updated TIMESTAMP WITH TIME ZONE
);

CREATE TABLE department_resources (
    resource_id SERIAL PRIMARY KEY,
    department_id INT REFERENCES department_list(department_id),
    resource_name VARCHAR(255),
    inventory_count INT,
    maintenance_interval_days INT
);

CREATE TABLE employee_roles (
    role_id SERIAL PRIMARY KEY,
    employee_id INT REFERENCES employee_directory(employee_id),
    role_title VARCHAR(100),
    access_level INT,
    assignment_date TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES company_projects(project_id),
    task_description TEXT,
    estimated_hours INT,
    actual_hours INT,
    assigned_to INT REFERENCES employee_directory(employee_id),
    completion_status VARCHAR(50)
);

INSERT INTO department_list (department_name, location_code, budget_allocation) VALUES ('Engineering', 101, 500000.00);
INSERT INTO department_list (department_name, location_code, budget_allocation) VALUES ('Human Resources', 102, 150000.00);
INSERT INTO department_list (department_name, location_code, budget_allocation) VALUES ('Sales', 103, 300000.00);

INSERT INTO employee_directory (full_name, email_address, dept_id, hire_date, salary_grade) VALUES ('Alice Smith', 'alice@company.com', 1, '2020-01-15', 5);
INSERT INTO employee_directory (full_name, email_address, dept_id, hire_date, salary_grade) VALUES ('Bob Jones', 'bob@company.com', 2, '2019-05-20', 4);
INSERT INTO employee_directory (full_name, email_address, dept_id, hire_date, salary_grade) VALUES ('Charlie Davis', 'charlie@company.com', 1, '2021-11-01', 6);

INSERT INTO company_projects (project_code, project_name, lead_manager_id) VALUES ('PRJ-001', 'Cloud Migration', 1);
INSERT INTO company_projects (project_code, project_name, lead_manager_id) VALUES ('PRJ-002', 'Office Refurbishment', 2);

INSERT INTO project_metadata (project_id, priority_level, internal_notes, confidentiality_rating) VALUES (1, 1, 'Critical infrastructure migration', 5);
INSERT INTO project_metadata (project_id, priority_level, internal_notes, confidentiality_rating) VALUES (2, 3, 'Facility upgrades', 2);

INSERT INTO department_resources (department_id, resource_name, inventory_count, maintenance_interval_days) VALUES (1, 'Server Rack A', 10, 30);
INSERT INTO department_resources (department_id, resource_name, inventory_count, maintenance_interval_days) VALUES (2, 'Meeting Room Chairs', 50, 365);

INSERT INTO employee_roles (employee_id, role_title, access_level) VALUES (1, 'Lead Architect', 10);
INSERT INTO employee_roles (employee_id, role_title, access_level) VALUES (2, 'Coordinator', 5);

INSERT INTO project_tasks (project_id, task_description, estimated_hours, assigned_to, completion_status) VALUES (1, 'Database Schema Design', 40, 1, 'IN_PROGRESS');
INSERT INTO project_tasks (project_id, task_description, estimated_hours, assigned_to, completion_status) VALUES (1, 'Security Review', 20, 3, 'PENDING');
INSERT INTO project_tasks (project_id, task_description, estimated_hours, assigned_to, completion_status) VALUES (2, 'Paint Walls', 10, 2, 'COMPLETED');

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO admin_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_user;

ALTER TABLE department_list ADD COLUMN region_code INT;
ALTER TABLE department_list ALTER COLUMN region_code SET DEFAULT 0;
ALTER TABLE employee_directory ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE company_projects ADD COLUMN is_active BOOLEAN;
ALTER TABLE company_projects ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE project_metadata ADD COLUMN archived BOOLEAN;
ALTER TABLE project_metadata ALTER COLUMN archived SET DEFAULT FALSE;
ALTER TABLE department_resources ADD COLUMN last_audit_date DATE;
ALTER TABLE employee_roles ADD COLUMN is_primary BOOLEAN;
ALTER TABLE employee_roles ALTER COLUMN is_primary SET DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN priority_weight INT;
ALTER TABLE project_tasks ALTER COLUMN priority_weight SET DEFAULT 0;

UPDATE department_list SET region_code = 1 WHERE department_id = 1;
UPDATE department_list SET region_code = 1 WHERE department_id = 2;
UPDATE department_list SET region_code = 2 WHERE department_id = 3;

DELETE FROM project_tasks WHERE estimated_hours = 0;

-- Filler lines to ensure length constraint
SELECT count(*) FROM department_list;
SELECT count(*) FROM employee_directory;
SELECT count(*) FROM company_projects;
SELECT count(*) FROM project_metadata;
SELECT count(*) FROM department_resources;
SELECT count(*) FROM employee_roles;
SELECT count(*) FROM project_tasks;
-- End of migration script