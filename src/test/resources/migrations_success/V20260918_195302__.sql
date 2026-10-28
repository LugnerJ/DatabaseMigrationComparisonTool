DROP TABLE IF EXISTS employee_project_assignment CASCADE;
DROP TABLE IF EXISTS project_milestone CASCADE;
DROP TABLE IF EXISTS audit_log CASCADE;
DROP TABLE IF EXISTS department_budget CASCADE;
DROP TABLE IF EXISTS employee_skill CASCADE;
DROP TABLE IF EXISTS skill_category CASCADE;
DROP TABLE IF EXISTS project CASCADE;
DROP TABLE IF EXISTS department CASCADE;
DROP TABLE IF EXISTS employee CASCADE;
DROP USER IF EXISTS analyst_user;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS admin_user;

CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employee (
  employee_id SERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email VARCHAR(150) NOT NULL UNIQUE,
  phone_number VARCHAR(20),
  hire_date DATE NOT NULL,
  salary NUMERIC(10, 2) NOT NULL,
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE department (
  department_id SERIAL PRIMARY KEY,
  department_name VARCHAR(150) NOT NULL UNIQUE,
  manager_id INTEGER REFERENCES employee(employee_id),
  location VARCHAR(200),
  establishment_date DATE,
  budget_allocated NUMERIC(15, 2),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE skill_category (
  skill_category_id SERIAL PRIMARY KEY,
  category_name VARCHAR(100) NOT NULL UNIQUE,
  description TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_skill (
  employee_skill_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employee(employee_id),
  skill_category_id INTEGER NOT NULL REFERENCES skill_category(skill_category_id),
  proficiency_level VARCHAR(50),
  years_of_experience INTEGER,
  last_verified_date DATE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project (
  project_id SERIAL PRIMARY KEY,
  project_name VARCHAR(200) NOT NULL,
  description TEXT,
  start_date DATE NOT NULL,
  estimated_end_date DATE,
  actual_end_date DATE,
  department_id INTEGER REFERENCES department(department_id),
  budget NUMERIC(15, 2),
  status VARCHAR(50),
  priority VARCHAR(50),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE department_budget (
  budget_id SERIAL PRIMARY KEY,
  department_id INTEGER NOT NULL REFERENCES department(department_id),
  fiscal_year INTEGER NOT NULL,
  allocated_amount NUMERIC(15, 2) NOT NULL,
  spent_amount NUMERIC(15, 2) DEFAULT 0,
  remaining_amount NUMERIC(15, 2),
  last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  notes TEXT
);

CREATE TABLE project_milestone (
  milestone_id SERIAL PRIMARY KEY,
  project_id INTEGER NOT NULL REFERENCES project(project_id),
  milestone_name VARCHAR(200) NOT NULL,
  description TEXT,
  target_date DATE NOT NULL,
  completion_date DATE,
  completion_percentage NUMERIC(5, 2),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_project_assignment (
  assignment_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employee(employee_id),
  project_id INTEGER NOT NULL REFERENCES project(project_id),
  role_title VARCHAR(150),
  assignment_start_date DATE NOT NULL,
  assignment_end_date DATE,
  hours_allocated NUMERIC(8, 2),
  allocation_percentage NUMERIC(5, 2),
  is_lead BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_log (
  audit_id SERIAL PRIMARY KEY,
  table_name VARCHAR(100) NOT NULL,
  record_id INTEGER,
  action VARCHAR(50) NOT NULL,
  action_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  user_name VARCHAR(100),
  old_values TEXT,
  new_values TEXT,
  ip_address VARCHAR(50),
  session_id VARCHAR(100)
);

CREATE INDEX idx_employee_email ON employee(email);
CREATE INDEX idx_employee_hire_date ON employee(hire_date);
CREATE INDEX idx_department_manager ON department(manager_id);
CREATE INDEX idx_employee_skill_employee ON employee_skill(employee_id);
CREATE INDEX idx_employee_skill_category ON employee_skill(skill_category_id);
CREATE INDEX idx_project_department ON project(department_id);
CREATE INDEX idx_project_status ON project(status);
CREATE INDEX idx_department_budget_dept ON department_budget(department_id);
CREATE INDEX idx_department_budget_year ON department_budget(fiscal_year);
CREATE INDEX idx_milestone_project ON project_milestone(project_id);
CREATE INDEX idx_assignment_employee ON employee_project_assignment(employee_id);
CREATE INDEX idx_assignment_project ON employee_project_assignment(project_id);
CREATE INDEX idx_audit_table_record ON audit_log(table_name, record_id);
CREATE INDEX idx_audit_timestamp ON audit_log(action_timestamp);

GRANT CONNECT ON DATABASE postgres TO analyst_user;
GRANT CONNECT ON DATABASE postgres TO manager_user;
GRANT CONNECT ON DATABASE postgres TO admin_user;

GRANT USAGE ON SCHEMA public TO analyst_user;
GRANT USAGE ON SCHEMA public TO manager_user;
GRANT USAGE ON SCHEMA public TO admin_user;

GRANT SELECT ON employee TO analyst_user;
GRANT SELECT ON department TO analyst_user;
GRANT SELECT ON skill_category TO analyst_user;
GRANT SELECT ON employee_skill TO analyst_user;
GRANT SELECT ON project TO analyst_user;
GRANT SELECT ON department_budget TO analyst_user;
GRANT SELECT ON project_milestone TO analyst_user;
GRANT SELECT ON employee_project_assignment TO analyst_user;
GRANT SELECT ON audit_log TO analyst_user;

GRANT SELECT, INSERT, UPDATE ON employee TO manager_user;
GRANT SELECT, INSERT, UPDATE ON department TO manager_user;
GRANT SELECT, INSERT, UPDATE ON skill_category TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_skill TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project TO manager_user;
GRANT SELECT, INSERT, UPDATE ON department_budget TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_milestone TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_project_assignment TO manager_user;
GRANT SELECT, INSERT, UPDATE ON audit_log TO manager_user;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO admin_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO admin_user;

INSERT INTO employee (first_name, last_name, email, phone_number, hire_date, salary, is_active) VALUES
('John', 'Anderson', 'john.anderson@company.com', '555-0101', '2020-01-15', 75000.00, TRUE),
('Sarah', 'Mitchell', 'sarah.mitchell@company.com', '555-0102', '2019-06-20', 85000.00, TRUE),
('Michael', 'Johnson', 'michael.johnson@company.com', '555-0103', '2021-03-10', 72000.00, TRUE),
('Emily', 'Davis', 'emily.davis@company.com', '555-0104', '2022-05-01', 68000.00, TRUE),
('Robert', 'Wilson', 'robert.wilson@company.com', '555-0105', '2018-09-15', 92000.00, TRUE);

INSERT INTO department (department_name, manager_id, location, establishment_date, budget_allocated) VALUES
('Engineering', 2, 'New York', '2015-01-01', 500000.00),
('Human Resources', 5, 'Boston', '2016-03-15', 200000.00),
('Sales', 1, 'Los Angeles', '2014-07-20', 350000.00),
('Marketing', 3, 'Chicago', '2017-02-10', 250000.00),
('Operations', 4, 'Houston', '2016-11-05', 300000.00);

INSERT INTO skill_category (category_name, description) VALUES
('Programming', 'Software development and coding skills'),
('Database Management', 'Database design and administration'),
('Project Management', 'Project planning and execution'),
('Communication', 'Verbal and written communication'),
('Leadership', 'Team leadership and management');

INSERT INTO employee_skill (employee_id, skill_category_id, proficiency_level, years_of_experience, last_verified_date) VALUES
(1, 1, 'Expert', 8, '2024-01-15'),
(1, 2, 'Advanced', 6, '2024-01-10'),
(2, 3, 'Expert', 10, '2024-01-20'),
(2, 5, 'Advanced', 7, '2024-01-18'),
(3, 1, 'Advanced', 5, '2024-01-12'),
(3, 2, 'Expert', 9, '2024-01-14'),
(4, 4, 'Advanced', 4, '2024-01-16'),
(4, 3, 'Intermediate', 2, '2024-01-11'),
(5, 5, 'Expert', 12, '2024-01-22'),
(5, 4, 'Expert', 11, '2024-01-21');

INSERT INTO project (project_name, description, start_date, estimated_end_date, department_id, budget, status, priority) VALUES
('Cloud Infrastructure Migration', 'Migrate existing infrastructure to cloud platform', '2024-01-01', '2024-06-30', 1, 100000.00, 'In Progress', 'High'),
('Customer Portal Redesign', 'Complete redesign of customer-facing portal interface', '2024-02-15', '2024-08-15', 1, 85000.00, 'In Progress', 'High'),
('Data Analytics Platform', 'Build comprehensive data analytics and reporting platform', '2024-03-01', '2024-09-30', 2, 120000.00, 'Planning', 'Medium'),
('Market Expansion Initiative', 'Expand market presence in Asia-Pacific region', '2024-04-01', '2024-12-31', 3, 150000.00, 'Planning', 'High'),
('Process Automation Suite', 'Automate critical business processes using RPA technology', '2024-05-01', '2024-11-30', 5, 95000.00, 'Not Started', 'Medium');

INSERT INTO department_budget (department_id, fiscal_year, allocated_amount, spent_amount, remaining_amount) VALUES
(1, 2024, 500000.00, 125000.00, 375000.00),
(2, 2024, 200000.00, 45000.00, 155000.00),
(3, 2024, 350000.00, 80000.00, 270000.00),
(4, 2024, 250000.00, 60000.00, 190000.00),
(5, 2024, 300000.00, 50000.00, 250000.00);

INSERT INTO project_milestone (project_id, milestone_name, description, target_date, completion_percentage) VALUES
(1, 'Infrastructure Assessment Complete', 'Complete assessment of current infrastructure', '2024-02-01', 100.00),
(1, 'Cloud Platform Setup', 'Setup and configuration of cloud platform', '2024-03-15', 75.00),
(1, 'Data Migration Phase 1', 'Migrate first batch of data to cloud', '2024-05-01', 50.00),
(2, 'Design Mockups Approved', 'Get design mockups approved by stakeholders', '2024-03-01', 100.00),
(2, 'Frontend Development', 'Develop frontend components and interfaces', '2024-06-01', 40.00),
(3, 'Requirements Gathering', 'Gather and document all requirements', '2024-04-01', 80.00),
(3, 'Architecture Design', 'Design system architecture and database schema', '2024-05-15', 30.00),
(4, 'Market Research Completion', 'Complete market research for target regions', '2024-05-01', 60.00),
(4, 'Regional Strategy Development', 'Develop regional expansion strategies', '2024-07-01', 20.00),
(5, 'Process Analysis', 'Analyze and document current processes', '2024-06-01', 0.00);

INSERT INTO employee_project_assignment (employee_id, project_id, role_title, assignment_start_date, assignment_end_date, hours_allocated, allocation_percentage, is_lead) VALUES
(1, 1, 'Lead Backend Engineer', '2024-01-01', '2024-06-30', 160.00, 100.00, TRUE),
(2, 2, 'Project Manager', '2024-02-15', '2024-08-15', 160.00, 100.00, TRUE),
(3, 1, 'Cloud Architect', '2024-01-15', '2024-06-30', 120.00, 75.00, FALSE),
(3, 3, 'Database Designer', '2024-03-01', '2024-09-30', 80.00, 50.00, FALSE),
(4, 2, 'UI/UX Designer', '2024-02-20', '2024-08-15', 140.00, 87.50, FALSE),
(5, 4, 'Regional Director', '2024-04-01', '2024-12-31', 160.00, 100.00, TRUE),
(1, 3, 'Technical Consultant', '2024-03-15', '2024-09-30', 60.00, 37.50, FALSE),
(2, 5, 'Automation Specialist', '2024-05-01', '2024-11-30', 120.00, 75.00, FALSE),
(4, 3, 'Frontend Developer', '2024-04-01', '2024-09-30', 100.00, 62.50, FALSE),
(5, 2, 'Executive Sponsor', '2024-02-15', '2024-08-15', 40.00, 25.00, FALSE);

INSERT INTO audit_log (table_name, record_id, action, user_name, old_values, new_values, ip_address, session_id) VALUES
('employee', 1, 'INSERT', 'admin_user', NULL, 'First Name: John, Last Name: Anderson', '192.168.1.100', 'sess_001'),
('department', 1, 'INSERT', 'admin_user', NULL, 'Department: Engineering, Manager: 2', '192.168.1.100', 'sess_001'),
('project', 1, 'INSERT', 'manager_user', NULL, 'Project: Cloud Infrastructure Migration', '192.168.1.101', 'sess_002'),
('employee_project_assignment', 1, 'UPDATE', 'manager_user', 'Status: Not Started', 'Status: In Progress', '192.168.1.101', 'sess_002'),
('department_budget', 1, 'UPDATE', 'admin_user', 'Spent: 100000', 'Spent: 125000', '192.168.1.100', 'sess_001');