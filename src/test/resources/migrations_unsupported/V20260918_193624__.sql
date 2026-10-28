DROP TABLE IF EXISTS audit_log CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS role_definitions CASCADE;
DROP TABLE IF EXISTS department_assignments CASCADE;
DROP TABLE IF EXISTS employee_records CASCADE;
DROP TABLE IF EXISTS project_allocations CASCADE;
DROP TABLE IF EXISTS resource_inventory CASCADE;
DROP TABLE IF EXISTS access_credentials CASCADE;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_readonly;
DROP USER IF EXISTS app_readwrite;
DROP ROLE IF EXISTS admin_role;
DROP ROLE IF EXISTS readonly_role;
DROP ROLE IF EXISTS readwrite_role;

CREATE ROLE admin_role WITH NOINHERIT;
CREATE ROLE readonly_role WITH NOINHERIT;
CREATE ROLE readwrite_role WITH NOINHERIT;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1' IN ROLE admin_role;
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1' IN ROLE readonly_role;
CREATE USER app_readwrite WITH PASSWORD 'iAmAHighlySecure!Password!1' IN ROLE readwrite_role;

CREATE TABLE resource_inventory (
  resource_id BIGSERIAL PRIMARY KEY,
  resource_name VARCHAR(255) NOT NULL UNIQUE,
  resource_type VARCHAR(100) NOT NULL,
  acquisition_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  resource_value NUMERIC(12, 2) NOT NULL CHECK (resource_value >= 0),
  status VARCHAR(50) DEFAULT 'ACTIVE',
  last_maintenance TIMESTAMP,
  maintenance_interval INTEGER DEFAULT 365,
  location_details TEXT
);

CREATE TABLE access_credentials (
  credential_id BIGSERIAL PRIMARY KEY,
  credential_type VARCHAR(100) NOT NULL,
  credential_hash VARCHAR(512) NOT NULL UNIQUE,
  created_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  expiration_timestamp TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE,
  associated_system VARCHAR(200),
  encryption_method VARCHAR(50) DEFAULT 'SHA256'
);

CREATE TABLE employee_records (
  employee_id BIGSERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email_address VARCHAR(255) NOT NULL UNIQUE,
  phone_number VARCHAR(20),
  hire_date DATE NOT NULL,
  employment_status VARCHAR(50) DEFAULT 'ACTIVE',
  salary_grade NUMERIC(10, 2),
  manager_id BIGINT REFERENCES employee_records(employee_id) ON DELETE RESTRICT,
  date_of_birth DATE,
  social_security_hash VARCHAR(512),
  last_review_date TIMESTAMP
);

CREATE TABLE department_assignments (
  assignment_id BIGSERIAL PRIMARY KEY,
  employee_id BIGINT NOT NULL REFERENCES employee_records(employee_id) ON DELETE RESTRICT,
  department_name VARCHAR(150) NOT NULL,
  assignment_start_date DATE NOT NULL,
  assignment_end_date DATE,
  assignment_type VARCHAR(50) DEFAULT 'PERMANENT',
  cost_center_code VARCHAR(20),
  budget_allocation NUMERIC(14, 2),
  performance_rating NUMERIC(3, 1) CHECK (performance_rating >= 1 AND performance_rating <= 5)
);

CREATE TABLE role_definitions (
  role_id BIGSERIAL PRIMARY KEY,
  role_name VARCHAR(150) NOT NULL UNIQUE,
  role_description TEXT,
  permission_level INTEGER NOT NULL CHECK (permission_level BETWEEN 1 AND 10),
  created_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  is_system_role BOOLEAN DEFAULT FALSE,
  role_category VARCHAR(100),
  can_approve_changes BOOLEAN DEFAULT FALSE,
  can_delete_records BOOLEAN DEFAULT FALSE,
  can_export_data BOOLEAN DEFAULT FALSE,
  can_modify_permissions BOOLEAN DEFAULT FALSE
);

