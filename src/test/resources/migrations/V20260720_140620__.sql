DROP DATABASE IF EXISTS complex_migration_db;
CREATE DATABASE complex_migration_db;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS migration_user;
DROP USER IF EXISTS migration_readonly;
CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS user_permissions;
DROP TABLE IF EXISTS role_assignments;
DROP TABLE IF EXISTS department_budgets;
DROP TABLE IF EXISTS employee_records;
DROP TABLE IF EXISTS project_allocations;
DROP TABLE IF EXISTS time_tracking;
DROP TABLE IF EXISTS salary_history;
DROP TABLE IF EXISTS performance_reviews;
DROP TABLE IF EXISTS training_records;
CREATE TABLE employee_records (
  employee_id BIGSERIAL PRIMARY KEY,
  first_name VARCHAR(255) NOT NULL,
  last_name VARCHAR(255) NOT NULL,
  email VARCHAR(255) UNIQUE NOT NULL,
  phone_number VARCHAR(20),
  hire_date DATE NOT NULL,
  termination_date DATE,
  department_id INTEGER,
  position_title VARCHAR(255),
  employment_status VARCHAR(50) DEFAULT 'ACTIVE',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE department_budgets (
  budget_id BIGSERIAL PRIMARY KEY,
  department_name VARCHAR(255) NOT NULL UNIQUE,
  fiscal_year INTEGER NOT NULL,
  total_budget NUMERIC(15,2) NOT NULL,
  allocated_amount NUMERIC(15,2) DEFAULT 0,
  budget_notes TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE salary_history (
  salary_id BIGSERIAL PRIMARY KEY,
  employee_id BIGINT NOT NULL REFERENCES employee_records(employee_id) ON DELETE RESTRICT,
  salary_amount NUMERIC(12,2) NOT NULL,
  effective_date DATE NOT NULL,
  end_date DATE,
  salary_reason VARCHAR(100),
  approved_by VARCHAR(255),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE time_tracking (
  time_entry_id BIGSERIAL PRIMARY KEY,
  employee_id BIGINT NOT NULL REFERENCES employee_records(employee_id) ON DELETE RESTRICT,
  date_worked DATE NOT NULL,
  hours_worked NUMERIC(5,2) NOT NULL,
  overtime_hours NUMERIC(5,2) DEFAULT 0,
  work_description TEXT,
  approved BOOLEAN DEFAULT FALSE,
  approver_id BIGINT REFERENCES employee_records(employee_id) ON DELETE RESTRICT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_allocations (
  allocation_id BIGSERIAL PRIMARY KEY,
  employee_id BIGINT NOT NULL REFERENCES employee_records(employee_id) ON DELETE RESTRICT,
  project_name VARCHAR(255) NOT NULL,
  allocation_percentage NUMERIC(5,2) NOT NULL,
  start_date DATE NOT NULL,
  end_date DATE,
  project_role VARCHAR(100),
  budget_allocated NUMERIC(12,2),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE performance_reviews (
  review_id BIGSERIAL PRIMARY KEY,
  employee_id BIGINT NOT NULL REFERENCES employee_records(employee_id) ON DELETE RESTRICT,
  reviewer_id BIGINT REFERENCES employee_records(employee_id) ON DELETE RESTRICT,
  review_date DATE NOT NULL,
  rating NUMERIC(3,1),
  comments TEXT,
  goals_achieved TEXT,
  improvement_areas TEXT,
  overall_score NUMERIC(5,2),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE training_records (
  training_id BIGSERIAL PRIMARY KEY,
  employee_id BIGINT NOT NULL REFERENCES employee_records(employee_id) ON DELETE RESTRICT,
  training_name VARCHAR(255) NOT NULL,
  training_date DATE NOT NULL,
  completion_date DATE,
  duration_hours NUMERIC(8,2),
  certification_obtained BOOLEAN DEFAULT FALSE,
  training_provider VARCHAR(255),
  cost NUMERIC(10,2),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE role_assignments (
  role_id BIGSERIAL PRIMARY KEY,
  employee_id BIGINT NOT NULL REFERENCES employee_records(employee_id) ON DELETE RESTRICT,
  role_name VARCHAR(100) NOT NULL,
  role_level INTEGER,
  assignment_date DATE NOT NULL,
  end_date DATE,
  is_primary BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE user_permissions (
  permission_id BIGSERIAL PRIMARY KEY,
  user_name VARCHAR(255) NOT NULL,
  table_name VARCHAR(255) NOT NULL,
  permission_type VARCHAR(50),
  granted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  granted_by VARCHAR(255),
  expires_at TIMESTAMP
);
CREATE TABLE audit_logs (
  log_id BIGSERIAL PRIMARY KEY,
  user_name VARCHAR(255) NOT NULL,
  action_type VARCHAR(100) NOT NULL,
  table_name VARCHAR(255),
  record_id BIGINT,
  old_values TEXT,
  new_values TEXT,
  timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  ip_address VARCHAR(45),
  session_id VARCHAR(255)
);
CREATE INDEX idx_employee_email ON employee_records(email);
CREATE INDEX idx_employee_department ON employee_records(department_id);
CREATE INDEX idx_salary_employee ON salary_history(employee_id, effective_date);
CREATE INDEX idx_time_tracking_employee ON time_tracking(employee_id, date_worked);
CREATE INDEX idx_time_tracking_approved ON time_tracking(approved);
CREATE INDEX idx_project_employee ON project_allocations(employee_id, project_name);
CREATE INDEX idx_review_employee ON performance_reviews(employee_id, review_date);
CREATE INDEX idx_training_employee ON training_records(employee_id, training_date);
CREATE INDEX idx_role_employee ON role_assignments(employee_id, is_primary);
CREATE INDEX idx_audit_user ON audit_logs(user_name, timestamp);
GRANT CONNECT ON DATABASE complex_migration_db TO migration_admin;
GRANT CONNECT ON DATABASE complex_migration_db TO migration_user;
GRANT CONNECT ON DATABASE complex_migration_db TO migration_readonly;
GRANT USAGE ON SCHEMA public TO migration_admin;
GRANT USAGE ON SCHEMA public TO migration_user;
GRANT USAGE ON SCHEMA public TO migration_readonly;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin;
GRANT SELECT, INSERT, UPDATE ON employee_records TO migration_user;
GRANT SELECT, INSERT, UPDATE ON salary_history TO migration_user;
GRANT SELECT, INSERT, UPDATE ON time_tracking TO migration_user;
GRANT SELECT, INSERT, UPDATE ON project_allocations TO migration_user;
GRANT SELECT ON performance_reviews TO migration_user;
GRANT SELECT, INSERT, UPDATE ON training_records TO migration_user;
GRANT SELECT, INSERT, UPDATE ON role_assignments TO migration_user;
GRANT SELECT, INSERT, UPDATE ON department_budgets TO migration_user;
GRANT SELECT ON employee_records TO migration_readonly;
GRANT SELECT ON salary_history TO migration_readonly;
GRANT SELECT ON time_tracking TO migration_readonly;
GRANT SELECT ON project_allocations TO migration_readonly;
GRANT SELECT ON performance_reviews TO migration_readonly;
GRANT SELECT ON training_records TO migration_readonly;
GRANT SELECT ON role_assignments TO migration_readonly;
GRANT SELECT ON department_budgets TO migration_readonly;
GRANT SELECT ON audit_logs TO migration_readonly;
GRANT SELECT ON user_permissions TO migration_readonly;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO migration_user;
INSERT INTO user_permissions (user_name, table_name, permission_type, granted_by) VALUES
  ('migration_admin', 'employee_records', 'ALL', 'postgres'),
  ('migration_admin', 'salary_history', 'ALL', 'postgres'),
  ('migration_admin', 'time_tracking', 'ALL', 'postgres'),
  ('migration_admin', 'project_allocations', 'ALL', 'postgres'),
  ('migration_admin', 'performance_reviews', 'ALL', 'postgres'),
  ('migration_admin', 'training_records', 'ALL', 'postgres'),
  ('migration_admin', 'role_assignments', 'ALL', 'postgres'),
  ('migration_admin', 'department_budgets', 'ALL', 'postgres'),
  ('migration_user', 'employee_records', 'SELECT,INSERT,UPDATE', 'postgres'),
  ('migration_user', 'salary_history', 'SELECT,INSERT,UPDATE', 'postgres'),
  ('migration_user', 'time_tracking', 'SELECT,INSERT,UPDATE', 'postgres'),
  ('migration_user', 'project_allocations', 'SELECT,INSERT,UPDATE', 'postgres'),
  ('migration_readonly', 'employee_records', 'SELECT', 'postgres'),
  ('migration_readonly', 'salary_history', 'SELECT', 'postgres');
INSERT INTO employee_records (first_name, last_name, email, phone_number, hire_date, department_id, position_title, employment_status) VALUES
  ('John', 'Doe', 'john.doe@company.com', '+1-555-0101', '2020-01-15', 1, 'Senior Engineer', 'ACTIVE'),
  ('Jane', 'Smith', 'jane.smith@company.com', '+1-555-0102', '2021-03-20', 1, 'Project Manager', 'ACTIVE'),
  ('Michael', 'Johnson', 'michael.johnson@company.com', '+1-555-0103', '2019-06-10', 2, 'HR Manager', 'ACTIVE'),
  ('Sarah', 'Williams', 'sarah.williams@company.com', '+1-555-0104', '2022-09-05', 2, 'Recruiter', 'ACTIVE'),
  ('David', 'Brown', 'david.brown@company.com', '+1-555-0105', '2021-11-12', 3, 'Financial Analyst', 'ACTIVE');
INSERT INTO department_budgets (department_name, fiscal_year, total_budget, allocated_amount) VALUES
  ('Engineering', 2024, 500000.00, 350000.00),
  ('Human Resources', 2024, 200000.00, 150000.00),
  ('Finance', 2024, 250000.00, 180000.00),
  ('Marketing', 2024, 300000.00, 250000.00),
  ('Operations', 2024, 400000.00, 320000.00);
INSERT INTO salary_history (employee_id, salary_amount, effective_date, salary_reason, approved_by) VALUES
  (1, 95000.00, '2020-01-15', 'HIRE', 'HR Manager'),
  (1, 105000.00, '2022-01-15', 'PROMOTION', 'HR Manager'),
  (2, 85000.00, '2021-03-20', 'HIRE', 'HR Manager'),
  (2, 95000.00, '2023-03-20', 'MERIT_INCREASE', 'HR Manager'),
  (3, 75000.00, '2019-06-10', 'HIRE', 'Executive'),
  (3, 82000.00, '2021-06-10', 'ANNUAL_RAISE', 'Executive');
INSERT INTO time_tracking (employee_id, date_worked, hours_worked, overtime_hours, work_description, approved, approver_id) VALUES
  (1, '2024-01-15', 8.00, 0.50, 'Development work on module A', TRUE, 2),
  (1, '2024-01-16', 8.00, 0.00, 'Code review and testing', TRUE, 2),
  (2, '2024-01-15', 8.00, 1.50, 'Project planning and coordination', TRUE, 3),
  (2, '2024-01-16', 8.00, 0.00, 'Team meeting and documentation', TRUE, 3),
  (3, '2024-01-15', 8.00, 0.00, 'HR coordination tasks', FALSE, NULL);
INSERT INTO project_allocations (employee_id, project_name, allocation_percentage, start_date, end_date, project_role, budget_allocated) VALUES
  (1, 'Project Alpha', 60.00, '2024-01-01', '2024-06-30', 'Lead Developer', 100000.00),
  (1, 'Project Beta', 40.00, '2024-02-01', NULL, 'Developer', 50000.00),
  (2, 'Project Alpha', 100.00, '2024-01-01', '2024-06-30', 'Project Manager', 120000.00),
  (4, 'Project Gamma', 80.00, '2024-03-01', NULL, 'Recruiter', 30000.00);
INSERT INTO performance_reviews (employee_id, reviewer_id, review_date, rating, overall_score, comments, goals_achieved) VALUES
  (1, 2, '2023-06-30', 4.5, 90.00, 'Excellent technical skills and leadership', 'Completed all assigned projects on time'),
  (2, 3, '2023-06-30', 4.0, 85.00, 'Strong project management abilities', 'Delivered projects within budget constraints'),
  (3, NULL, '2023-12-31', 4.2, 88.00, 'Good HR coordination and employee relations', 'Improved hiring process efficiency');
INSERT INTO training_records (employee_id, training_name, training_date, completion_date, duration_hours, certification_obtained, training_provider, cost) VALUES
  (1, 'Advanced PostgreSQL', '2023-09-01', '2023-09-15', 40.00, TRUE, 'Tech Academy', 2000.00),
  (2, 'Project Management Certification', '2023-08-15', '2023-11-15', 60.00, TRUE, 'PMI Institute', 3000.00),
  (3, 'Leadership Development Program', '2023-10-01', '2023-12-01', 50.00, FALSE, 'Corporate Training Inc', 2500.00),
  (4, 'Recruitment Best Practices', '2024-01-10', '2024-01-20', 30.00, TRUE, 'HR Solutions', 1500.00);
INSERT INTO role_assignments (employee_id, role_name, role_level, assignment_date, is_primary) VALUES
  (1, 'Senior Engineer', 4, '2020-01-15', TRUE),
  (1, 'Technical Lead', 5, '2022-01-15', FALSE),
  (2, 'Project Manager', 4, '2021-03-20', TRUE),
  (2, 'Team Lead', 4, '2023-01-01', FALSE),
  (3, 'HR Manager', 4, '2019-06-10', TRUE),
  (4, 'Recruiter', 2, '2022-09-05', TRUE)