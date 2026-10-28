DROP DATABASE IF EXISTS advanced_app_db;
CREATE DATABASE advanced_app_db;

DROP USER IF EXISTS app_admin;
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP USER IF EXISTS app_readonly;
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP USER IF EXISTS app_developer;
CREATE USER app_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS organization CASCADE;
CREATE TABLE organization (
  id BIGSERIAL PRIMARY KEY,
  name VARCHAR(255) NOT NULL,
  description TEXT,
  founded_date DATE NOT NULL,
  headquarters_country VARCHAR(100),
  is_active BOOLEAN DEFAULT true,
  created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS department CASCADE;
CREATE TABLE department (
  id BIGSERIAL PRIMARY KEY,
  organization_id BIGINT NOT NULL REFERENCES organization(id),
  department_name VARCHAR(255) NOT NULL,
  department_code VARCHAR(50) UNIQUE NOT NULL,
  manager_email VARCHAR(255),
  budget_allocation NUMERIC(15, 2),
  fiscal_year INTEGER NOT NULL,
  is_operational BOOLEAN DEFAULT true,
  created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS employee CASCADE;
CREATE TABLE employee (
  id BIGSERIAL PRIMARY KEY,
  department_id BIGINT NOT NULL REFERENCES department(id),
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email_address VARCHAR(255) UNIQUE NOT NULL,
  phone_number VARCHAR(20),
  job_title VARCHAR(150),
  employment_status VARCHAR(50) DEFAULT 'active',
  hire_date DATE NOT NULL,
  salary NUMERIC(12, 2),
  performance_rating NUMERIC(3, 1),
  is_remote BOOLEAN DEFAULT false,
  created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS project CASCADE;
CREATE TABLE project (
  id BIGSERIAL PRIMARY KEY,
  organization_id BIGINT NOT NULL REFERENCES organization(id),
  project_name VARCHAR(255) NOT NULL,
  project_description TEXT,
  start_date DATE NOT NULL,
  end_date DATE,
  budget NUMERIC(15, 2),
  status VARCHAR(50) DEFAULT 'planning',
  priority_level VARCHAR(50),
  project_manager_id BIGINT REFERENCES employee(id),
  created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS project_assignment CASCADE;
CREATE TABLE project_assignment (
  id BIGSERIAL PRIMARY KEY,
  project_id BIGINT NOT NULL REFERENCES project(id),
  employee_id BIGINT NOT NULL REFERENCES employee(id),
  assignment_role VARCHAR(150) NOT NULL,
  allocation_percentage NUMERIC(5, 2),
  start_date DATE NOT NULL,
  end_date DATE,
  assignment_status VARCHAR(50) DEFAULT 'active',
  created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(project_id, employee_id)
);

DROP TABLE IF EXISTS skill CASCADE;
CREATE TABLE skill (
  id BIGSERIAL PRIMARY KEY,
  skill_name VARCHAR(200) NOT NULL UNIQUE,
  skill_category VARCHAR(100),
  proficiency_level VARCHAR(50),
  created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS employee_skill CASCADE;
CREATE TABLE employee_skill (
  id BIGSERIAL PRIMARY KEY,
  employee_id BIGINT NOT NULL REFERENCES employee(id),
  skill_id BIGINT NOT NULL REFERENCES skill(id),
  proficiency_rating NUMERIC(3, 1),
  years_of_experience NUMERIC(5, 1),
  last_used_date DATE,
  created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(employee_id, skill_id)
);

DROP TABLE IF EXISTS training_program CASCADE;
CREATE TABLE training_program (
  id BIGSERIAL PRIMARY KEY,
  program_name VARCHAR(255) NOT NULL,
  program_description TEXT,
  duration_hours NUMERIC(8, 2),
  target_skill_id BIGINT REFERENCES skill(id),
  instructor_name VARCHAR(200),
  cost_per_participant NUMERIC(10, 2),
  max_participants INTEGER,
  created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS employee_training CASCADE;
CREATE TABLE employee_training (
  id BIGSERIAL PRIMARY KEY,
  employee_id BIGINT NOT NULL REFERENCES employee(id),
  training_program_id BIGINT NOT NULL REFERENCES training_program(id),
  enrollment_date DATE NOT NULL,
  completion_date DATE,
  assessment_score NUMERIC(5, 2),
  training_status VARCHAR(50) DEFAULT 'enrolled',
  created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS performance_review CASCADE;
CREATE TABLE performance_review (
  id BIGSERIAL PRIMARY KEY,
  employee_id BIGINT NOT NULL REFERENCES employee(id),
  reviewer_id BIGINT REFERENCES employee(id),
  review_period_start DATE NOT NULL,
  review_period_end DATE NOT NULL,
  overall_rating NUMERIC(3, 1),
  technical_competency_score NUMERIC(3, 1),
  communication_score NUMERIC(3, 1),
  teamwork_score NUMERIC(3, 1),
  review_comments TEXT,
  improvement_areas TEXT,
  review_status VARCHAR(50) DEFAULT 'draft',
  created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS leave_request CASCADE;
CREATE TABLE leave_request (
  id BIGSERIAL PRIMARY KEY,
  employee_id BIGINT NOT NULL REFERENCES employee(id),
  leave_type VARCHAR(100) NOT NULL,
  start_date DATE NOT NULL,
  end_date DATE NOT NULL,
  number_of_days NUMERIC(5, 1),
  reason TEXT,
  approver_id BIGINT REFERENCES employee(id),
  request_status VARCHAR(50) DEFAULT 'pending',
  approval_date DATE,
  created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS audit_log CASCADE;
CREATE TABLE audit_log (
  id BIGSERIAL PRIMARY KEY,
  table_name VARCHAR(255) NOT NULL,
  record_id BIGINT NOT NULL,
  operation_type VARCHAR(50) NOT NULL,
  changed_by VARCHAR(255),
  old_values TEXT,
  new_values TEXT,
  operation_timestamp TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS system_notification CASCADE;
CREATE TABLE system_notification (
  id BIGSERIAL PRIMARY KEY,
  recipient_user_id BIGINT,
  notification_type VARCHAR(100) NOT NULL,
  notification_title VARCHAR(255) NOT NULL,
  notification_message TEXT,
  is_read BOOLEAN DEFAULT false,
  action_url VARCHAR(500),
  created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  read_at TIMESTAMP WITHOUT TIME ZONE
);

GRANT CONNECT ON DATABASE advanced_app_db TO app_admin, app_readonly, app_developer;
GRANT USAGE ON SCHEMA public TO app_admin, app_readonly, app_developer;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;

GRANT SELECT ON organization, department, employee, project, project_assignment, skill, employee_skill, training_program, employee_training, performance_review, leave_request, audit_log, system_notification TO app_readonly;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readonly;

GRANT SELECT, INSERT, UPDATE ON organization, department, employee, project, project_assignment, skill, employee_skill, training_program, employee_training, performance_review, leave_request, system_notification TO app_developer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_developer;
GRANT SELECT ON audit_log TO app_developer;