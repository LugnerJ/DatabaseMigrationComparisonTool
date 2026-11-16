DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_roles CASCADE;
DROP TABLE IF EXISTS permissions CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP TABLE IF EXISTS project_assignments CASCADE;
DROP TABLE IF EXISTS task_tracking CASCADE;
DROP TABLE IF EXISTS performance_metrics CASCADE;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS app_readonly;
DROP SCHEMA IF EXISTS business_logic CASCADE;
DROP SCHEMA IF EXISTS audit_schema CASCADE;

CREATE SCHEMA business_logic;
CREATE SCHEMA audit_schema;

CREATE TABLE business_logic.departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL UNIQUE,
    department_code VARCHAR(50) NOT NULL UNIQUE,
    description TEXT,
    budget NUMERIC(12, 2) DEFAULT 0.00,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE business_logic.employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(20),
    department_id INTEGER NOT NULL REFERENCES business_logic.departments(department_id),
    hire_date DATE NOT NULL,
    salary NUMERIC(10, 2) NOT NULL,
    job_title VARCHAR(150),
    manager_id INTEGER REFERENCES business_logic.employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE business_logic.projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    project_code VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(14, 2) DEFAULT 0.00,
    department_id INTEGER NOT NULL REFERENCES business_logic.departments(department_id),
    status VARCHAR(50) DEFAULT 'PLANNING',
    priority VARCHAR(20) DEFAULT 'MEDIUM',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE business_logic.project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES business_logic.projects(project_id),
    employee_id INTEGER NOT NULL REFERENCES business_logic.employees(employee_id),
    role_on_project VARCHAR(100),
    allocation_percentage NUMERIC(5, 2) DEFAULT 100.00,
    start_date DATE NOT NULL,
    end_date DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(project_id, employee_id)
);

