DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS role_assignments CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP TABLE IF EXISTS project_tasks CASCADE;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS readonly_user;
DROP USER IF EXISTS admin_user;

CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL UNIQUE,
    department_code VARCHAR(50) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    description TEXT,
    is_active BOOLEAN DEFAULT TRUE,
    budget_allocation NUMERIC(15, 2) DEFAULT 0.00 CHECK (budget_allocation >= 0)
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(20),
    hire_date DATE NOT NULL,
    department_id INTEGER NOT NULL REFERENCES departments(department_id),
    salary NUMERIC(12, 2) NOT NULL CHECK (salary > 0),
    position_title VARCHAR(150) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    project_code VARCHAR(50) NOT NULL UNIQUE,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planning' CHECK (status IN ('planning', 'in_progress', 'completed', 'on_hold', 'cancelled')),
    budget NUMERIC(15, 2) NOT NULL CHECK (budget >= 0),
    project_lead_id INTEGER NOT NULL REFERENCES employees(employee_id),
    department_id INTEGER NOT NULL REFERENCES departments(department_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    priority VARCHAR(20) DEFAULT 'medium' CHECK (priority IN ('low', 'medium', 'high', 'critical'))
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    task_description TEXT,
    assigned_to INTEGER NOT NULL REFERENCES employees(employee_id),
    status VARCHAR(50) DEFAULT 'not_started' CHECK (status IN ('not_started', 'in_progress', 'completed', 'blocked', 'reviewed')),
    due_date DATE NOT NULL,
    estimated_hours NUMERIC(8, 2) NOT NULL CHECK (estimated_hours > 0),
    actual_hours NUMERIC(8, 2),
    priority VARCHAR(20) DEFAULT 'medium' CHECK (priority IN ('low', 'medium', 'high', 'critical')),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    completed_at TIMESTAMP
);

CREATE TABLE role_assignments (
    role_assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    role_name VARCHAR(100) NOT NULL,
    role_level INTEGER NOT NULL CHECK (role_level BETWEEN 1 AND 10),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    expires_at TIMESTAMP,
    description TEXT,
    is_active BOOLEAN DEFAULT TRUE,
    assigned_by INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE user_permissions (
    permission_id SERIAL PRIMARY KEY,
    role_assignment_id INTEGER NOT NULL REFERENCES role_assignments(role_assignment_id),
    permission_name VARCHAR(150) NOT NULL,
    resource_type VARCHAR(100) NOT NULL CHECK (resource_type IN ('table', 'view', 'function', 'schema')),
    resource_name VARCHAR(255) NOT NULL,
    granted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    granted_by INTEGER REFERENCES employees(employee_id),
    is_granted BOOLEAN DEFAULT TRUE,
    permission_type VARCHAR(50) NOT NULL CHECK (permission_type IN ('select', 'insert', 'update', 'delete', 'execute', 'admin'))
);

CREATE TABLE audit_logs (
    audit_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(255) NOT NULL,
    operation VARCHAR(20) NOT NULL CHECK (operation IN ('insert', 'update', 'delete', 'truncate')),
    record_id INTEGER,
    user_name VARCHAR(255) NOT NULL,
    changed_data JSON,
    operation_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45),
    session_id VARCHAR(255),
    affected_rows INTEGER DEFAULT 1
);

CREATE INDEX idx_employees_department_id ON employees(department_id);
CREATE INDEX idx_employees_manager_id ON employees(manager_id);
CREATE INDEX idx_employees_is_active ON employees(is_active);
CREATE INDEX idx_projects_department_id ON projects(department_id);
CREATE INDEX idx_projects_project_lead_id ON projects(project_lead_id);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_project_tasks_project_id ON project_tasks(project_id);
CREATE INDEX idx_project_tasks_assigned_to ON project_tasks(assigned_to);
CREATE INDEX idx_project_tasks_status ON project_tasks(status);
CREATE INDEX idx_role_assignments_employee_id ON role_assignments(employee_id);
CREATE INDEX idx_role_assignments_is_active ON role_assignments(is_active);
CREATE INDEX idx_user_permissions_role_assignment_id ON user_permissions(role_assignment_id);
CREATE INDEX idx_audit_logs_table_name ON audit_logs(table_name);
CREATE INDEX idx_audit_logs_operation_timestamp ON audit_logs(operation_timestamp);
CREATE INDEX idx_audit_logs_user_name ON audit_logs(user_name);

GRANT CONNECT ON DATABASE postgres TO app_user, readonly_user, admin_user;

GRANT USAGE ON SCHEMA public TO app_user, readonly_user, admin_user;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO readonly_user;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO readonly_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO admin_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO admin_user;

ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT ON TABLES TO readonly_user;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT, INSERT, UPDATE, DELETE ON TABLES TO app_user;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL PRIVILEGES ON TABLES TO admin_user;

INSERT INTO departments (department_name, department_code, description, budget_allocation) VALUES
('Engineering', 'ENG', 'Software and infrastructure engineering department', 500000.00),
('Human Resources', 'HR', 'Human resources and talent management', 150000.00),
('Sales', 'SALES', 'Sales and business development', 300000.00),
('Marketing', 'MKTG', 'Marketing and communications', 200000.00),
('Finance', 'FIN', 'Financial planning and management', 180000.00);

INSERT INTO employees (first_name, last_name, email, phone_number, hire_date, department_id, salary, position_title, is_active) VALUES
('John', 'Doe', 'john.doe@company.com', '+1-555-0101', '2020-01-15', 1, 95000.00, 'Senior Software Engineer', TRUE),
('Jane', 'Smith', 'jane.smith@company.com', '+1-555-0102', '2021-03-22', 2, 75000.00, 'HR Manager', TRUE),
('Robert', 'Johnson', 'robert.johnson@company.com', '+1-555-0103', '2019-06-10', 3, 85000.00, 'Sales Director', TRUE),
('Emily', 'Williams', 'emily.williams@company.com', '+1-555-0104', '2022-01-05', 1, 80000.00, 'Software Developer', TRUE),
('Michael', 'Brown', 'michael.brown@company.com', '+1-555-0105', '2020-11-12', 5, 90000.00, 'Finance Manager', TRUE);

REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM PUBLIC;
REVOKE ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public FROM PUBLIC;

COMMIT;