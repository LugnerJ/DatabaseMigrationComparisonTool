DROP DATABASE IF EXISTS complex_migration_db;
CREATE DATABASE complex_migration_db;

DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS app_readonly;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS employee_training CASCADE;
DROP TABLE IF EXISTS training_program CASCADE;
DROP TABLE IF EXISTS resource_allocation CASCADE;
DROP TABLE IF EXISTS audit_log CASCADE;
DROP TABLE IF EXISTS performance_review CASCADE;
DROP TABLE IF EXISTS salary_history CASCADE;
DROP TABLE IF EXISTS employee_project CASCADE;
DROP TABLE IF EXISTS project CASCADE;
DROP TABLE IF EXISTS employee CASCADE;
DROP TABLE IF EXISTS department CASCADE;

CREATE TABLE department (
  department_id SERIAL PRIMARY KEY,
  department_name VARCHAR(255) NOT NULL UNIQUE,
  department_code VARCHAR(10) NOT NULL UNIQUE,
  budget_amount NUMERIC(15, 2) NOT NULL DEFAULT 0,
  manager_id INTEGER,
  established_date DATE NOT NULL DEFAULT CURRENT_DATE,
  description TEXT,
  is_active BOOLEAN NOT NULL DEFAULT true,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee (
  employee_id SERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email_address VARCHAR(255) NOT NULL UNIQUE,
  phone_number VARCHAR(20),
  hire_date DATE NOT NULL,
  department_id INTEGER NOT NULL REFERENCES department(department_id),
  job_title VARCHAR(150) NOT NULL,
  salary NUMERIC(12, 2) NOT NULL,
  employment_status VARCHAR(50) NOT NULL DEFAULT 'ACTIVE',
  manager_id INTEGER,
  birth_date DATE,
  is_full_time BOOLEAN NOT NULL DEFAULT true,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_employee_manager FOREIGN KEY (manager_id) REFERENCES employee(employee_id) ON DELETE RESTRICT
);

CREATE TABLE project (
  project_id SERIAL PRIMARY KEY,
  project_name VARCHAR(255) NOT NULL,
  project_code VARCHAR(20) NOT NULL UNIQUE,
  description TEXT,
  start_date DATE NOT NULL,
  end_date DATE,
  department_id INTEGER NOT NULL REFERENCES department(department_id),
  budget NUMERIC(15, 2) NOT NULL DEFAULT 0,
  status VARCHAR(50) NOT NULL DEFAULT 'PLANNING',
  project_manager_id INTEGER REFERENCES employee(employee_id) ON DELETE RESTRICT,
  priority_level VARCHAR(20) NOT NULL DEFAULT 'MEDIUM',
  client_name VARCHAR(255),
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_project (
  assignment_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employee(employee_id) ON DELETE RESTRICT,
  project_id INTEGER NOT NULL REFERENCES project(project_id) ON DELETE RESTRICT,
  role_on_project VARCHAR(100) NOT NULL,
  allocation_percentage NUMERIC(5, 2) NOT NULL DEFAULT 100,
  start_date DATE NOT NULL DEFAULT CURRENT_DATE,
  end_date DATE,
  is_active BOOLEAN NOT NULL DEFAULT true,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(employee_id, project_id)
);

CREATE TABLE salary_history (
  salary_history_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employee(employee_id) ON DELETE RESTRICT,
  previous_salary NUMERIC(12, 2) NOT NULL,
  new_salary NUMERIC(12, 2) NOT NULL,
  effective_date DATE NOT NULL,
  reason_for_change VARCHAR(255),
  approved_by_id INTEGER REFERENCES employee(employee_id) ON DELETE RESTRICT,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE performance_review (
  review_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employee(employee_id) ON DELETE RESTRICT,
  reviewer_id INTEGER NOT NULL REFERENCES employee(employee_id) ON DELETE RESTRICT,
  review_date DATE NOT NULL DEFAULT CURRENT_DATE,
  rating NUMERIC(3, 1) NOT NULL,
  comments TEXT,
  strengths TEXT,
  areas_for_improvement TEXT,
  next_review_date DATE,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_log (
  audit_id SERIAL PRIMARY KEY,
  table_name VARCHAR(100) NOT NULL,
  record_id INTEGER NOT NULL,
  action_type VARCHAR(50) NOT NULL,
  changed_columns TEXT,
  old_values TEXT,
  new_values TEXT,
  performed_by VARCHAR(100),
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE resource_allocation (
  allocation_id SERIAL PRIMARY KEY,
  project_id INTEGER NOT NULL REFERENCES project(project_id) ON DELETE RESTRICT,
  resource_type VARCHAR(100) NOT NULL,
  quantity NUMERIC(10, 2) NOT NULL,
  unit_cost NUMERIC(12, 2) NOT NULL DEFAULT 0,
  allocation_date DATE NOT NULL DEFAULT CURRENT_DATE,
  expected_release_date DATE,
  status VARCHAR(50) NOT NULL DEFAULT 'ALLOCATED',
  notes TEXT,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE training_program (
  program_id SERIAL PRIMARY KEY,
  program_name VARCHAR(255) NOT NULL UNIQUE,
  description TEXT,
  duration_hours INTEGER NOT NULL,
  cost_per_person NUMERIC(10, 2) NOT NULL DEFAULT 0,
  start_date DATE NOT NULL,
  end_date DATE,
  instructor_name VARCHAR(255),
  program_status VARCHAR(50) NOT NULL DEFAULT 'SCHEDULED',
  capacity INTEGER NOT NULL DEFAULT 30,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_training (
  enrollment_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employee(employee_id) ON DELETE RESTRICT,
  program_id INTEGER NOT NULL REFERENCES training_program(program_id) ON DELETE RESTRICT,
  enrollment_date DATE NOT NULL DEFAULT CURRENT_DATE,
  completion_date DATE,
  status VARCHAR(50) NOT NULL DEFAULT 'ENROLLED',
  score NUMERIC(5, 2),
  certificate_issued BOOLEAN NOT NULL DEFAULT false,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(employee_id, program_id)
);

CREATE INDEX idx_employee_department ON employee(department_id);
CREATE INDEX idx_employee_email ON employee(email_address);
CREATE INDEX idx_employee_hire_date ON employee(hire_date);
CREATE INDEX idx_project_department ON project(department_id);
CREATE INDEX idx_project_status ON project(status);
CREATE INDEX idx_project_start_date ON project(start_date);
CREATE INDEX idx_employee_project_employee ON employee_project(employee_id);
CREATE INDEX idx_employee_project_project ON employee_project(project_id);
CREATE INDEX idx_salary_history_employee ON salary_history(employee_id);
CREATE INDEX idx_performance_review_employee ON performance_review(employee_id);
CREATE INDEX idx_performance_review_reviewer ON performance_review(reviewer_id);
CREATE INDEX idx_audit_log_table_record ON audit_log(table_name, record_id);
CREATE INDEX idx_audit_log_created ON audit_log(created_at);
CREATE INDEX idx_resource_allocation_project ON resource_allocation(project_id);
CREATE INDEX idx_training_program_status ON training_program(program_status);
CREATE INDEX idx_employee_training_employee ON employee_training(employee_id);
CREATE INDEX idx_employee_training_program ON employee_training(program_id);

GRANT USAGE ON SCHEMA public TO app_admin, app_user, app_readonly;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_readonly;
GRANT CONNECT ON DATABASE complex_migration_db TO app_admin, app_user, app_readonly;