CREATE TABLE business_logic.task_tracking (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES business_logic.projects(project_id),
    assigned_to INTEGER NOT NULL REFERENCES business_logic.employees(employee_id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    status VARCHAR(50) DEFAULT 'TODO',
    priority VARCHAR(20) DEFAULT 'NORMAL',
    estimated_hours NUMERIC(8, 2),
    actual_hours NUMERIC(8, 2),
    due_date DATE,
    completed_date DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE business_logic.performance_metrics (
    metric_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES business_logic.employees(employee_id),
    review_period VARCHAR(50) NOT NULL,
    performance_score NUMERIC(5, 2),
    completed_tasks INTEGER DEFAULT 0,
    on_time_delivery_percentage NUMERIC(5, 2) DEFAULT 0.00,
    quality_score NUMERIC(5, 2) DEFAULT 0.00,
    feedback TEXT,
    reviewer_id INTEGER REFERENCES business_logic.employees(employee_id),
    review_date DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE business_logic.permissions (
    permission_id SERIAL PRIMARY KEY,
    permission_name VARCHAR(100) NOT NULL UNIQUE,
    permission_code VARCHAR(50) NOT NULL UNIQUE,
    description TEXT,
    resource_type VARCHAR(100),
    action_type VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE business_logic.user_roles (
    role_id SERIAL PRIMARY KEY,
    role_name VARCHAR(100) NOT NULL UNIQUE,
    role_description TEXT,
    permission_id INTEGER NOT NULL REFERENCES business_logic.permissions(permission_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_schema.audit_logs (
    audit_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(255) NOT NULL,
    operation VARCHAR(20) NOT NULL,
    record_id INTEGER,
    old_values TEXT,
    new_values TEXT,
    changed_by VARCHAR(255),
    change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    session_id VARCHAR(255)
);

CREATE INDEX idx_departments_code ON business_logic.departments(department_code);
CREATE INDEX idx_departments_active ON business_logic.departments(is_active);
CREATE INDEX idx_employees_department ON business_logic.employees(department_id);
CREATE INDEX idx_employees_email ON business_logic.employees(email);
CREATE INDEX idx_employees_active ON business_logic.employees(is_active);
CREATE INDEX idx_projects_department ON business_logic.projects(department_id);
CREATE INDEX idx_projects_status ON business_logic.projects(status);
CREATE INDEX idx_projects_code ON business_logic.projects(project_code);
CREATE INDEX idx_assignments_project ON business_logic.project_assignments(project_id);
CREATE INDEX idx_assignments_employee ON business_logic.project_assignments(employee_id);
CREATE INDEX idx_tasks_project ON business_logic.task_tracking(project_id);
CREATE INDEX idx_tasks_assigned_to ON business_logic.task_tracking(assigned_to);
CREATE INDEX idx_tasks_status ON business_logic.task_tracking(status);
CREATE INDEX idx_metrics_employee ON business_logic.performance_metrics(employee_id);
CREATE INDEX idx_metrics_period ON business_logic.performance_metrics(review_period);
CREATE INDEX idx_audit_table ON audit_schema.audit_logs(table_name);
CREATE INDEX idx_audit_timestamp ON audit_schema.audit_logs(change_timestamp);
CREATE INDEX idx_audit_operation ON audit_schema.audit_logs(operation);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT USAGE ON SCHEMA business_logic TO app_admin;
GRANT USAGE ON SCHEMA business_logic TO app_user;
GRANT USAGE ON SCHEMA business_logic TO app_readonly;
GRANT USAGE ON SCHEMA audit_schema TO app_admin;
GRANT USAGE ON SCHEMA audit_schema TO app_readonly;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA business_logic TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA business_logic TO app_admin;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA audit_schema TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA audit_schema TO app_admin;

GRANT SELECT, INSERT, UPDATE ON business_logic.departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON business_logic.employees TO app_user;
GRANT SELECT, INSERT, UPDATE ON business_logic.projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON business_logic.project_assignments TO app_user;
GRANT SELECT, INSERT, UPDATE ON business_logic.task_tracking TO app_user;
GRANT SELECT, INSERT, UPDATE ON business_logic.performance_metrics TO app_user;
GRANT SELECT, INSERT, UPDATE ON business_logic.permissions TO app_user;
GRANT SELECT, INSERT, UPDATE ON business_logic.user_roles TO app_user;

GRANT USAGE ON ALL SEQUENCES IN SCHEMA business_logic TO app_user;

GRANT SELECT ON ALL TABLES IN SCHEMA business_logic TO app_readonly;
GRANT SELECT ON ALL TABLES IN SCHEMA audit_schema TO app_readonly;

INSERT INTO business_logic.permissions (permission_name, permission_code, description, resource_type, action_type) VALUES
('Create Department', 'DEPT_CREATE', 'Permission to create new departments', 'DEPARTMENT', 'CREATE'),
('Read Department', 'DEPT_READ', 'Permission to read department information', 'DEPARTMENT', 'READ'),
('Update Department', 'DEPT_UPDATE', 'Permission to update department details', 'DEPARTMENT', 'UPDATE'),
('Delete Department', 'DEPT_DELETE', 'Permission to delete departments', 'DEPARTMENT', 'DELETE'),
('Create Employee', 'EMP_CREATE', 'Permission to create new employee records', 'EMPLOYEE', 'CREATE'),
('Read Employee', 'EMP_READ', 'Permission to read employee information', 'EMPLOYEE', 'READ'),
('Update Employee', 'EMP_UPDATE', 'Permission to update employee details', 'EMPLOYEE', 'UPDATE'),
('Delete Employee', 'EMP_DELETE', 'Permission to delete employee records', 'EMPLOYEE', 'DELETE'),
('Create Project', 'PROJ_CREATE', 'Permission to create new projects', 'PROJECT', 'CREATE'),
('Read Project', 'PROJ_READ', 'Permission to read project information', 'PROJECT', 'READ'),
('Update Project', 'PROJ_UPDATE', 'Permission to update project details', 'PROJECT', 'UPDATE'),
('Delete Project', 'PROJ_DELETE', 'Permission to delete projects', 'PROJECT', 'DELETE'),
('Manage Assignments', 'ASSIGN_MANAGE', 'Permission to manage project assignments', 'ASSIGNMENT', 'MANAGE'),
('Track Tasks', 'TASK_TRACK', 'Permission to track and update task progress', 'TASK', 'MANAGE'),
('View Metrics', 'METRIC_VIEW', 'Permission to view performance metrics', 'METRICS', 'READ'),
('System Administrator', 'SYS_ADMIN', 'Full system administration rights', 'SYSTEM', 'ADMIN');

INSERT INTO business_logic.user_roles (role_name, role_description, permission_id) VALUES
('System Administrator', 'Full access to all system features', 16),
('Department Manager', 'Can manage department and employees', 2),
('Project Manager', 'Can create and manage projects', 9),
('Team Lead', 'Can manage team assignments and tasks', 13),
('Employee', 'Can view and update own information', 5),
('Analyst', 'Can view reports and metrics', 15),
('Read Only User', 'Can only view information', 2);