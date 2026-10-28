DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_roles CASCADE;
DROP TABLE IF EXISTS permissions CASCADE;
DROP TABLE IF EXISTS role_hierarchy CASCADE;
DROP TABLE IF EXISTS department_budgets CASCADE;
DROP TABLE IF EXISTS employee_assignments CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS organizations CASCADE;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS app_readonly;
DROP USER IF EXISTS app_readwrite;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readwrite WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE organizations (
  organization_id BIGSERIAL PRIMARY KEY,
  organization_name VARCHAR(255) NOT NULL UNIQUE,
  organization_code VARCHAR(50) NOT NULL UNIQUE,
  country_code CHAR(2) NOT NULL,
  industry_type VARCHAR(100) NOT NULL,
  founded_year INTEGER CHECK (founded_year > 1800 AND founded_year <= EXTRACT(YEAR FROM CURRENT_DATE)),
  total_employees INTEGER DEFAULT 0,
  active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  metadata JSONB DEFAULT '{}'::jsonb
);

CREATE TABLE departments (
  department_id BIGSERIAL PRIMARY KEY,
  organization_id BIGINT NOT NULL REFERENCES organizations(organization_id),
  department_name VARCHAR(255) NOT NULL,
  department_code VARCHAR(50) NOT NULL,
  manager_id BIGINT,
  budget_allocation NUMERIC(15,2) DEFAULT 0,
  headcount_limit INTEGER DEFAULT 50,
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(organization_id, department_code)
);

CREATE TABLE employees (
  employee_id BIGSERIAL PRIMARY KEY,
  organization_id BIGINT NOT NULL REFERENCES organizations(organization_id),
  department_id BIGINT REFERENCES departments(department_id),
  employee_code VARCHAR(50) NOT NULL,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email_address VARCHAR(255) NOT NULL UNIQUE,
  phone_number VARCHAR(20),
  date_of_birth DATE,
  hire_date DATE NOT NULL,
  employment_status VARCHAR(50) DEFAULT 'ACTIVE',
  job_title VARCHAR(150),
  salary_grade VARCHAR(20),
  base_salary NUMERIC(12,2),
  is_manager BOOLEAN DEFAULT FALSE,
  manager_id BIGINT REFERENCES employees(employee_id),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(organization_id, employee_code)
);

CREATE TABLE employee_assignments (
  assignment_id BIGSERIAL PRIMARY KEY,
  employee_id BIGINT NOT NULL REFERENCES employees(employee_id),
  department_id BIGINT NOT NULL REFERENCES departments(department_id),
  assignment_type VARCHAR(50) NOT NULL,
  assignment_percentage NUMERIC(5,2) DEFAULT 100,
  start_date DATE NOT NULL,
  end_date DATE,
  is_primary BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE department_budgets (
  budget_id BIGSERIAL PRIMARY KEY,
  department_id BIGINT NOT NULL REFERENCES departments(department_id),
  fiscal_year INTEGER NOT NULL,
  annual_budget NUMERIC(15,2) NOT NULL,
  allocated_amount NUMERIC(15,2) DEFAULT 0,
  spent_amount NUMERIC(15,2) DEFAULT 0,
  remaining_budget NUMERIC(15,2) GENERATED ALWAYS AS (annual_budget - spent_amount) STORED,
  budget_status VARCHAR(50) DEFAULT 'DRAFT',
  approved_by BIGINT REFERENCES employees(employee_id),
  approved_date TIMESTAMP WITH TIME ZONE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(department_id, fiscal_year)
);

CREATE TABLE permissions (
  permission_id BIGSERIAL PRIMARY KEY,
  permission_code VARCHAR(100) NOT NULL UNIQUE,
  permission_name VARCHAR(255) NOT NULL,
  permission_description TEXT,
  resource_type VARCHAR(100) NOT NULL,
  action_type VARCHAR(50) NOT NULL,
  is_system_permission BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE role_hierarchy (
  role_id BIGSERIAL PRIMARY KEY,
  organization_id BIGINT NOT NULL REFERENCES organizations(organization_id),
  role_name VARCHAR(100) NOT NULL,
  role_description TEXT,
  role_level INTEGER DEFAULT 1,
  parent_role_id BIGINT REFERENCES role_hierarchy(role_id),
  is_system_role BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(organization_id, role_name)
);

CREATE TABLE user_roles (
  user_role_id BIGSERIAL PRIMARY KEY,
  employee_id BIGINT NOT NULL REFERENCES employees(employee_id),
  role_id BIGINT NOT NULL REFERENCES role_hierarchy(role_id),
  permission_id BIGINT NOT NULL REFERENCES permissions(permission_id),
  granted_by BIGINT REFERENCES employees(employee_id),
  granted_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  effective_from DATE DEFAULT CURRENT_DATE,
  effective_to DATE,
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(employee_id, role_id, permission_id)
);

CREATE TABLE audit_logs (
  audit_id BIGSERIAL PRIMARY KEY,
  entity_type VARCHAR(100) NOT NULL,
  entity_id BIGINT NOT NULL,
  action_type VARCHAR(50) NOT NULL,
  action_description TEXT,
  changed_by BIGINT REFERENCES employees(employee_id),
  old_values JSONB DEFAULT '{}'::jsonb,
  new_values JSONB DEFAULT '{}'::jsonb,
  ip_address VARCHAR(45),
  user_agent TEXT,
  change_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_organizations_active ON organizations(active);
CREATE INDEX idx_organizations_country ON organizations(country_code);
CREATE INDEX idx_departments_organization ON departments(organization_id);
CREATE INDEX idx_departments_manager ON departments(manager_id);
CREATE INDEX idx_employees_organization ON employees(organization_id);
CREATE INDEX idx_employees_department ON employees(department_id);
CREATE INDEX idx_employees_email ON employees(email_address);
CREATE INDEX idx_employees_manager ON employees(manager_id);
CREATE INDEX idx_employees_hire_date ON employees(hire_date);
CREATE INDEX idx_employee_assignments_employee ON employee_assignments(employee_id);
CREATE INDEX idx_employee_assignments_department ON employee_assignments(department_id);
CREATE INDEX idx_employee_assignments_dates ON employee_assignments(start_date, end_date);
CREATE INDEX idx_department_budgets_department ON department_budgets(department_id);
CREATE INDEX idx_department_budgets_fiscal_year ON department_budgets(fiscal_year);
CREATE INDEX idx_permissions_code ON permissions(permission_code);
CREATE INDEX idx_permissions_resource ON permissions(resource_type);
CREATE INDEX idx_role_hierarchy_org ON role_hierarchy(organization_id);
CREATE INDEX idx_role_hierarchy_parent ON role_hierarchy(parent_role_id);
CREATE INDEX idx_user_roles_employee ON user_roles(employee_id);
CREATE INDEX idx_user_roles_role ON user_roles(role_id);
CREATE INDEX idx_user_roles_active ON user_roles(is_active);
CREATE INDEX idx_audit_logs_entity ON audit_logs(entity_type, entity_id);
CREATE INDEX idx_audit_logs_timestamp ON audit_logs(change_timestamp);
CREATE INDEX idx_audit_logs_changed_by ON audit_logs(changed_by);

GRANT USAGE ON SCHEMA public TO migration_admin, app_readonly, app_readwrite;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_readonly;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_readwrite;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO app_readwrite;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin;

ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT ON TABLES TO app_readonly;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT, INSERT, UPDATE, DELETE ON TABLES TO app_readwrite;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT USAGE ON SEQUENCES TO app_readwrite;