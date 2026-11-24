DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS user_roles;
DROP TABLE IF EXISTS permissions;
DROP TABLE IF EXISTS role_hierarchy;
DROP TABLE IF EXISTS department_budget;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS app_readonly;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    manager_id INTEGER REFERENCES employees(employee_id),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL UNIQUE,
    department_id INTEGER NOT NULL REFERENCES departments(department_id),
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    status VARCHAR(50) DEFAULT 'planning',
    budget NUMERIC(15, 2) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    role VARCHAR(100) NOT NULL,
    allocation_percentage NUMERIC(5, 2),
    start_date DATE NOT NULL,
    end_date DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(employee_id, project_id)
);

CREATE TABLE employee_performance (
    performance_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    review_date DATE NOT NULL DEFAULT CURRENT_DATE,
    rating NUMERIC(3, 2),
    comments TEXT,
    reviewer_id INTEGER NOT NULL REFERENCES employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE department_budget (
    budget_id SERIAL PRIMARY KEY,
    department_id INTEGER NOT NULL REFERENCES departments(department_id),
    fiscal_year INTEGER NOT NULL,
    allocated_amount NUMERIC(15, 2) NOT NULL,
    spent_amount NUMERIC(15, 2) DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(department_id, fiscal_year)
);

CREATE TABLE role_hierarchy (
    hierarchy_id SERIAL PRIMARY KEY,
    role_name VARCHAR(100) NOT NULL UNIQUE,
    role_level INTEGER NOT NULL,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE permissions (
    permission_id SERIAL PRIMARY KEY,
    permission_name VARCHAR(150) NOT NULL UNIQUE,
    permission_code VARCHAR(50) NOT NULL UNIQUE,
    resource_type VARCHAR(100) NOT NULL,
    action_type VARCHAR(50) NOT NULL,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_roles (
    user_role_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    hierarchy_id INTEGER NOT NULL REFERENCES role_hierarchy(hierarchy_id),
    permission_id INTEGER NOT NULL REFERENCES permissions(permission_id),
    granted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    granted_by VARCHAR(100),
    expires_at TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE audit_logs (
    audit_id BIGSERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    action VARCHAR(50) NOT NULL,
    table_name VARCHAR(100) NOT NULL,
    record_id INTEGER,
    old_values TEXT,
    new_values TEXT,
    change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45),
    session_id VARCHAR(100)
);

CREATE INDEX idx_employees_email ON employees(email);
CREATE INDEX idx_employees_hire_date ON employees(hire_date);
CREATE INDEX idx_departments_manager ON departments(manager_id);
CREATE INDEX idx_projects_department ON projects(department_id);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_assignments_employee ON project_assignments(employee_id);
CREATE INDEX idx_assignments_project ON project_assignments(project_id);
CREATE INDEX idx_performance_employee ON employee_performance(employee_id);
CREATE INDEX idx_performance_reviewer ON employee_performance(reviewer_id);
CREATE INDEX idx_budget_department ON department_budget(department_id);
CREATE INDEX idx_audit_timestamp ON audit_logs(change_timestamp);
CREATE INDEX idx_audit_username ON audit_logs(username);
CREATE INDEX idx_user_roles_username ON user_roles(username);
CREATE INDEX idx_user_roles_permission ON user_roles(permission_id);

GRANT CONNECT ON DATABASE postgres TO app_admin;
GRANT CONNECT ON DATABASE postgres TO app_user;
GRANT CONNECT ON DATABASE postgres TO app_readonly;

GRANT USAGE ON SCHEMA public TO app_admin;
GRANT USAGE ON SCHEMA public TO app_user;
GRANT USAGE ON SCHEMA public TO app_readonly;

GRANT CREATE ON SCHEMA public TO app_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_performance TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON department_budget TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON role_hierarchy TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON permissions TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_roles TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_logs TO app_admin;

GRANT SELECT, INSERT, UPDATE ON employees TO app_user;
GRANT SELECT, INSERT, UPDATE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO app_user;
GRANT SELECT, INSERT ON employee_performance TO app_user;
GRANT SELECT ON department_budget TO app_user;
GRANT SELECT ON role_hierarchy TO app_user;
GRANT SELECT ON permissions TO app_user;
GRANT SELECT ON user_roles TO app_user;
GRANT SELECT ON audit_logs TO app_user;

GRANT SELECT ON employees TO app_readonly;
GRANT SELECT ON departments TO app_readonly;
GRANT SELECT ON projects TO app_readonly;
GRANT SELECT ON project_assignments TO app_readonly;
GRANT SELECT ON employee_performance TO app_readonly;
GRANT SELECT ON department_budget TO app_readonly;
GRANT SELECT ON role_hierarchy TO app_readonly;
GRANT SELECT ON permissions TO app_readonly;
GRANT SELECT ON user_roles TO app_readonly;
GRANT SELECT ON audit_logs TO app_readonly;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readonly;

INSERT INTO role_hierarchy (role_name, role_level, description) VALUES
('System Administrator', 1, 'Full system access and control'),
('Department Manager', 2, 'Manage department and projects'),
('Team Lead', 3, 'Manage team members and assignments'),
('Developer', 4, 'Standard employee with project access'),
('Analyst', 4, 'Data analyst with read-write access'),
('Viewer', 5, 'Read-only access to all resources');

INSERT INTO permissions (permission_name, permission_code, resource_type, action_type, description) VALUES
('Create Employee', 'EMP_CREATE', 'Employee', 'CREATE', 'Permission to create new employee records'),
('Read Employee', 'EMP_READ', 'Employee', 'READ', 'Permission to view employee records'),
('Update Employee', 'EMP_UPDATE', 'Employee', 'UPDATE', 'Permission to modify employee records'),
('Delete Employee', 'EMP_DELETE', 'Employee', 'DELETE', 'Permission to delete employee records'),
('Create Project', 'PRJ_CREATE', 'Project', 'CREATE', 'Permission to create new projects'),
('Read Project', 'PRJ_READ', 'Project', 'READ', 'Permission to view projects'),
('Update Project', 'PRJ_UPDATE', 'Project', 'UPDATE', 'Permission to modify projects'),
('Delete Project', 'PRJ_DELETE', 'Project', 'DELETE', 'Permission to delete projects'),
('Create Department', 'DEPT_CREATE', 'Department', 'CREATE', 'Permission to create departments'),
('Read Department', 'DEPT_READ', 'Department', 'READ', 'Permission to view departments'),
('Update Department', 'DEPT_UPDATE', 'Department', 'UPDATE', 'Permission to modify departments'),
('Read Budget', 'BUD_READ', 'Budget', 'READ', 'Permission to view budget information'),
('Update Budget', 'BUD_UPDATE', 'Budget', 'UPDATE', 'Permission to modify budget allocations'),
('Read Audit Logs', 'AUD_READ', 'AuditLog', 'READ', 'Permission to view audit logs');

INSERT INTO user_roles (username, hierarchy_id, permission_id, granted_by, is_active)
SELECT 'app_admin' AS username, rh.hierarchy_id, p.permission_id, 'system' AS granted_by, TRUE AS is_active
FROM role_hierarchy rh, permissions p
WHERE rh.role_name = 'System Administrator' AND p.permission_code IN ('EMP_CREATE', 'EMP_READ', 'EMP_UPDATE', 'EMP_DELETE', 'PRJ_CREATE', 'PRJ_READ', 'PRJ_UPDATE', 'PRJ_DELETE', 'DEPT_CREATE', 'DEPT_READ', 'DEPT_UPDATE', 'BUD_READ', 'BUD_UPDATE', 'AUD_READ');