DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_staff;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS system_configurations;
DROP USER IF EXISTS service_user_alpha;
DROP USER IF EXISTS service_user_beta;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE department_staff (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    project_name VARCHAR(255),
    status VARCHAR(50),
    start_date DATE,
    end_date DATE
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    staff_id INTEGER REFERENCES department_staff(id),
    role_title VARCHAR(100)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_description TEXT,
    priority INTEGER,
    deadline TIMESTAMP
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    affected_table VARCHAR(50),
    performed_by VARCHAR(100),
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE system_configurations (
    key_name VARCHAR(100) PRIMARY KEY,
    key_value TEXT,
    last_updated TIMESTAMP
);

CREATE USER service_user_alpha WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER service_user_beta WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO service_user_alpha;
GRANT SELECT, INSERT, UPDATE ON department_staff TO service_user_alpha;
GRANT SELECT, INSERT ON projects TO service_user_alpha;
GRANT SELECT ON project_tasks TO service_user_beta;
GRANT SELECT ON project_members TO service_user_beta;
GRANT INSERT ON audit_logs TO service_user_alpha;
GRANT INSERT ON audit_logs TO service_user_beta;

INSERT INTO departments (name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO department_staff (department_id, first_name, last_name, email, hire_date) VALUES (1, 'John', 'Doe', 'jdoe@corp.com', '2023-01-15');
INSERT INTO department_staff (department_id, first_name, last_name, email, hire_date) VALUES (1, 'Jane', 'Smith', 'jsmith@corp.com', '2023-02-20');
INSERT INTO projects (department_id, project_name, status, start_date, end_date) VALUES (1, 'Cloud Migration', 'Active', '2023-06-01', '2024-06-01');
INSERT INTO project_members (project_id, staff_id, role_title) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, staff_id, role_title) VALUES (1, 2, 'DevOps Engineer');
INSERT INTO project_tasks (project_id, task_description, priority, deadline) VALUES (1, 'Setup Kubernetes Cluster', 1, '2023-08-01 17:00:00');
INSERT INTO project_tasks (project_id, task_description, priority, deadline) VALUES (1, 'Configure Load Balancer', 2, '2023-09-15 17:00:00');
INSERT INTO system_configurations (key_name, key_value, last_updated) VALUES ('maintenance_mode', 'false', CURRENT_TIMESTAMP);
INSERT INTO system_configurations (key_name, key_value, last_updated) VALUES ('version', '1.0.0', CURRENT_TIMESTAMP);

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE department_staff ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE system_configurations ADD COLUMN description TEXT;

UPDATE system_configurations SET key_value = '1.0.1' WHERE key_name = 'version';
UPDATE departments SET internal_code = 'ENG-001' WHERE name = 'Engineering';
UPDATE departments SET internal_code = 'MKT-001' WHERE name = 'Marketing';

INSERT INTO audit_logs (action_type, affected_table, performed_by) VALUES ('INIT', 'ALL', 'SYSTEM_ADMIN');
INSERT INTO audit_logs (action_type, affected_table, performed_by) VALUES ('UPGRADE', 'SYSTEM_CONFIG', 'SYSTEM_ADMIN');

COMMIT;