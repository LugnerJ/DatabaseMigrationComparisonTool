DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users_audit;
DROP TABLE IF EXISTS system_settings;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    location_city VARCHAR(100),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_profiles (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email_address VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    work_phone VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_title VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    status_code VARCHAR(50),
    manager_id INTEGER REFERENCES employee_profiles(employee_id),
    description TEXT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    priority_level INTEGER,
    assigned_to INTEGER REFERENCES employee_profiles(employee_id),
    deadline_ts TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE users_audit (
    audit_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    actor_name VARCHAR(100),
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    affected_row_id INTEGER
);

CREATE TABLE system_settings (
    setting_key VARCHAR(50) PRIMARY KEY,
    setting_value TEXT,
    last_updated TIMESTAMP
);

INSERT INTO departments (department_name, location_city, budget_allocation) VALUES ('Engineering', 'Berlin', 500000.00);
INSERT INTO departments (department_name, location_city, budget_allocation) VALUES ('Marketing', 'Paris', 250000.00);
INSERT INTO departments (department_name, location_city, budget_allocation) VALUES ('HR', 'London', 150000.00);
INSERT INTO departments (department_name, location_city, budget_allocation) VALUES ('Sales', 'New York', 350000.00);
INSERT INTO departments (department_name, location_city, budget_allocation) VALUES ('Support', 'Tokyo', 100000.00);

INSERT INTO employee_profiles (first_name, last_name, email_address, department_id, hire_date) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2020-01-15');
INSERT INTO employee_profiles (first_name, last_name, email_address, department_id, hire_date) VALUES ('Bob', 'Jones', 'bob@company.com', 1, '2021-03-22');
INSERT INTO employee_profiles (first_name, last_name, email_address, department_id, hire_date) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, '2019-11-05');
INSERT INTO employee_profiles (first_name, last_name, email_address, department_id, hire_date) VALUES ('David', 'Wilson', 'david@company.com', 3, '2022-06-10');
INSERT INTO employee_profiles (first_name, last_name, email_address, department_id, hire_date) VALUES ('Eve', 'Davis', 'eve@company.com', 4, '2018-09-30');

INSERT INTO projects (project_title, start_date, status_code, manager_id) VALUES ('Database Migration', '2023-01-01', 'IN_PROGRESS', 1);
INSERT INTO projects (project_title, start_date, status_code, manager_id) VALUES ('Cloud Infrastructure', '2023-02-15', 'PLANNED', 2);
INSERT INTO projects (project_title, start_date, status_code, manager_id) VALUES ('New Website', '2023-03-10', 'COMPLETED', 3);

INSERT INTO project_tasks (project_id, task_name, priority_level, assigned_to) VALUES (1, 'Schema Design', 1, 1);
INSERT INTO project_tasks (project_id, task_name, priority_level, assigned_to) VALUES (1, 'Data Migration', 2, 2);
INSERT INTO project_tasks (project_id, task_name, priority_level, assigned_to) VALUES (2, 'Networking Setup', 1, 1);

DROP USER IF EXISTS project_manager_user;
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP USER IF EXISTS developer_user;
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;
GRANT SELECT ON employee_profiles TO project_manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;

ALTER TABLE employee_profiles ADD COLUMN internal_rank INTEGER;
ALTER TABLE employee_profiles ADD COLUMN office_building_id INTEGER;
ALTER TABLE projects ADD COLUMN priority_score FLOAT8;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;

UPDATE projects SET priority_score = 9.5, budget_estimate = 50000.00 WHERE project_id = 1;
UPDATE projects SET priority_score = 8.2, budget_estimate = 75000.00 WHERE project_id = 2;
UPDATE projects SET priority_score = 7.0, budget_estimate = 20000.00 WHERE project_id = 3;

UPDATE project_tasks SET estimated_hours = 40, actual_hours = 35 WHERE task_id = 1;
UPDATE project_tasks SET estimated_hours = 80, actual_hours = 85 WHERE task_id = 2;
UPDATE project_tasks SET estimated_hours = 20, actual_hours = 18 WHERE task_id = 3;

INSERT INTO users_audit (action_type, actor_name, affected_row_id) VALUES ('TABLE_MODIFICATION', 'ADMIN', 0);
INSERT INTO system_settings (setting_key, setting_value, last_updated) VALUES ('APP_VERSION', '2.0.1', CURRENT_TIMESTAMP);
INSERT INTO system_settings (setting_key, setting_value, last_updated) VALUES ('MAX_RETRIES', '5', CURRENT_TIMESTAMP);
INSERT INTO system_settings (setting_key, setting_value, last_updated) VALUES ('TIMEOUT_MS', '3000', CURRENT_TIMESTAMP);
INSERT INTO system_settings (setting_key, setting_value, last_updated) VALUES ('ENABLE_LOGGING', 'TRUE', CURRENT_TIMESTAMP);
INSERT INTO system_settings (setting_key, setting_value, last_updated) VALUES ('MAINTENANCE_MODE', 'FALSE', CURRENT_TIMESTAMP);

-- END OF MIGRATION SCRIPT --