CREATE TABLE user_permissions (
  permission_id BIGSERIAL PRIMARY KEY,
  employee_id BIGINT NOT NULL REFERENCES employee_records(employee_id) ON DELETE CASCADE,
  role_id BIGINT NOT NULL REFERENCES role_definitions(role_id) ON DELETE CASCADE,
  resource_id BIGINT REFERENCES resource_inventory(resource_id) ON DELETE SET NULL,
  granted_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  expiration_date TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE,
  granted_by_employee_id BIGINT REFERENCES employee_records(employee_id),
  grant_reason VARCHAR(500),
  last_modified_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_allocations (
  allocation_id BIGSERIAL PRIMARY KEY,
  employee_id BIGINT NOT NULL REFERENCES employee_records(employee_id) ON DELETE CASCADE,
  project_code VARCHAR(50) NOT NULL,
  project_name VARCHAR(255) NOT NULL,
  allocation_percentage NUMERIC(5, 2) CHECK (allocation_percentage > 0 AND allocation_percentage <= 100),
  start_date DATE NOT NULL,
  end_date DATE,
  resource_id BIGINT REFERENCES resource_inventory(resource_id),
  project_priority VARCHAR(20) DEFAULT 'MEDIUM',
  allocation_status VARCHAR(50) DEFAULT 'ACTIVE',
  estimated_hours NUMERIC(8, 2),
  actual_hours NUMERIC(8, 2)
);

CREATE TABLE audit_log (
  audit_id BIGSERIAL PRIMARY KEY,
  event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  affected_table VARCHAR(100) NOT NULL,
  affected_record_id BIGINT,
  event_type VARCHAR(50) NOT NULL,
  employee_id BIGINT REFERENCES employee_records(employee_id) ON DELETE SET NULL,
  old_values TEXT,
  new_values TEXT,
  query_text TEXT,
  ip_address INET,
  session_identifier VARCHAR(500),
  affected_resource_id BIGINT REFERENCES resource_inventory(resource_id) ON DELETE SET NULL
);

CREATE INDEX idx_employee_email ON employee_records(email_address);
CREATE INDEX idx_employee_hire_date ON employee_records(hire_date);
CREATE INDEX idx_employee_manager ON employee_records(manager_id);
CREATE INDEX idx_department_employee ON department_assignments(employee_id);
CREATE INDEX idx_department_name ON department_assignments(department_name);
CREATE INDEX idx_user_permissions_employee ON user_permissions(employee_id);
CREATE INDEX idx_user_permissions_role ON user_permissions(role_id);
CREATE INDEX idx_user_permissions_resource ON user_permissions(resource_id);
CREATE INDEX idx_user_permissions_active ON user_permissions(is_active, expiration_date);
CREATE INDEX idx_project_allocation_employee ON project_allocations(employee_id);
CREATE INDEX idx_project_allocation_code ON project_allocations(project_code);
CREATE INDEX idx_resource_type ON resource_inventory(resource_type);
CREATE INDEX idx_resource_status ON resource_inventory(status);
CREATE INDEX idx_audit_timestamp ON audit_log(event_timestamp);
CREATE INDEX idx_audit_table_record ON audit_log(affected_table, affected_record_id);
CREATE INDEX idx_role_permission_level ON role_definitions(permission_level);
CREATE INDEX idx_credential_active ON access_credentials(is_active, expiration_timestamp);

GRANT USAGE ON SCHEMA public TO admin_role, readonly_role, readwrite_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO readonly_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO readwrite_role;
GRANT INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO readwrite_role;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO admin_role;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO admin_role;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO readwrite_role;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO readonly_role;

ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT ON TABLES TO readonly_role;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT, INSERT, UPDATE, DELETE ON TABLES TO readwrite_role;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL ON TABLES TO admin_role;

INSERT INTO role_definitions (role_name, role_description, permission_level, is_system_role, role_category, can_approve_changes, can_delete_records, can_export_data, can_modify_permissions)
VALUES
('Super Administrator', 'Full system access with all capabilities', 10, TRUE, 'SYSTEM', TRUE, TRUE, TRUE, TRUE),
('Data Manager', 'Can manage and modify all data records with restrictions', 8, FALSE, 'MANAGEMENT', TRUE, FALSE, TRUE, FALSE),
('Report Analyst', 'Can access and export data for reporting purposes', 6, FALSE, 'ANALYSIS', FALSE, FALSE, TRUE, FALSE),
('Operator', 'Can perform daily operational tasks with limited access', 4, FALSE, 'OPERATIONS', FALSE, FALSE, FALSE, FALSE),
('Viewer', 'Read-only access to system data', 2, FALSE, 'VIEWING', FALSE, FALSE, FALSE, FALSE);

INSERT INTO employee_records (first_name, last_name, email_address, phone_number, hire_date, employment_status, salary_grade)
VALUES
('Alexander', 'Johnson', 'alexander.johnson@company.local', '+1-555-0101', '2020-01-15', 'ACTIVE', 95000.00),
('Margaret', 'Williams', 'margaret.williams@company.local', '+1-555-0102', '2021-03-22', 'ACTIVE', 85000.00),
('Robert', 'Brown', 'robert.brown@company.local', '+1-555-0103', '2019-06-10', 'ACTIVE', 75000.00);

UPDATE employee_records SET manager_id = (SELECT employee_id FROM employee_records WHERE email_address = 'alexander.johnson@company.local' LIMIT 1) WHERE email_address IN ('margaret.williams@company.local', 'robert.brown@company.local');

INSERT INTO resource_inventory (resource_name, resource_type, resource_value, status, location_details)
VALUES
('Database Server A', 'INFRASTRUCTURE', 45000.00, 'ACTIVE', 'Data Center Floor 1 - Rack 12'),
('Development Workstation', 'HARDWARE', 2500.00, 'ACTIVE', 'Office Building B - Room 304'),
('Enterprise License Suite', 'SOFTWARE', 150000.00, 'ACTIVE', 'Corporate License Management System');

REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM PUBLIC;
REVOKE ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public FROM PUBLIC;

COMMIT;