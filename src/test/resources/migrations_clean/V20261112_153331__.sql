DROP VIEW IF EXISTS v_active_assignments;
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS app_service;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_reader;
DROP ROLE IF EXISTS app_owner;
CREATE ROLE app_owner NOLOGIN;
CREATE ROLE app_reader NOLOGIN;
CREATE ROLE app_writer NOLOGIN;
CREATE ROLE app_service LOGIN PASSWORD 'iAmAHighlySecure!Password!1' VALID UNTIL '2030-12-31' CONNECTION LIMIT 25;
GRANT app_reader TO app_writer;
GRANT app_writer TO app_service;
CREATE TABLE departments (
  id BIGSERIAL PRIMARY KEY,
  code VARCHAR(16) NOT NULL UNIQUE,
  name VARCHAR(120) NOT NULL,
  budget NUMERIC(14,2) NOT NULL DEFAULT 0 CHECK (budget >= 0),
  created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT departments_code_format CHECK (code ~ '^[A-Z]{2,16}$')
);
CREATE TABLE employees (
  id BIGSERIAL PRIMARY KEY,
  department_id BIGINT NOT NULL,
  email VARCHAR(255) NOT NULL UNIQUE,
  first_name VARCHAR(80) NOT NULL,
  last_name VARCHAR(80) NOT NULL,
  hired_on DATE NOT NULL DEFAULT CURRENT_DATE,
  monthly_salary NUMERIC(12,2) NOT NULL CHECK (monthly_salary > 0),
  is_active BOOLEAN NOT NULL DEFAULT TRUE,
  profile JSONB NOT NULL DEFAULT '{}'::JSONB,
  created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT employees_email_format CHECK (email LIKE '%@%.%')
);
CREATE TABLE projects (
  id BIGSERIAL PRIMARY KEY,
  department_id BIGINT NOT NULL,
  title VARCHAR(200) NOT NULL,
  status VARCHAR(20) NOT NULL DEFAULT 'planned',
  start_date DATE NOT NULL,
  end_date DATE,
  budget NUMERIC(14,2) NOT NULL DEFAULT 0 CHECK (budget >= 0),
  created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT projects_status_valid CHECK (status IN ('planned', 'active', 'on_hold', 'completed', 'cancelled')),
  CONSTRAINT projects_dates_valid CHECK (end_date IS NULL OR end_date >= start_date)
);
CREATE TABLE project_assignments (
  id BIGSERIAL PRIMARY KEY,
  project_id BIGINT NOT NULL,
  employee_id BIGINT NOT NULL,
  role_name VARCHAR(60) NOT NULL DEFAULT 'contributor',
  allocation_percent SMALLINT NOT NULL CHECK (allocation_percent BETWEEN 1 AND 100),
  assigned_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT project_assignments_unique UNIQUE (project_id, employee_id)
);
CREATE TABLE audit_log (
  id BIGSERIAL PRIMARY KEY,
  entity_name VARCHAR(60) NOT NULL,
  entity_id BIGINT NOT NULL,
  action VARCHAR(10) NOT NULL,
  performed_by VARCHAR(255) NOT NULL DEFAULT CURRENT_USER,
  payload JSONB NOT NULL DEFAULT '{}'::JSONB,
  performed_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT audit_log_action_valid CHECK (action IN ('INSERT', 'UPDATE', 'DELETE'))
);
ALTER TABLE employees ADD CONSTRAINT fk_employees_department FOREIGN KEY (department_id) REFERENCES departments (id) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE projects ADD CONSTRAINT fk_projects_department FOREIGN KEY (department_id) REFERENCES departments (id) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE project_assignments ADD CONSTRAINT fk_assignments_project FOREIGN KEY (project_id) REFERENCES projects (id) ON DELETE CASCADE ON UPDATE CASCADE;
ALTER TABLE project_assignments ADD CONSTRAINT fk_assignments_employee FOREIGN KEY (employee_id) REFERENCES employees (id) ON DELETE CASCADE ON UPDATE CASCADE;
ALTER TABLE employees ADD COLUMN IF NOT EXISTS middle_name VARCHAR(80);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS description TEXT;
CREATE INDEX idx_employees_department ON employees (department_id);
CREATE INDEX idx_employees_profile_gin ON employees USING GIN (profile);
CREATE INDEX idx_employees_active_lastname ON employees (last_name) WHERE is_active;
CREATE INDEX idx_projects_department_status ON projects (department_id, status);
CREATE INDEX idx_assignments_employee ON project_assignments (employee_id);
CREATE INDEX idx_audit_entity ON audit_log (entity_name, entity_id);
INSERT INTO departments (code, name, budget) VALUES ('ENG', 'Engineering', 500000.00), ('OPS', 'Operations', 250000.00), ('HR', 'Human Resources', 120000.00);
INSERT INTO employees (department_id, email, first_name, last_name, monthly_salary, profile) VALUES ((SELECT id FROM departments WHERE code = 'ENG'), 'ada.lovelace@example.com', 'Ada', 'Lovelace', 9500.00, '{"skills": ["math", "analysis"], "level": "principal"}'), ((SELECT id FROM departments WHERE code = 'ENG'), 'alan.turing@example.com', 'Alan', 'Turing', 9200.00, '{"skills": ["cryptography", "algorithms"], "level": "senior"}'), ((SELECT id FROM departments WHERE code = 'OPS'), 'grace.hopper@example.com', 'Grace', 'Hopper', 8700.00, '{"skills": ["compilers", "logistics"], "level": "lead"}'), ((SELECT id FROM departments WHERE code = 'HR'), 'mary.jackson@example.com', 'Mary', 'Jackson', 6100.00, '{"skills": ["recruiting"], "level": "specialist"}');
INSERT INTO projects (department_id, title, status, start_date, end_date, budget, description) VALUES ((SELECT id FROM departments WHERE code = 'ENG'), 'Analytical Engine Revival', 'active', DATE '2026-01-15', NULL, 180000.00, 'Modernize the computation core and tooling.'), ((SELECT id FROM departments WHERE code = 'OPS'), 'Global Logistics Upgrade', 'planned', DATE '2026-03-01', DATE '2027-02-28', 95000.00, 'Replace legacy shipment tracking.');
INSERT INTO project_assignments (project_id, employee_id, role_name, allocation_percent) VALUES ((SELECT id FROM projects WHERE title = 'Analytical Engine Revival'), (SELECT id FROM employees WHERE email = 'ada.lovelace@example.com'), 'lead architect', 60), ((SELECT id FROM projects WHERE title = 'Analytical Engine Revival'), (SELECT id FROM employees WHERE email = 'alan.turing@example.com'), 'contributor', 40), ((SELECT id FROM projects WHERE title = 'Global Logistics Upgrade'), (SELECT id FROM employees WHERE email = 'grace.hopper@example.com'), 'project owner', 75);
CREATE VIEW v_active_assignments AS SELECT pa.id AS assignment_id, p.title AS project_title, p.status AS project_status, e.first_name || ' ' || e.last_name AS employee_name, d.code AS department_code, pa.role_name, pa.allocation_percent, pa.assigned_at FROM project_assignments pa INNER JOIN projects p ON p.id = pa.project_id INNER JOIN employees e ON e.id = pa.employee_id INNER JOIN departments d ON d.id = e.department_id WHERE e.is_active = TRUE AND p.status IN ('planned', 'active');
REVOKE ALL ON departments FROM PUBLIC;
REVOKE ALL ON employees FROM PUBLIC;
REVOKE ALL ON projects FROM PUBLIC;
REVOKE ALL ON project_assignments FROM PUBLIC;
REVOKE ALL ON audit_log FROM PUBLIC;
GRANT ALL PRIVILEGES ON departments, employees, projects, project_assignments, audit_log TO app_owner;
GRANT SELECT ON departments, employees, projects, project_assignments, audit_log, v_active_assignments TO app_reader;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments, employees, projects, project_assignments TO app_writer;
GRANT SELECT, INSERT ON audit_log TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE departments_id_seq, employees_id_seq, projects_id_seq, project_assignments_id_seq, audit_log_id_seq TO app_writer;
GRANT SELECT ON v_active_assignments TO app_writer;