DROP DATABASE IF EXISTS complex_migration_db;
CREATE DATABASE complex_migration_db;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS reporting_user;
DROP USER IF EXISTS admin_user;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
DROP TABLE IF EXISTS organizations;
CREATE TABLE organizations (
    organization_id BIGSERIAL PRIMARY KEY,
    organization_name VARCHAR(255) NOT NULL UNIQUE,
    organization_description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    country_code VARCHAR(2),
    industry_type VARCHAR(100),
    employee_count INTEGER,
    annual_revenue NUMERIC(15, 2),
    metadata JSON
);
DROP TABLE IF EXISTS departments;
CREATE TABLE departments (
    department_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES organizations(organization_id),
    department_name VARCHAR(255) NOT NULL,
    department_code VARCHAR(50) NOT NULL,
    budget_allocation NUMERIC(12, 2) DEFAULT 0.00 NOT NULL,
    manager_id BIGINT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT unique_dept_per_org UNIQUE(organization_id, department_code)
);
DROP TABLE IF EXISTS employees;
CREATE TABLE employees (
    employee_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES organizations(organization_id),
    department_id BIGINT NOT NULL REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email_address VARCHAR(255) NOT NULL,
    phone_number VARCHAR(20),
    employment_status VARCHAR(50) DEFAULT 'ACTIVE' NOT NULL,
    hire_date DATE NOT NULL,
    termination_date DATE,
    salary NUMERIC(12, 2) NOT NULL,
    performance_score NUMERIC(3, 1) DEFAULT 0.0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT valid_dates CHECK (termination_date IS NULL OR termination_date >= hire_date),
    CONSTRAINT unique_email_per_org UNIQUE(organization_id, email_address)
);
DROP TABLE IF EXISTS projects;
CREATE TABLE projects (
    project_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES organizations(organization_id),
    department_id BIGINT NOT NULL REFERENCES departments(department_id),
    project_name VARCHAR(255) NOT NULL,
    project_code VARCHAR(100) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2) NOT NULL,
    status VARCHAR(50) DEFAULT 'PLANNING' NOT NULL,
    priority_level VARCHAR(20) DEFAULT 'MEDIUM' NOT NULL,
    project_manager_id BIGINT REFERENCES employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT valid_project_dates CHECK (end_date IS NULL OR end_date >= start_date),
    CONSTRAINT unique_project_per_org UNIQUE(organization_id, project_code)
);
DROP TABLE IF EXISTS project_assignments;
CREATE TABLE project_assignments (
    assignment_id BIGSERIAL PRIMARY KEY,
    project_id BIGINT NOT NULL REFERENCES projects(project_id),
    employee_id BIGINT NOT NULL REFERENCES employees(employee_id),
    allocation_percentage NUMERIC(5, 2) NOT NULL,
    role_on_project VARCHAR(100) NOT NULL,
    assignment_start_date DATE NOT NULL,
    assignment_end_date DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT valid_assignment_dates CHECK (assignment_end_date IS NULL OR assignment_end_date >= assignment_start_date)
);
DROP TABLE IF EXISTS performance_reviews;
CREATE TABLE performance_reviews (
    review_id BIGSERIAL PRIMARY KEY,
    employee_id BIGINT NOT NULL REFERENCES employees(employee_id),
    reviewer_id BIGINT NOT NULL REFERENCES employees(employee_id),
    review_date DATE NOT NULL DEFAULT CURRENT_DATE,
    performance_rating NUMERIC(3, 1) NOT NULL,
    communication_score NUMERIC(3, 1) NOT NULL,
    technical_score NUMERIC(3, 1) NOT NULL,
    teamwork_score NUMERIC(3, 1) NOT NULL,
    review_comments TEXT,
    improvement_areas TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT different_reviewer_and_employee CHECK (reviewer_id != employee_id)
);
DROP TABLE IF EXISTS audit_logs;
CREATE TABLE audit_logs (
    log_id BIGSERIAL PRIMARY KEY,
    user_name VARCHAR(255) NOT NULL,
    table_name VARCHAR(255) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    record_id BIGINT,
    old_values JSON,
    new_values JSON,
    operation_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    ip_address VARCHAR(45),
    session_id VARCHAR(255)
);
GRANT CONNECT ON DATABASE complex_migration_db TO app_user;
GRANT CONNECT ON DATABASE complex_migration_db TO reporting_user;
GRANT CONNECT ON DATABASE complex_migration_db TO admin_user;
GRANT USAGE ON SCHEMA public TO app_user;
GRANT USAGE ON SCHEMA public TO reporting_user;
GRANT USAGE ON SCHEMA public TO admin_user;
GRANT SELECT, INSERT, UPDATE ON organizations TO app_user;
GRANT SELECT, INSERT, UPDATE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON employees TO app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO app_user;
GRANT SELECT, INSERT, UPDATE ON performance_reviews TO app_user;
GRANT INSERT ON audit_logs TO app_user;
GRANT SELECT ON organizations_organization_id_seq TO app_user;
GRANT SELECT ON departments_department_id_seq TO app_user;
GRANT SELECT ON employees_employee_id_seq TO app_user;
GRANT SELECT ON projects_project_id_seq TO app_user;
GRANT SELECT ON project_assignments_assignment_id_seq TO app_user;
GRANT SELECT ON performance_reviews_review_id_seq TO app_user;
GRANT SELECT ON audit_logs_log_id_seq TO app_user;
GRANT SELECT ON organizations TO reporting_user;
GRANT SELECT ON departments TO reporting_user;
GRANT SELECT ON employees TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON project_assignments TO reporting_user;
GRANT SELECT ON performance_reviews TO reporting_user;
GRANT SELECT ON audit_logs TO reporting_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO admin_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO admin_user;
GRANT ALL PRIVILEGES ON SCHEMA public TO admin_user;
CREATE INDEX idx_employees_organization_id ON employees(organization_id);
CREATE INDEX idx_employees_department_id ON employees(department_id);
CREATE INDEX idx_employees_email_address ON employees(email_address);
CREATE INDEX idx_employees_employment_status ON employees(employment_status);
CREATE INDEX idx_departments_organization_id ON departments(organization_id);
CREATE INDEX idx_projects_organization_id ON projects(organization_id);
CREATE INDEX idx_projects_department_id ON projects(department_id);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_projects_priority_level ON projects(priority_level);
CREATE INDEX idx_project_assignments_project_id ON project_assignments(project_id);
CREATE INDEX idx_project_assignments_employee_id ON project_assignments(employee_id);
CREATE INDEX idx_performance_reviews_employee_id ON performance_reviews(employee_id);
CREATE INDEX idx_performance_reviews_reviewer_id ON performance_reviews(reviewer_id);
CREATE INDEX idx_performance_reviews_review_date ON performance_reviews(review_date);
CREATE INDEX idx_audit_logs_table_name ON audit_logs(table_name);
CREATE INDEX idx_audit_logs_operation_timestamp ON audit_logs(operation_timestamp);
INSERT INTO organizations (organization_name, organization_description, is_active, country_code, industry_type, employee_count, annual_revenue) VALUES ('Tech Innovations Corp', 'Leading technology solutions provider', TRUE, 'US', 'Technology', 500, 250000000.00);
INSERT INTO departments (organization_id, department_name, department_code, budget_allocation) VALUES (1, 'Engineering', 'ENG', 5000000.00);
INSERT INTO departments (organization_id, department_name, department_code, budget_allocation) VALUES (1, 'Sales', 'SAL', 3000000.00);
INSERT INTO employees (organization_id, department_id, first_name, last_name, email_address, employment_status, hire_date, salary, performance_score) VALUES (1, 1, 'John', 'Doe', 'john.doe@techinnovations.com', 'ACTIVE', '2020-01-15', 120000.00, 4.5);
INSERT INTO employees (organization_id, department_id, first_name, last_name, email_address, employment_status, hire_date, salary, performance_score) VALUES (1, 1, 'Jane', 'Smith', 'jane.smith@techinnovations.com', 'ACTIVE', '2021-03-20', 115000.00, 4.8);
INSERT INTO projects (organization_id, department_id, project_name, project_code, start_date, budget, status, priority_level, project_manager_id) VALUES (1, 1, 'Cloud Migration Initiative', 'CMI-2024', '2024-01-01', 1500000.00, 'ACTIVE', 'HIGH', 1);
INSERT INTO project_assignments (project_id, employee_id, allocation_percentage, role_on_project, assignment_start_date) VALUES (1, 1, 80.00, 'Technical Lead', '2024-01-01');
INSERT INTO project_assignments (project_id, employee_id, allocation_percentage, role_on_project, assignment_start_date) VALUES (1, 2, 60.00, 'Senior Engineer', '2024-01-15');
INSERT INTO performance_reviews (employee_id, reviewer_id, review_date, performance_rating, communication_score, technical_score, teamwork_score, review_comments) VALUES (2, 1, '2024-01-10', 4.5, 4.7, 4.8, 4.6, 'Excellent performance and collaboration with team members');