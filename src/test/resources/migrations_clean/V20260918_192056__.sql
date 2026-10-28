DROP TABLE IF EXISTS employee_project_assignment;
DROP TABLE IF EXISTS project_milestone;
DROP TABLE IF EXISTS employee_skill;
DROP TABLE IF EXISTS skill_category;
DROP TABLE IF EXISTS employee;
DROP TABLE IF EXISTS project;
DROP TABLE IF EXISTS department;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_readonly;
DROP ROLE IF EXISTS app_developer;

CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_developer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE department (
  department_id SERIAL PRIMARY KEY,
  department_name VARCHAR(255) NOT NULL UNIQUE,
  department_code VARCHAR(50) NOT NULL UNIQUE,
  budget_allocation NUMERIC(15, 2) NOT NULL,
  manager_name VARCHAR(255),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project (
  project_id SERIAL PRIMARY KEY,
  project_name VARCHAR(255) NOT NULL UNIQUE,
  project_code VARCHAR(100) NOT NULL UNIQUE,
  department_id INTEGER NOT NULL REFERENCES department(department_id),
  start_date DATE NOT NULL,
  end_date DATE NOT NULL,
  budget NUMERIC(15, 2) NOT NULL,
  status VARCHAR(50) DEFAULT 'PLANNING',
  description TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee (
  employee_id SERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email VARCHAR(255) NOT NULL UNIQUE,
  phone_number VARCHAR(20),
  department_id INTEGER NOT NULL REFERENCES department(department_id),
  hire_date DATE NOT NULL,
  salary NUMERIC(12, 2) NOT NULL,
  employment_status VARCHAR(50) DEFAULT 'ACTIVE',
  manager_id INTEGER REFERENCES employee(employee_id),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE skill_category (
  skill_category_id SERIAL PRIMARY KEY,
  category_name VARCHAR(150) NOT NULL UNIQUE,
  category_description TEXT,
  proficiency_levels INTEGER DEFAULT 5,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_skill (
  employee_skill_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employee(employee_id),
  skill_category_id INTEGER NOT NULL REFERENCES skill_category(skill_category_id),
  proficiency_level INTEGER NOT NULL,
  years_of_experience NUMERIC(5, 2) NOT NULL,
  last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  certification_status VARCHAR(50) DEFAULT 'UNCERTIFIED',
  UNIQUE(employee_id, skill_category_id)
);

CREATE TABLE project_milestone (
  milestone_id SERIAL PRIMARY KEY,
  project_id INTEGER NOT NULL REFERENCES project(project_id),
  milestone_name VARCHAR(255) NOT NULL,
  milestone_description TEXT,
  target_completion_date DATE NOT NULL,
  actual_completion_date DATE,
  completion_percentage INTEGER DEFAULT 0,
  priority_level VARCHAR(50) DEFAULT 'MEDIUM',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_project_assignment (
  assignment_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employee(employee_id),
  project_id INTEGER NOT NULL REFERENCES project(project_id),
  assignment_start_date DATE NOT NULL,
  assignment_end_date DATE,
  allocation_percentage INTEGER NOT NULL,
  role_on_project VARCHAR(100) NOT NULL,
  assignment_status VARCHAR(50) DEFAULT 'ASSIGNED',
  performance_rating NUMERIC(3, 1),
  notes TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(employee_id, project_id, assignment_start_date)
);

CREATE INDEX idx_employee_department ON employee(department_id);
CREATE INDEX idx_employee_email ON employee(email);
CREATE INDEX idx_project_department ON project(department_id);
CREATE INDEX idx_project_status ON project(status);
CREATE INDEX idx_milestone_project ON project_milestone(project_id);
CREATE INDEX idx_milestone_completion ON project_milestone(completion_percentage);
CREATE INDEX idx_skill_employee ON employee_skill(employee_id);
CREATE INDEX idx_skill_category ON employee_skill(skill_category_id);
CREATE INDEX idx_assignment_employee ON employee_project_assignment(employee_id);
CREATE INDEX idx_assignment_project ON employee_project_assignment(project_id);
CREATE INDEX idx_assignment_status ON employee_project_assignment(assignment_status);

GRANT USAGE ON SCHEMA public TO app_admin;
GRANT USAGE ON SCHEMA public TO app_readonly;
GRANT USAGE ON SCHEMA public TO app_developer;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_readonly;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readonly;

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_developer;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO app_developer;

GRANT SELECT ON department TO app_readonly;
GRANT SELECT ON project TO app_readonly;
GRANT SELECT ON employee TO app_readonly;
GRANT SELECT ON skill_category TO app_readonly;
GRANT SELECT ON employee_skill TO app_readonly;
GRANT SELECT ON project_milestone TO app_readonly;
GRANT SELECT ON employee_project_assignment TO app_readonly;

GRANT SELECT, INSERT, UPDATE ON department TO app_developer;
GRANT SELECT, INSERT, UPDATE ON project TO app_developer;
GRANT SELECT, INSERT, UPDATE ON employee TO app_developer;
GRANT SELECT, INSERT, UPDATE ON skill_category TO app_developer;
GRANT SELECT, INSERT, UPDATE ON employee_skill TO app_developer;
GRANT SELECT, INSERT, UPDATE ON project_milestone TO app_developer;
GRANT SELECT, INSERT, UPDATE ON employee_project_assignment TO app_developer;

GRANT USAGE, SELECT ON SEQUENCE department_department_id_seq TO app_developer;
GRANT USAGE, SELECT ON SEQUENCE project_project_id_seq TO app_developer;
GRANT USAGE, SELECT ON SEQUENCE employee_employee_id_seq TO app_developer;
GRANT USAGE, SELECT ON SEQUENCE skill_category_skill_category_id_seq TO app_developer;
GRANT USAGE, SELECT ON SEQUENCE employee_skill_employee_skill_id_seq TO app_developer;
GRANT USAGE, SELECT ON SEQUENCE project_milestone_milestone_id_seq TO app_developer;
GRANT USAGE, SELECT ON SEQUENCE employee_project_assignment_assignment_id_seq TO app_developer;