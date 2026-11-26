DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS company_roles;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS report_viewer;
CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE company_roles (
    id SERIAL PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    access_level INTEGER,
    description TEXT,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employee_profiles (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    role_id INTEGER REFERENCES company_roles(id),
    hired_date DATE,
    salary INTEGER,
    last_login TIMESTAMP
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    status VARCHAR(50),
    start_date DATE,
    estimated_end_date DATE,
    manager_id INTEGER REFERENCES employee_profiles(id)
);
CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employee_profiles(id),
    joined_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255),
    priority INTEGER,
    assigned_to INTEGER REFERENCES employee_profiles(id),
    due_date DATE,
    notes TEXT
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    table_name VARCHAR(50),
    user_performed VARCHAR(100),
    event_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON company_roles TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_profiles TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO migration_admin;
GRANT SELECT ON departments TO report_viewer;
GRANT SELECT ON employee_profiles TO report_viewer;
GRANT SELECT ON projects TO report_viewer;
GRANT SELECT ON project_tasks TO report_viewer;
INSERT INTO departments (name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Marketing', 'Building B', 200000.00);
INSERT INTO company_roles (title, access_level, description) VALUES ('Senior Engineer', 5, 'Core development');
INSERT INTO company_roles (title, access_level, description) VALUES ('Marketing Specialist', 3, 'Campaign management');
INSERT INTO employee_profiles (first_name, last_name, email, department_id, role_id) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 1);
INSERT INTO employee_profiles (first_name, last_name, email, department_id, role_id) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 2, 2);
INSERT INTO projects (title, status, manager_id) VALUES ('Cloud Migration', 'In Progress', 1);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Database Setup', 1, 1);
INSERT INTO audit_logs (event_type, table_name, user_performed, details) VALUES ('INITIALIZATION', 'ALL', 'system', 'Full system bootstrap completed');
INSERT INTO audit_logs (event_type, table_name, user_performed, details) VALUES ('MIGRATION', 'departments', 'admin', 'Inserted engineering department');
INSERT INTO audit_logs (event_type, table_name, user_performed, details) VALUES ('MIGRATION', 'employee_profiles', 'admin', 'Added new employee profiles');
ALTER TABLE employee_profiles ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN performance_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE company_roles ADD COLUMN salary_band_min INTEGER;
ALTER TABLE company_roles ADD COLUMN salary_band_max INTEGER;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_allocation NUMERIC(15,2);
UPDATE employee_profiles SET internal_code = 'ENG-001' WHERE id = 1;
UPDATE employee_profiles SET internal_code = 'MKT-001' WHERE id = 2;
UPDATE project_tasks SET estimated_hours = 40 WHERE id = 1;
UPDATE projects SET priority_level = 'High' WHERE id = 1;
UPDATE company_roles SET salary_band_min = 80000, salary_band_max = 120000 WHERE id = 1;
UPDATE company_roles SET salary_band_min = 50000, salary_band_max = 75000 WHERE id = 2;
UPDATE departments SET contact_email = 'eng@corp.com' WHERE name = 'Engineering';
UPDATE departments SET contact_email = 'mkt@corp.com' WHERE name = 'Marketing';
INSERT INTO audit_logs (event_type, table_name, user_performed, details) VALUES ('SCHEMA_UPDATE', 'employee_profiles', 'migration_admin', 'Added columns internal_code and performance_rating');
INSERT INTO audit_logs (event_type, table_name, user_performed, details) VALUES ('DATA_UPDATE', 'employee_profiles', 'migration_admin', 'Populated employee internal codes');
INSERT INTO audit_logs (event_type, table_name, user_performed, details) VALUES ('DATA_UPDATE', 'project_tasks', 'migration_admin', 'Updated task estimations');
INSERT INTO audit_logs (event_type, table_name, user_performed, details) VALUES ('SCHEMA_UPDATE', 'company_roles', 'migration_admin', 'Added salary bands');