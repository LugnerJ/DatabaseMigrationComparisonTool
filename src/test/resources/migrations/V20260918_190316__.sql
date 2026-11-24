DROP TABLE IF EXISTS employee_audit CASCADE;
DROP TABLE IF EXISTS department_budget CASCADE;
DROP TABLE IF EXISTS project_allocation CASCADE;
DROP TABLE IF EXISTS employee_skills CASCADE;
DROP TABLE IF EXISTS skill_category CASCADE;
DROP TABLE IF EXISTS project CASCADE;
DROP TABLE IF EXISTS department CASCADE;
DROP TABLE IF EXISTS employee CASCADE;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS audit_user;
DROP USER IF EXISTS report_user;

CREATE TABLE department (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL UNIQUE,
    department_code VARCHAR(50) NOT NULL UNIQUE,
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_email VARCHAR(255),
    budget_year INTEGER,
    fiscal_quarter INTEGER
);

CREATE TABLE employee (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email_address VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(20),
    department_id INTEGER NOT NULL REFERENCES department(department_id),
    hire_date DATE NOT NULL,
    employment_status VARCHAR(50) DEFAULT 'ACTIVE',
    salary_amount NUMERIC(12, 2),
    job_title VARCHAR(150),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_remote BOOLEAN DEFAULT FALSE,
    annual_review_score NUMERIC(5, 2)
);

CREATE TABLE skill_category (
    skill_id SERIAL PRIMARY KEY,
    skill_name VARCHAR(200) NOT NULL UNIQUE,
    skill_description TEXT,
    proficiency_level VARCHAR(50),
    category_name VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_technical BOOLEAN DEFAULT FALSE,
    years_of_experience_required INTEGER
);

CREATE TABLE employee_skills (
    employee_skill_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employee(employee_id),
    skill_id INTEGER NOT NULL REFERENCES skill_category(skill_id),
    proficiency_level VARCHAR(50) NOT NULL,
    years_of_experience NUMERIC(5, 2),
    last_assessed_date DATE,
    certification_status VARCHAR(50),
    UNIQUE(employee_id, skill_id)
);

CREATE TABLE project (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(300) NOT NULL UNIQUE,
    project_code VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    budget_allocation NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'PLANNING',
    department_id INTEGER NOT NULL REFERENCES department(department_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    priority_level INTEGER,
    client_name VARCHAR(255),
    estimated_hours NUMERIC(10, 2)
);

CREATE TABLE project_allocation (
    allocation_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employee(employee_id),
    project_id INTEGER NOT NULL REFERENCES project(project_id),
    allocation_percentage NUMERIC(5, 2) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    hours_allocated NUMERIC(10, 2),
    allocation_status VARCHAR(50) DEFAULT 'ACTIVE',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(employee_id, project_id)
);

CREATE TABLE department_budget (
    budget_id SERIAL PRIMARY KEY,
    department_id INTEGER NOT NULL REFERENCES department(department_id),
    fiscal_year INTEGER NOT NULL,
    fiscal_quarter INTEGER NOT NULL,
    allocated_budget NUMERIC(15, 2) NOT NULL,
    spent_budget NUMERIC(15, 2) DEFAULT 0,
    remaining_budget NUMERIC(15, 2),
    approval_status VARCHAR(50) DEFAULT 'PENDING',
    approved_by VARCHAR(255),
    approval_date TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    notes TEXT,
    UNIQUE(department_id, fiscal_year, fiscal_quarter)
);

CREATE TABLE employee_audit (
    audit_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employee(employee_id),
    action_type VARCHAR(100) NOT NULL,
    changed_column VARCHAR(150),
    old_value TEXT,
    new_value TEXT,
    changed_by VARCHAR(255),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    audit_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45),
    change_reason TEXT
);

CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER audit_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT USAGE ON SCHEMA public TO app_user;
GRANT USAGE ON SCHEMA public TO audit_user;
GRANT USAGE ON SCHEMA public TO report_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON department TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON skill_category TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_skills TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_allocation TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON department_budget TO app_user;

GRANT SELECT ON department TO report_user;
GRANT SELECT ON employee TO report_user;
GRANT SELECT ON skill_category TO report_user;
GRANT SELECT ON employee_skills TO report_user;
GRANT SELECT ON project TO report_user;
GRANT SELECT ON project_allocation TO report_user;
GRANT SELECT ON department_budget TO report_user;

GRANT SELECT, INSERT ON employee_audit TO audit_user;
GRANT SELECT ON department TO audit_user;
GRANT SELECT ON employee TO audit_user;
GRANT SELECT ON skill_category TO audit_user;
GRANT SELECT ON project TO audit_user;
GRANT SELECT ON department_budget TO audit_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO audit_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO report_user;

CREATE INDEX idx_employee_department_id ON employee(department_id);
CREATE INDEX idx_employee_email ON employee(email_address);
CREATE INDEX idx_employee_skills_employee_id ON employee_skills(employee_id);
CREATE INDEX idx_employee_skills_skill_id ON employee_skills(skill_id);
CREATE INDEX idx_project_department_id ON project(department_id);
CREATE INDEX idx_project_status ON project(status);
CREATE INDEX idx_project_allocation_employee_id ON project_allocation(employee_id);
CREATE INDEX idx_project_allocation_project_id ON project_allocation(project_id);
CREATE INDEX idx_department_budget_department_id ON department_budget(department_id);
CREATE INDEX idx_department_budget_fiscal_year ON department_budget(fiscal_year);
CREATE INDEX idx_employee_audit_employee_id ON employee_audit(employee_id);
CREATE INDEX idx_employee_audit_changed_at ON employee_audit(changed_at);

GRANT CONNECT ON DATABASE postgres TO app_user;
GRANT CONNECT ON DATABASE postgres TO audit_user;
GRANT CONNECT ON DATABASE postgres TO report_user;