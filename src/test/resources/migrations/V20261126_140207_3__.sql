DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS office_locations;
DROP TABLE IF EXISTS company_meta;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS reporting_user;
CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE office_locations (
    location_id INTEGER PRIMARY KEY,
    city_name VARCHAR(100),
    country_code VARCHAR(10),
    floor_count INTEGER,
    is_active BOOLEAN
);
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255),
    budget NUMERIC(15, 2),
    location_id INTEGER REFERENCES office_locations(location_id)
);
CREATE TABLE employee_details (
    emp_id INTEGER PRIMARY KEY,
    full_name VARCHAR(255),
    email_address VARCHAR(255),
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    performance_rating INTEGER
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employee_details(emp_id),
    priority_level INTEGER
);
CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employee_details(emp_id),
    role_name VARCHAR(100)
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employee_details(emp_id),
    status_code VARCHAR(50),
    estimated_hours INTEGER
);
CREATE TABLE company_meta (
    meta_key VARCHAR(100) PRIMARY KEY,
    meta_value VARCHAR(500),
    updated_at TIMESTAMP
);
INSERT INTO office_locations VALUES (1, 'Berlin', 'DE', 5, TRUE);
INSERT INTO office_locations VALUES (2, 'New York', 'US', 12, TRUE);
INSERT INTO departments VALUES (101, 'Engineering', 500000.00, 1);
INSERT INTO departments VALUES (102, 'Sales', 250000.00, 2);
INSERT INTO employee_details VALUES (1, 'Alice Smith', 'alice@company.com', 101, '2020-01-01', 85000, 5);
INSERT INTO employee_details VALUES (2, 'Bob Jones', 'bob@company.com', 102, '2021-06-15', 70000, 4);
INSERT INTO projects VALUES (501, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 1);
INSERT INTO project_members VALUES (1, 501, 1, 'Lead');
INSERT INTO project_members VALUES (2, 501, 2, 'Support');
INSERT INTO project_tasks VALUES (1001, 501, 'Setup environment', 1, 'DONE', 40);
INSERT INTO project_tasks VALUES (1002, 501, 'Database audit', 2, 'PENDING', 20);
INSERT INTO company_meta VALUES ('VERSION', '1.0.0', '2023-10-27 10:00:00');
INSERT INTO company_meta VALUES ('DEPLOY_ENV', 'PROD', '2023-10-27 10:00:00');
GRANT SELECT ON office_locations TO reporting_user;
GRANT SELECT ON departments TO reporting_user;
GRANT SELECT ON employee_details TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON project_members TO reporting_user;
GRANT SELECT ON project_tasks TO reporting_user;
GRANT SELECT ON company_meta TO reporting_user;
GRANT ALL PRIVILEGES ON TABLE office_locations TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE departments TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE employee_details TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE projects TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE project_members TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE company_meta TO migration_admin;
ALTER TABLE employee_details ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_tags TEXT;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE office_locations ADD COLUMN building_code VARCHAR(20);
ALTER TABLE office_locations ADD COLUMN max_occupancy INTEGER;
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN priority_weight REAL;
ALTER TABLE project_tasks ADD COLUMN deadline_date DATE;
ALTER TABLE company_meta ADD COLUMN created_by VARCHAR(50);
ALTER TABLE company_meta ADD COLUMN config_checksum VARCHAR(64);
INSERT INTO company_meta (meta_key, meta_value, updated_at, created_by, config_checksum) VALUES ('APP_NAME', 'EnterpriseManager', '2023-10-27 10:05:00', 'admin', 'abc12345');
INSERT INTO company_meta (meta_key, meta_value, updated_at, created_by, config_checksum) VALUES ('DB_SCHEMA_VERSION', '1.0.1', '2023-10-27 10:05:00', 'admin', 'def67890');
UPDATE employee_details SET middle_name = 'Ann' WHERE emp_id = 1;
UPDATE employee_details SET middle_name = 'Lee' WHERE emp_id = 2;
UPDATE projects SET internal_code = 'PM-2023' WHERE project_id = 501;
UPDATE office_locations SET building_code = 'BLD-01' WHERE location_id = 1;
UPDATE office_locations SET building_code = 'BLD-02' WHERE location_id = 2;
UPDATE departments SET cost_center = 'CC-ENG' WHERE dept_id = 101;
UPDATE departments SET cost_center = 'CC-SALES' WHERE dept_id = 102;
UPDATE project_tasks SET priority_weight = 1.5 WHERE task_id = 1001;
UPDATE project_tasks SET priority_weight = 0.8 WHERE task_id = 1002;
INSERT INTO office_locations (location_id, city_name, country_code, floor_count, is_active, building_code, max_occupancy) VALUES (3, 'London', 'UK', 8, TRUE, 'BLD-03', 200);
INSERT INTO departments (dept_id, dept_name, budget, location_id, cost_center, is_remote_friendly) VALUES (103, 'Marketing', 150000.00, 3, 'CC-MKT', TRUE);
INSERT INTO employee_details (emp_id, full_name, email_address, dept_id, hire_date, salary, performance_rating, middle_name, emergency_contact) VALUES (3, 'Charlie Brown', 'charlie@company.com', 103, '2022-02-20', 65000, 4, 'Ray', '555-0199');
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, priority_level, project_tags, internal_code) VALUES (502, 'Legacy Cleanup', '2023-11-01', '2024-06-01', 3, 2, 'maintenance,cleanup', 'PM-2024');
INSERT INTO project_members (member_id, project_id, emp_id, role_name) VALUES (3, 502, 3, 'Project Lead');
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, status_code, estimated_hours, priority_weight, deadline_date) VALUES (1003, 502, 'Review modules', 3, 'OPEN', 60, 2.0, '2024-01-01');
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, status_code, estimated_hours, priority_weight, deadline_date) VALUES (1004, 502, 'Refactor code', 3, 'OPEN', 120, 1.2, '2024-02-01');