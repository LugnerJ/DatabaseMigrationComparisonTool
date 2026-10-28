DROP DATABASE IF EXISTS complex_migration_db;
CREATE DATABASE complex_migration_db;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS read_only_user;
DROP USER IF EXISTS admin_user;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
DROP TABLE IF EXISTS training_courses;
DROP TABLE IF EXISTS benefits_enrollment;
DROP TABLE IF EXISTS salary_information;
DROP TABLE IF EXISTS performance_metrics;
DROP TABLE IF EXISTS task_tracking;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_records;
DROP TABLE IF EXISTS department_information;
DROP TABLE IF EXISTS organization_details;
DROP TABLE IF EXISTS user_accounts;
CREATE TABLE user_accounts (
  user_id SERIAL PRIMARY KEY,
  username VARCHAR(128) NOT NULL UNIQUE,
  email VARCHAR(255) NOT NULL UNIQUE,
  first_name VARCHAR(100),
  last_name VARCHAR(100),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE,
  phone_number VARCHAR(20)
);
CREATE TABLE organization_details (
  org_id SERIAL PRIMARY KEY,
  organization_name VARCHAR(255) NOT NULL UNIQUE,
  headquarters_location VARCHAR(255),
  established_year INTEGER,
  total_employees INTEGER DEFAULT 0,
  industry_sector VARCHAR(100),
  website_url VARCHAR(500),
  contact_email VARCHAR(255),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE department_information (
  dept_id SERIAL PRIMARY KEY,
  org_id INTEGER NOT NULL REFERENCES organization_details(org_id),
  department_name VARCHAR(150) NOT NULL,
  department_code VARCHAR(50) UNIQUE,
  budget_allocated NUMERIC(15, 2) DEFAULT 0.00,
  manager_user_id INTEGER REFERENCES user_accounts(user_id),
  location VARCHAR(255),
  established_date DATE,
  description TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employee_records (
  employee_id SERIAL PRIMARY KEY,
  user_id INTEGER NOT NULL UNIQUE REFERENCES user_accounts(user_id),
  org_id INTEGER NOT NULL REFERENCES organization_details(org_id),
  dept_id INTEGER NOT NULL REFERENCES department_information(dept_id),
  employee_code VARCHAR(50) UNIQUE NOT NULL,
  job_title VARCHAR(150),
  employment_type VARCHAR(50),
  hire_date DATE NOT NULL,
  manager_employee_id INTEGER REFERENCES employee_records(employee_id),
  work_email VARCHAR(255),
  office_location VARCHAR(255),
  employment_status VARCHAR(50) DEFAULT 'active',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
  project_id SERIAL PRIMARY KEY,
  org_id INTEGER NOT NULL REFERENCES organization_details(org_id),
  project_name VARCHAR(255) NOT NULL,
  project_code VARCHAR(100) UNIQUE,
  description TEXT,
  start_date DATE NOT NULL,
  end_date DATE,
  project_lead_employee_id INTEGER NOT NULL REFERENCES employee_records(employee_id),
  budget NUMERIC(15, 2) DEFAULT 0.00,
  status VARCHAR(50) DEFAULT 'planning',
  priority_level VARCHAR(50),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_tracking (
  task_id SERIAL PRIMARY KEY,
  project_id INTEGER NOT NULL REFERENCES project_assignments(project_id),
  assigned_to_employee_id INTEGER NOT NULL REFERENCES employee_records(employee_id),
  task_title VARCHAR(300) NOT NULL,
  task_description TEXT,
  start_date DATE,
  due_date DATE NOT NULL,
  completion_date DATE,
  priority_level VARCHAR(50) DEFAULT 'medium',
  task_status VARCHAR(50) DEFAULT 'not_started',
  estimated_hours NUMERIC(10, 2),
  actual_hours NUMERIC(10, 2),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE performance_metrics (
  metric_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employee_records(employee_id),
  evaluation_period VARCHAR(50) NOT NULL,
  productivity_score NUMERIC(5, 2),
  quality_score NUMERIC(5, 2),
  teamwork_score NUMERIC(5, 2),
  communication_score NUMERIC(5, 2),
  overall_rating NUMERIC(5, 2),
  evaluator_employee_id INTEGER REFERENCES employee_records(employee_id),
  comments TEXT,
  evaluation_date DATE NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE salary_information (
  salary_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employee_records(employee_id),
  base_salary NUMERIC(15, 2) NOT NULL,
  currency_code VARCHAR(3) DEFAULT 'USD',
  pay_frequency VARCHAR(50) DEFAULT 'monthly',
  effective_date DATE NOT NULL,
  salary_band VARCHAR(100),
  bonus_percentage NUMERIC(5, 2) DEFAULT 0.00,
  allowances NUMERIC(15, 2) DEFAULT 0.00,
  deductions NUMERIC(15, 2) DEFAULT 0.00,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE benefits_enrollment (
  benefit_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employee_records(employee_id),
  health_insurance_plan VARCHAR(200),
  dental_plan VARCHAR(200),
  vision_plan VARCHAR(200),
  retirement_plan VARCHAR(200),
  life_insurance_coverage NUMERIC(15, 2),
  enrollment_date DATE NOT NULL,
  effective_date DATE NOT NULL,
  cancellation_date DATE,
  enrollment_status VARCHAR(50) DEFAULT 'active',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE training_courses (
  course_id SERIAL PRIMARY KEY,
  org_id INTEGER NOT NULL REFERENCES organization_details(org_id),
  course_name VARCHAR(255) NOT NULL,
  course_code VARCHAR(100) UNIQUE,
  description TEXT,
  course_duration_hours NUMERIC(10, 2),
  instructor_name VARCHAR(200),
  course_category VARCHAR(100),
  course_level VARCHAR(50),
  start_date DATE,
  end_date DATE,
  max_participants INTEGER,
  current_enrollment INTEGER DEFAULT 0,
  course_status VARCHAR(50) DEFAULT 'scheduled',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE INDEX idx_user_accounts_username ON user_accounts(username);
CREATE INDEX idx_user_accounts_email ON user_accounts(email);
CREATE INDEX idx_employee_records_org_id ON employee_records(org_id);
CREATE INDEX idx_employee_records_dept_id ON employee_records(dept_id);
CREATE INDEX idx_employee_records_user_id ON employee_records(user_id);
CREATE INDEX idx_department_information_org_id ON department_information(org_id);
CREATE INDEX idx_project_assignments_org_id ON project_assignments(org_id);
CREATE INDEX idx_project_assignments_status ON project_assignments(status);
CREATE INDEX idx_task_tracking_project_id ON task_tracking(project_id);
CREATE INDEX idx_task_tracking_assigned_to ON task_tracking(assigned_to_employee_id);
CREATE INDEX idx_task_tracking_status ON task_tracking(task_status);
CREATE INDEX idx_performance_metrics_employee_id ON performance_metrics(employee_id);
CREATE INDEX idx_salary_information_employee_id ON salary_information(employee_id);
CREATE INDEX idx_benefits_enrollment_employee_id ON benefits_enrollment(employee_id);
CREATE INDEX idx_training_courses_org_id ON training_courses(org_id);
GRANT CONNECT ON DATABASE complex_migration_db TO app_user, read_only_user, admin_user;
GRANT USAGE ON SCHEMA public TO app_user, read_only_user, admin_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO admin_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_only_user;