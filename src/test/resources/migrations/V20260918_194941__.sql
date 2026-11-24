DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS role_hierarchy CASCADE;
DROP TABLE IF EXISTS department_employees CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP TABLE IF EXISTS organizations CASCADE;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS app_readonly;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE organizations (
  org_id SERIAL PRIMARY KEY,
  org_name VARCHAR(255) NOT NULL UNIQUE,
  org_code VARCHAR(50) NOT NULL UNIQUE,
  description TEXT,
  founded_date DATE DEFAULT CURRENT_DATE,
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
  project_id SERIAL PRIMARY KEY,
  org_id INTEGER NOT NULL REFERENCES organizations(org_id),
  project_name VARCHAR(255) NOT NULL,
  project_code VARCHAR(100) NOT NULL,
  description TEXT,
  start_date DATE,
  end_date DATE,
  budget NUMERIC(15, 2) DEFAULT 0.00,
  status VARCHAR(50) DEFAULT 'ACTIVE',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT unique_project_code_per_org UNIQUE(org_id, project_code)
);

CREATE TABLE department_employees (
  employee_id SERIAL PRIMARY KEY,
  org_id INTEGER NOT NULL REFERENCES organizations(org_id),
  project_id INTEGER REFERENCES projects(project_id),
  employee_name VARCHAR(255) NOT NULL,
  email_address VARCHAR(255) NOT NULL UNIQUE,
  department_name VARCHAR(100),
  position_title VARCHAR(100),
  employment_status VARCHAR(50) DEFAULT 'ACTIVE',
  salary NUMERIC(12, 2),
  hire_date DATE DEFAULT CURRENT_DATE,
  birth_date DATE,
  phone_number VARCHAR(20),
  address_street VARCHAR(255),
  address_city VARCHAR(100),
  address_state VARCHAR(50),
  address_postal_code VARCHAR(20),
  address_country VARCHAR(100),
  is_manager BOOLEAN DEFAULT FALSE,
  manager_id INTEGER REFERENCES department_employees(employee_id),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE role_hierarchy (
  role_id SERIAL PRIMARY KEY,
  role_name VARCHAR(100) NOT NULL UNIQUE,
  role_description TEXT,
  role_level INTEGER NOT NULL,
  parent_role_id INTEGER REFERENCES role_hierarchy(role_id),
  permission_count INTEGER DEFAULT 0,
  is_system_role BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_permissions (
  permission_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES department_employees(employee_id),
  role_id INTEGER NOT NULL REFERENCES role_hierarchy(role_id),
  org_id INTEGER NOT NULL REFERENCES organizations(org_id),
  can_create BOOLEAN DEFAULT FALSE,
  can_read BOOLEAN DEFAULT TRUE,
  can_update BOOLEAN DEFAULT FALSE,
  can_delete BOOLEAN DEFAULT FALSE,
  can_execute BOOLEAN DEFAULT FALSE,
  can_admin BOOLEAN DEFAULT FALSE,
  permission_scope VARCHAR(100) DEFAULT 'ORGANIZATION',
  effective_from TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  effective_until TIMESTAMP,
  is_revoked BOOLEAN DEFAULT FALSE,
  revoked_at TIMESTAMP,
  revoked_by INTEGER REFERENCES department_employees(employee_id),
  revoke_reason TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT unique_employee_role_org UNIQUE(employee_id, role_id, org_id)
);

CREATE TABLE audit_logs (
  audit_id BIGSERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES department_employees(employee_id),
  org_id INTEGER NOT NULL REFERENCES organizations(org_id),
  action_type VARCHAR(50) NOT NULL,
  table_name VARCHAR(100) NOT NULL,
  record_id INTEGER,
  old_values JSONB,
  new_values JSONB,
  ip_address VARCHAR(50),
  user_agent TEXT,
  status VARCHAR(50) DEFAULT 'SUCCESS',
  error_message TEXT,
  execution_time_ms INTEGER,
  transaction_id VARCHAR(100),
  session_id VARCHAR(100),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_organizations_org_code ON organizations(org_code);
CREATE INDEX idx_organizations_is_active ON organizations(is_active);
CREATE INDEX idx_organizations_created_at ON organizations(created_at);

CREATE INDEX idx_projects_org_id ON projects(org_id);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_projects_start_date ON projects(start_date);

CREATE INDEX idx_employees_org_id ON department_employees(org_id);
CREATE INDEX idx_employees_project_id ON department_employees(project_id);
CREATE INDEX idx_employees_email ON department_employees(email_address);
CREATE INDEX idx_employees_employment_status ON department_employees(employment_status);
CREATE INDEX idx_employees_manager_id ON department_employees(manager_id);

CREATE INDEX idx_role_hierarchy_parent_role_id ON role_hierarchy(parent_role_id);
CREATE INDEX idx_role_hierarchy_is_system_role ON role_hierarchy(is_system_role);

CREATE INDEX idx_user_permissions_employee_id ON user_permissions(employee_id);
CREATE INDEX idx_user_permissions_role_id ON user_permissions(role_id);
CREATE INDEX idx_user_permissions_org_id ON user_permissions(org_id);
CREATE INDEX idx_user_permissions_is_revoked ON user_permissions(is_revoked);
CREATE INDEX idx_user_permissions_effective_dates ON user_permissions(effective_from, effective_until);

CREATE INDEX idx_audit_logs_employee_id ON audit_logs(employee_id);
CREATE INDEX idx_audit_logs_org_id ON audit_logs(org_id);
CREATE INDEX idx_audit_logs_action_type ON audit_logs(action_type);
CREATE INDEX idx_audit_logs_table_name ON audit_logs(table_name);
CREATE INDEX idx_audit_logs_created_at ON audit_logs(created_at);
CREATE INDEX idx_audit_logs_transaction_id ON audit_logs(transaction_id);

GRANT CONNECT ON DATABASE postgres TO app_admin;
GRANT CONNECT ON DATABASE postgres TO app_user;
GRANT CONNECT ON DATABASE postgres TO app_readonly;

GRANT USAGE ON SCHEMA public TO app_admin;
GRANT USAGE ON SCHEMA public TO app_user;
GRANT USAGE ON SCHEMA public TO app_readonly;

GRANT ALL PRIVILEGES ON TABLE organizations TO app_admin;
GRANT ALL PRIVILEGES ON TABLE projects TO app_admin;
GRANT ALL PRIVILEGES ON TABLE department_employees TO app_admin;
GRANT ALL PRIVILEGES ON TABLE role_hierarchy TO app_admin;
GRANT ALL PRIVILEGES ON TABLE user_permissions TO app_admin;
GRANT ALL PRIVILEGES ON TABLE audit_logs TO app_admin;

GRANT SELECT, INSERT, UPDATE ON TABLE organizations TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE department_employees TO app_user;
GRANT SELECT, INSERT ON TABLE audit_logs TO app_user;

GRANT SELECT ON TABLE organizations TO app_readonly;
GRANT SELECT ON TABLE projects TO app_readonly;
GRANT SELECT ON TABLE department_employees TO app_readonly;
GRANT SELECT ON TABLE role_hierarchy TO app_readonly;
GRANT SELECT ON TABLE user_permissions TO app_readonly;
GRANT SELECT ON TABLE audit_logs TO app_readonly;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readonly;

INSERT INTO organizations (org_name, org_code, description, founded_date, is_active) VALUES
  ('Global Tech Solutions', 'GTS', 'International technology consulting firm', '2010-03-15', TRUE),
  ('Enterprise Innovations Inc', 'EII', 'Leading innovation and digital transformation company', '2015-07-22', TRUE),
  ('Digital Futures Corp', 'DFC', 'Next-generation software development company', '2018-01-10', TRUE);

INSERT INTO projects (org_id, project_name, project_code, description, start_date, end_date, budget, status) VALUES
  (1, 'Cloud Migration Initiative', 'PROJ-001', 'Comprehensive migration to cloud infrastructure', '2024-01-15', '2024-12-31', 500000.00, 'ACTIVE'),
  (1, 'Data Analytics Platform', 'PROJ-002', 'Advanced analytics and business intelligence platform', '2024-02-01', '2025-06-30', 750000.00, 'ACTIVE'),
  (2, 'Mobile App Development', 'PROJ-003', 'Native and cross-platform mobile applications', '2024-03-01', '2025-03-31', 450000.00, 'ACTIVE'),
  (3, 'AI Integration Framework', 'PROJ-004', 'Enterprise artificial intelligence integration system', '2024-04-15', '2025-12-31', 1000000.00, 'PLANNING');

INSERT INTO role_hierarchy (role_name, role_description, role_level, parent_role_id, is_system_role) VALUES
  ('System Administrator', 'Full system access and configuration privileges', 1, NULL, TRUE),
  ('Organization Admin', 'Organization-level administrative access', 2, 1, TRUE),
  ('Project Manager', 'Project management and oversight capabilities', 3, 2, FALSE),
  ('Team Lead', 'Team coordination and resource management', 4, 3, FALSE),
  ('Developer', 'Development and code implementation access', 5, 4, FALSE),
  ('Analyst', 'Data analysis and reporting capabilities', 5, 4, FALSE),
  ('Viewer', 'Read-only access to organization data', 6, NULL, FALSE);

INSERT INTO department_employees (org_id, employee_name, email_address, department_name, position_title, employment_status, salary, hire_date, is_manager) VALUES
  (1, 'James Richardson', 'james.richardson@company.com', 'Executive', 'Chief Technology Officer', 'ACTIVE', 250000.00, '2020-06-01', TRUE),
  (1, 'Sarah Mitchell', 'sarah.mitchell@company.com', 'Engineering', 'Senior Engineering Manager', 'ACTIVE', 180000.00, '2019-08-15', TRUE),
  (1, 'Michael Chen', 'michael.chen@company.com', 'Engineering', 'Senior Software Engineer', 'ACTIVE', 160000.00, '2021-02-01', FALSE),
  (2, 'Victoria Hernandez', 'victoria.hernandez@company.com', 'Product', 'Product Director', 'ACTIVE', 195000.00, '2018-11-20', TRUE),
  (2, 'David Thompson', 'david.thompson@company.com', 'Analytics', 'Analytics Lead', 'ACTIVE', 145000.00, '2022-03-10', TRUE),
  (3, 'Jennifer Lee', 'jennifer.lee@company.com', 'Engineering', 'Engineering Lead', 'ACTIVE', 170000.00, '2020-09-05', TRUE);

INSERT INTO user_permissions (employee_id, role_id, org_id, can_create, can_read, can_update, can_delete, can_execute, can_admin) VALUES
  (1, 1, 1, TRUE, TRUE, TRUE, TRUE, TRUE, TRUE),
  (2, 2, 1, TRUE, TRUE, TRUE, TRUE, FALSE, TRUE),
  (3, 5, 1, FALSE, TRUE, TRUE, FALSE, TRUE, FALSE),
  (4, 2, 2, TRUE, TRUE, TRUE, TRUE, FALSE, TRUE),
  (5, 4, 2, TRUE, TRUE, TRUE, FALSE, TRUE, FALSE),
  (6, 2, 3, TRUE, TRUE, TRUE, TRUE, FALSE, TRUE);