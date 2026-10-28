DROP TABLE IF EXISTS employee_audit CASCADE;
DROP TABLE IF EXISTS department_budget CASCADE;
DROP TABLE IF EXISTS project_allocation CASCADE;
DROP TABLE IF EXISTS employee_skills CASCADE;
DROP TABLE IF EXISTS employee_certifications CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_user;
DROP ROLE IF EXISTS app_readonly;

CREATE ROLE app_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE;
CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE;

CREATE TABLE departments (
  department_id SERIAL PRIMARY KEY,
  department_name VARCHAR(255) NOT NULL UNIQUE,
  department_code VARCHAR(10) NOT NULL UNIQUE,
  manager_id INTEGER DEFAULT NULL,
  budget_allocation DECIMAL(15,2) NOT NULL DEFAULT 0.00,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN NOT NULL DEFAULT TRUE,
  location VARCHAR(255) NOT NULL DEFAULT 'Unspecified',
  description TEXT
);

CREATE TABLE employees (
  employee_id SERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email_address VARCHAR(255) NOT NULL UNIQUE,
  phone_number VARCHAR(20),
  date_of_birth DATE,
  hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
  job_title VARCHAR(150) NOT NULL,
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  salary DECIMAL(12,2) NOT NULL,
  employment_status VARCHAR(50) NOT NULL DEFAULT 'ACTIVE',
  manager_id INTEGER REFERENCES employees(employee_id),
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN NOT NULL DEFAULT TRUE,
  years_of_experience DECIMAL(5,2),
  contract_type VARCHAR(50) NOT NULL DEFAULT 'PERMANENT'
);

CREATE TABLE employee_skills (
  skill_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  skill_name VARCHAR(150) NOT NULL,
  proficiency_level VARCHAR(50) NOT NULL,
  years_of_expertise DECIMAL(4,1) DEFAULT 0.0,
  last_updated TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  is_endorsed BOOLEAN NOT NULL DEFAULT FALSE,
  endorsement_count INTEGER NOT NULL DEFAULT 0,
  UNIQUE(employee_id, skill_name)
);

CREATE TABLE employee_certifications (
  certification_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  certification_name VARCHAR(200) NOT NULL,
  issuing_organization VARCHAR(200) NOT NULL,
  issue_date DATE NOT NULL,
  expiry_date DATE,
  certification_code VARCHAR(100) UNIQUE,
  is_active BOOLEAN NOT NULL DEFAULT TRUE,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(employee_id, certification_name, issue_date)
);

CREATE TABLE project_allocation (
  allocation_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  project_name VARCHAR(255) NOT NULL,
  allocation_percentage DECIMAL(5,2) NOT NULL,
  start_date DATE NOT NULL,
  end_date DATE,
  role_on_project VARCHAR(150) NOT NULL,
  status VARCHAR(50) NOT NULL DEFAULT 'ACTIVE',
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  notes TEXT,
  UNIQUE(employee_id, project_name, start_date)
);

CREATE TABLE department_budget (
  budget_id SERIAL PRIMARY KEY,
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  fiscal_year INTEGER NOT NULL,
  budget_amount DECIMAL(15,2) NOT NULL,
  spent_amount DECIMAL(15,2) NOT NULL DEFAULT 0.00,
  projected_amount DECIMAL(15,2) NOT NULL DEFAULT 0.00,
  budget_status VARCHAR(50) NOT NULL DEFAULT 'PLANNED',
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  approved_by INTEGER REFERENCES employees(employee_id),
  approval_date TIMESTAMP,
  UNIQUE(department_id, fiscal_year)
);

CREATE TABLE employee_audit (
  audit_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  audit_action VARCHAR(100) NOT NULL,
  old_values JSONB,
  new_values JSONB,
  changed_by VARCHAR(255) NOT NULL,
  audit_timestamp TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  ip_address VARCHAR(45),
  session_id VARCHAR(255)
);

CREATE INDEX idx_employees_department ON employees(department_id);
CREATE INDEX idx_employees_email ON employees(email_address);
CREATE INDEX idx_employees_hire_date ON employees(hire_date);
CREATE INDEX idx_employees_status ON employees(employment_status);
CREATE INDEX idx_employee_skills_emp ON employee_skills(employee_id);
CREATE INDEX idx_employee_skills_name ON employee_skills(skill_name);
CREATE INDEX idx_certifications_emp ON employee_certifications(employee_id);
CREATE INDEX idx_certifications_org ON employee_certifications(issuing_organization);
CREATE INDEX idx_project_allocation_emp ON project_allocation(employee_id);
CREATE INDEX idx_project_allocation_status ON project_allocation(status);
CREATE INDEX idx_department_budget_dept ON department_budget(department_id);
CREATE INDEX idx_department_budget_year ON department_budget(fiscal_year);
CREATE INDEX idx_employee_audit_emp ON employee_audit(employee_id);
CREATE INDEX idx_employee_audit_timestamp ON employee_audit(audit_timestamp);

GRANT USAGE ON SCHEMA public TO app_readonly, app_user, app_admin;

GRANT SELECT ON departments TO app_readonly;
GRANT SELECT ON employees TO app_readonly;
GRANT SELECT ON employee_skills TO app_readonly;
GRANT SELECT ON employee_certifications TO app_readonly;
GRANT SELECT ON project_allocation TO app_readonly;
GRANT SELECT ON department_budget TO app_readonly;
GRANT SELECT ON employee_audit TO app_readonly;

GRANT SELECT, INSERT, UPDATE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON employees TO app_user;
GRANT SELECT, INSERT, UPDATE ON employee_skills TO app_user;
GRANT SELECT, INSERT, UPDATE ON employee_certifications TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_allocation TO app_user;
GRANT SELECT, INSERT, UPDATE ON department_budget TO app_user;
GRANT SELECT ON employee_audit TO app_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_skills TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_certifications TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_allocation TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON department_budget TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_audit TO app_admin;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;

ALTER TABLE departments ADD CONSTRAINT chk_budget_allocation CHECK (budget_allocation >= 0.00);
ALTER TABLE employees ADD CONSTRAINT chk_salary CHECK (salary > 0.00);
ALTER TABLE employee_skills ADD CONSTRAINT chk_proficiency CHECK (proficiency_level IN ('BEGINNER', 'INTERMEDIATE', 'ADVANCED', 'EXPERT'));
ALTER TABLE employee_certifications ADD CONSTRAINT chk_dates CHECK (expiry_date IS NULL OR expiry_date >= issue_date);
ALTER TABLE project_allocation ADD CONSTRAINT chk_allocation_percentage CHECK (allocation_percentage > 0 AND allocation_percentage <= 100);
ALTER TABLE project_allocation ADD CONSTRAINT chk_dates_proj CHECK (end_date IS NULL OR end_date >= start_date);
ALTER TABLE department_budget ADD CONSTRAINT chk_budget_amount CHECK (budget_amount >= 0.00);

COMMENT ON TABLE employees IS 'Stores employee information including personal details, employment status, and organizational relationships';
COMMENT ON TABLE departments IS 'Contains department information, budget allocations, and hierarchical structure';
COMMENT ON TABLE employee_skills IS 'Tracks employee technical and professional skills with proficiency levels';
COMMENT ON TABLE employee_certifications IS 'Maintains records of professional certifications and credentials';
COMMENT ON TABLE project_allocation IS 'Documents employee allocation to projects with percentages and timeline';
COMMENT ON TABLE department_budget IS 'Manages departmental budgets across fiscal years with spending tracking';
COMMENT ON TABLE employee_audit IS 'Provides audit trail for employee data changes for compliance purposes';