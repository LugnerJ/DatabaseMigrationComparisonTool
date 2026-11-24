DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS role_assignments CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP TABLE IF EXISTS project_assignments CASCADE;
DROP TABLE IF EXISTS activity_tracking CASCADE;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS app_readonly;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL UNIQUE,
    department_description TEXT,
    budget_allocation NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    head_of_department VARCHAR(255),
    established_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    region VARCHAR(100),
    cost_center_code VARCHAR(50) UNIQUE
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email_address VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(20),
    department_id INTEGER NOT NULL REFERENCES departments(department_id),
    job_title VARCHAR(150),
    salary NUMERIC(10, 2),
    hire_date DATE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    manager_id INTEGER REFERENCES employees(employee_id),
    employment_type VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    project_description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(12, 2),
    status VARCHAR(50) DEFAULT 'planning',
    department_id INTEGER NOT NULL REFERENCES departments(department_id),
    project_manager_id INTEGER REFERENCES employees(employee_id),
    priority_level VARCHAR(20),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    role_on_project VARCHAR(100),
    hours_allocated NUMERIC(5, 2),
    assignment_start_date DATE NOT NULL,
    assignment_end_date DATE,
    is_lead BOOLEAN DEFAULT FALSE,
    assignment_status VARCHAR(50) DEFAULT 'active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE role_assignments (
    role_assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    role_name VARCHAR(100) NOT NULL,
    permission_level VARCHAR(50),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    expiration_date TIMESTAMP,
    is_current BOOLEAN DEFAULT TRUE,
    assigned_by INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE user_permissions (
    permission_id SERIAL PRIMARY KEY,
    role_name VARCHAR(100) NOT NULL,
    resource_name VARCHAR(255) NOT NULL,
    action_type VARCHAR(50) NOT NULL,
    can_read BOOLEAN DEFAULT FALSE,
    can_write BOOLEAN DEFAULT FALSE,
    can_delete BOOLEAN DEFAULT FALSE,
    can_execute BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE activity_tracking (
    activity_id BIGSERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    activity_type VARCHAR(100) NOT NULL,
    activity_description TEXT,
    table_name VARCHAR(100),
    record_id INTEGER,
    old_values JSONB,
    new_values JSONB,
    activity_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45),
    session_id VARCHAR(255)
);

CREATE TABLE audit_logs (
    audit_log_id BIGSERIAL PRIMARY KEY,
    user_name VARCHAR(255),
    action_performed VARCHAR(255) NOT NULL,
    table_affected VARCHAR(100),
    record_identifier INTEGER,
    timestamp_of_action TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status_of_action VARCHAR(50),
    error_message TEXT,
    affected_rows INTEGER,
    query_executed TEXT,
    transaction_id BIGINT
);

CREATE INDEX idx_employees_department_id ON employees(department_id);
CREATE INDEX idx_employees_manager_id ON employees(manager_id);
CREATE INDEX idx_employees_email ON employees(email_address);
CREATE INDEX idx_projects_department_id ON projects(department_id);
CREATE INDEX idx_projects_project_manager_id ON projects(project_manager_id);
CREATE INDEX idx_project_assignments_project_id ON project_assignments(project_id);
CREATE INDEX idx_project_assignments_employee_id ON project_assignments(employee_id);
CREATE INDEX idx_role_assignments_employee_id ON role_assignments(employee_id);
CREATE INDEX idx_user_permissions_role_name ON user_permissions(role_name);
CREATE INDEX idx_activity_tracking_employee_id ON activity_tracking(employee_id);
CREATE INDEX idx_activity_tracking_timestamp ON activity_tracking(activity_timestamp);
CREATE INDEX idx_audit_logs_timestamp ON audit_logs(timestamp_of_action);
CREATE INDEX idx_audit_logs_user_name ON audit_logs(user_name);

GRANT USAGE ON SCHEMA public TO app_admin, app_user, app_readonly;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_readonly;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO app_admin, app_user;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readonly;

INSERT INTO departments (department_name, department_description, budget_allocation, head_of_department, region, cost_center_code) VALUES
('Engineering', 'Software and hardware development department responsible for product innovation', 500000.00, 'John Smith', 'North America', 'CC-001'),
('Human Resources', 'Personnel management and organizational development department', 150000.00, 'Sarah Johnson', 'Corporate', 'CC-002'),
('Finance', 'Financial planning, accounting, and budget management department', 200000.00, 'Michael Brown', 'Corporate', 'CC-003'),
('Marketing', 'Product marketing and brand management department', 300000.00, 'Emily Davis', 'North America', 'CC-004'),
('Operations', 'Supply chain and operational efficiency department', 250000.00, 'Robert Wilson', 'Europe', 'CC-005');

INSERT INTO employees (first_name, last_name, email_address, phone_number, department_id, job_title, salary, hire_date, employment_type, manager_id) VALUES
('John', 'Smith', 'john.smith@company.com', '+1-555-0101', 1, 'Engineering Director', 150000.00, '2015-03-15', 'Full-time', NULL),
('Sarah', 'Johnson', 'sarah.johnson@company.com', '+1-555-0102', 2, 'HR Manager', 95000.00, '2018-07-22', 'Full-time', NULL),
('Michael', 'Brown', 'michael.brown@company.com', '+1-555-0103', 3, 'Finance Director', 140000.00, '2016-01-10', 'Full-time', NULL),
('Emily', 'Davis', 'emily.davis@company.com', '+1-555-0104', 4, 'Marketing Manager', 85000.00, '2019-11-05', 'Full-time', NULL),
('Robert', 'Wilson', 'robert.wilson@company.com', '+1-555-0105', 5, 'Operations Manager', 92000.00, '2017-05-18', 'Full-time', NULL),
('David', 'Martinez', 'david.martinez@company.com', '+1-555-0106', 1, 'Senior Developer', 120000.00, '2019-02-28', 'Full-time', 1),
('Lisa', 'Garcia', 'lisa.garcia@company.com', '+1-555-0107', 1, 'QA Engineer', 85000.00, '2020-06-10', 'Full-time', 1);

INSERT INTO role_assignments (employee_id, role_name, permission_level, is_current) VALUES
(1, 'Administrator', 'Full Access', TRUE),
(2, 'HR User', 'Department Access', TRUE),
(3, 'Finance User', 'Department Access', TRUE),
(4, 'Marketing User', 'Department Access', TRUE),
(5, 'Operations User', 'Department Access', TRUE),
(6, 'Developer', 'Limited Access', TRUE),
(7, 'QA User', 'Limited Access', TRUE);

INSERT INTO user_permissions (role_name, resource_name, action_type, can_read, can_write, can_delete, can_execute) VALUES
('Administrator', 'employees', 'manage', TRUE, TRUE, TRUE, TRUE),
('Administrator', 'departments', 'manage', TRUE, TRUE, TRUE, TRUE),
('Administrator', 'projects', 'manage', TRUE, TRUE, TRUE, TRUE),
('HR User', 'employees', 'manage', TRUE, TRUE, FALSE, FALSE),
('HR User', 'departments', 'view', TRUE, FALSE, FALSE, FALSE),
('Finance User', 'projects', 'manage', TRUE, TRUE, FALSE, FALSE),
('Marketing User', 'projects', 'manage', TRUE, TRUE, FALSE, FALSE),
('Developer', 'projects', 'view', TRUE, FALSE, FALSE, FALSE),
('QA User', 'projects', 'test', TRUE, FALSE, FALSE, TRUE);

COMMIT;