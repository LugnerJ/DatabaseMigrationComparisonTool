DROP DATABASE IF EXISTS complex_migration_db;
CREATE DATABASE complex_migration_db;

CREATE TABLE IF NOT EXISTS organizations (
  organization_id SERIAL PRIMARY KEY,
  organization_name VARCHAR(255) NOT NULL UNIQUE,
  organization_code VARCHAR(50) NOT NULL UNIQUE,
  founded_date DATE NOT NULL,
  headquarters_location VARCHAR(255),
  industry_sector VARCHAR(100),
  employee_count INTEGER,
  annual_revenue NUMERIC(15, 2),
  website_url VARCHAR(255),
  contact_email VARCHAR(255),
  contact_phone VARCHAR(20),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS departments (
  department_id SERIAL PRIMARY KEY,
  organization_id INTEGER NOT NULL REFERENCES organizations(organization_id),
  department_name VARCHAR(255) NOT NULL,
  department_code VARCHAR(50) NOT NULL,
  manager_name VARCHAR(255),
  budget_allocation NUMERIC(12, 2),
  headcount_approved INTEGER,
  operational_status VARCHAR(50) DEFAULT 'ACTIVE',
  floor_location VARCHAR(100),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(organization_id, department_code)
);

CREATE TABLE IF NOT EXISTS employees (
  employee_id SERIAL PRIMARY KEY,
  organization_id INTEGER NOT NULL REFERENCES organizations(organization_id),
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email_address VARCHAR(255) NOT NULL UNIQUE,
  phone_number VARCHAR(20),
  date_of_birth DATE,
  hire_date DATE NOT NULL,
  employment_status VARCHAR(50) DEFAULT 'ACTIVE',
  job_title VARCHAR(150),
  salary_base NUMERIC(10, 2),
  manager_id INTEGER REFERENCES employees(employee_id),
  office_location VARCHAR(100),
  emergency_contact_name VARCHAR(255),
  emergency_contact_phone VARCHAR(20),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS projects (
  project_id SERIAL PRIMARY KEY,
  organization_id INTEGER NOT NULL REFERENCES organizations(organization_id),
  project_name VARCHAR(255) NOT NULL,
  project_code VARCHAR(50) NOT NULL,
  project_description TEXT,
  start_date DATE NOT NULL,
  end_date DATE,
  budget_total NUMERIC(12, 2),
  budget_spent NUMERIC(12, 2),
  project_status VARCHAR(50) DEFAULT 'PLANNING',
  priority_level VARCHAR(20),
  project_manager_id INTEGER REFERENCES employees(employee_id),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(organization_id, project_code)
);

CREATE TABLE IF NOT EXISTS project_assignments (
  assignment_id SERIAL PRIMARY KEY,
  project_id INTEGER NOT NULL REFERENCES projects(project_id),
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  assignment_role VARCHAR(100),
  allocation_percentage NUMERIC(5, 2),
  start_date DATE NOT NULL,
  end_date DATE,
  assignment_status VARCHAR(50) DEFAULT 'ACTIVE',
  notes TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(project_id, employee_id)
);

CREATE TABLE IF NOT EXISTS performance_reviews (
  review_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  reviewer_id INTEGER NOT NULL REFERENCES employees(employee_id),
  review_period_start DATE NOT NULL,
  review_period_end DATE NOT NULL,
  performance_rating NUMERIC(3, 1),
  technical_skills_rating NUMERIC(3, 1),
  communication_rating NUMERIC(3, 1),
  collaboration_rating NUMERIC(3, 1),
  leadership_rating NUMERIC(3, 1),
  review_comments TEXT,
  goals_for_next_period TEXT,
  improvement_areas TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS training_programs (
  program_id SERIAL PRIMARY KEY,
  organization_id INTEGER NOT NULL REFERENCES organizations(organization_id),
  program_name VARCHAR(255) NOT NULL,
  program_description TEXT,
  training_category VARCHAR(100),
  duration_hours INTEGER,
  completion_criteria TEXT,
  certification_available BOOLEAN DEFAULT FALSE,
  cost_per_participant NUMERIC(8, 2),
  max_participants INTEGER,
  schedule_start_date DATE,
  schedule_end_date DATE,
  training_status VARCHAR(50) DEFAULT 'PLANNED',
  instructor_name VARCHAR(255),
  location_venue VARCHAR(255),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS training_enrollments (
  enrollment_id SERIAL PRIMARY KEY,
  program_id INTEGER NOT NULL REFERENCES training_programs(program_id),
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  enrollment_date DATE NOT NULL,
  completion_date DATE,
  attendance_record VARCHAR(50),
  certification_achieved BOOLEAN DEFAULT FALSE,
  certification_date DATE,
  score_achieved NUMERIC(5, 2),
  enrollment_status VARCHAR(50) DEFAULT 'ENROLLED',
  notes TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(program_id, employee_id)
);

CREATE TABLE IF NOT EXISTS leave_requests (
  leave_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  approver_id INTEGER NOT NULL REFERENCES employees(employee_id),
  leave_type VARCHAR(50) NOT NULL,
  start_date DATE NOT NULL,
  end_date DATE NOT NULL,
  number_of_days INTEGER,
  reason_for_leave TEXT,
  supporting_documents TEXT,
  approval_status VARCHAR(50) DEFAULT 'PENDING',
  approval_comments TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX IF NOT EXISTS idx_departments_organization_id ON departments(organization_id);
CREATE INDEX IF NOT EXISTS idx_employees_organization_id ON employees(organization_id);
CREATE INDEX IF NOT EXISTS idx_employees_department_id ON employees(department_id);
CREATE INDEX IF NOT EXISTS idx_employees_email ON employees(email_address);
CREATE INDEX IF NOT EXISTS idx_projects_organization_id ON projects(organization_id);
CREATE INDEX IF NOT EXISTS idx_project_assignments_project_id ON project_assignments(project_id);
CREATE INDEX IF NOT EXISTS idx_project_assignments_employee_id ON project_assignments(employee_id);
CREATE INDEX IF NOT EXISTS idx_performance_reviews_employee_id ON performance_reviews(employee_id);
CREATE INDEX IF NOT EXISTS idx_training_programs_organization_id ON training_programs(organization_id);
CREATE INDEX IF NOT EXISTS idx_training_enrollments_program_id ON training_enrollments(program_id);
CREATE INDEX IF NOT EXISTS idx_training_enrollments_employee_id ON training_enrollments(employee_id);
CREATE INDEX IF NOT EXISTS idx_leave_requests_employee_id ON leave_requests(employee_id);

DROP USER IF EXISTS migration_admin;
CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP USER IF EXISTS migration_readonly;
CREATE USER migration_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP USER IF EXISTS migration_developer;
CREATE USER migration_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT CONNECT ON DATABASE complex_migration_db TO migration_admin;
GRANT CONNECT ON DATABASE complex_migration_db TO migration_readonly;
GRANT CONNECT ON DATABASE complex_migration_db TO migration_developer;

GRANT USAGE ON SCHEMA public TO migration_admin;
GRANT USAGE ON SCHEMA public TO migration_readonly;
GRANT USAGE ON SCHEMA public TO migration_developer;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO migration_readonly;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_readonly;

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO migration_developer;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO migration_developer;

REVOKE DELETE ON ALL TABLES IN SCHEMA public FROM migration_developer;

INSERT INTO organizations (organization_name, organization_code, founded_date, headquarters_location, industry_sector, employee_count, annual_revenue, website_url, contact_email, contact_phone) VALUES
('TechCorp International', 'TECH001', '2010-03-15', 'San Francisco, CA', 'Technology', 5000, 2500000000.00, 'https://www.techcorp.example.com', 'info@techcorp.example.com', '+1-415-555-0100'),
('InnovateSolutions Ltd', 'INNOV001', '2015-07-22', 'London, UK', 'Consulting', 750, 125000000.00, 'https://www.innovatesolutions.example.com', 'contact@innovatesolutions.example.com', '+44-20-555-0101'),
('GlobalServices GmbH', 'GLOB001', '2012-11-10', 'Berlin, Germany', 'Business Services', 2200, 450000000.00, 'https://www.globalservices.example.de', 'kontakt@globalservices.example.de', '+49-30-555-0102');

INSERT INTO departments (organization_id, department_name, department_code, manager_name, budget_allocation, headcount_approved, operational_status, floor_location) VALUES
(1, 'Engineering', 'ENG001', 'James Mitchell', 5000000.00, 450, 'ACTIVE', '1-10'),
(1, 'Product Management', 'PROD001', 'Sarah Johnson', 2500000.00, 85, 'ACTIVE', '2-5'),
(1, 'Sales and Business Development', 'SALES001', 'Robert Chen', 3000000.00, 320, 'ACTIVE', '3-1'),
(2, 'Consulting Services', 'CONS001', 'Emma Williams', 800000.00, 120, 'ACTIVE', '1-2'),
(2, 'Operations', 'OPS001', 'Michael Brown', 400000.00, 45, 'ACTIVE', '1-3'),
(3, 'Finance and Accounting', 'FIN001', 'Klaus Schmidt', 600000.00, 75, 'ACTIVE', '2-1'),
(3, 'Human Resources', 'HR001', 'Anna Mueller', 350000.00, 35, 'ACTIVE', '2-2');

INSERT INTO employees (organization_id, department_id, first_name, last_name, email_address, phone_number, date_of_birth, hire_date, employment_status, job_title, salary_base, manager_id, office_location, emergency_contact_name, emergency_contact_phone) VALUES
(1, 1, 'James', 'Mitchell', 'james.mitchell@techcorp.example.com', '+1-415-555-1001', '1978-05-12', '2010-04-01', 'ACTIVE', 'VP Engineering', 250000.00, NULL, 'San Francisco HQ', 'Patricia Mitchell', '+1-415-555-9001'),
(1, 1, 'David', 'Rodriguez', 'david.rodriguez@techcorp.example.com', '+1-415-555-1002', '1985-08-23', '2015-03-15', 'ACTIVE', 'Senior Software Engineer', 185000.00, 1, 'San Francisco HQ', 'Maria Rodriguez', '+1-510-555-9002'),
(1, 1, 'Lisa', 'Anderson', 'lisa.anderson@techcorp.example.com', '+1-415-555-1003', '1988-02-14', '2016-06-20', 'ACTIVE', 'Software Engineer', 135000.00, 2, 'San Francisco HQ', 'John Anderson', '+1-510-555-9003'),
(1, 2, 'Sarah', 'Johnson', 'sarah.johnson@techcorp.example.com', '+1-415-555-1004', '1982-11-07', '2012-09-10', 'ACTIVE', 'VP Product', 220000.00, NULL, 'San Francisco HQ', 'Robert Johnson', '+1-408-555-9004'),
(1, 2, 'Emily', 'Thompson', 'emily.thompson@techcorp.example.com', '+1-415-555-1005', '1990-03-28', '2018-01-08', 'ACTIVE', 'Product Manager', 145000.00, 4, 'San Francisco HQ', 'William Thompson', '+1-408-555-9005'),
(1, 3, 'Robert', 'Chen', 'robert.chen@techcorp.example.com', '+1-415-555-1006', '1980-07-19', '2011-05-02', 'ACTIVE', 'VP Sales', 240000.00, NULL, 'San Francisco HQ', 'Linda Chen', '+1-650-555-9006'),
(2, 4, 'Emma', 'Williams', 'emma.williams@innovate.example.com', '+44-20-555-2001', '1986-09-11', '2015-08-17', 'ACTIVE', 'Senior Consultant', 165000.00, NULL, 'London Office', 'Thomas Williams', '+44-20-555-9007'),
(2, 5, 'Michael', 'Brown', 'michael.brown@innovate.example.com', '+44-20-555-2002', '1984-04-30', '2016-02-22', 'ACTIVE', 'Operations Manager', 125000.00, NULL, 'London Office', 'Susan Brown', '+44-20-555-9008'),
(3, 6, 'Klaus', 'Schmidt', 'klaus.schmidt@globalservices.example.de', '+49-30-555-3001', '1975-12-03', '2012-07-09', 'ACTIVE', 'Finance Director', 195000.00, NULL, 'Berlin HQ', 'Ursula Schmidt', '+49-30-555-9009'),
(3, 7, 'Anna', 'Mueller', 'anna.mueller@globalservices.example.de', '+49-30-555-3002', '1989-06-15', '2017-03-13', 'ACTIVE', 'HR Manager', 115000.00, NULL, 'Berlin HQ', 'Franz Mueller', '+49-30-555-9010');

INSERT INTO projects (organization_id, project_name, project_code, project_description, start_date, end_date, budget_total, budget_spent, project_status, priority_level, project_manager_id) VALUES
(1, 'Next Generation Platform', 'NGP2024', 'Complete redesign of our core platform architecture with cloud integration and microservices', '2024-01-15', '2024-12-31', 5000000.00, 1250000.00, 'IN_PROGRESS', 'CRITICAL', 1),
(1, 'Mobile Application Suite', 'MOBAPP2024', 'Development of iOS and Android applications for customer engagement', '2024-02-01', '2024-09-30', 2500000.00, 625000.00, 'IN_PROGRESS', 'HIGH', 2),
(1, 'Customer Analytics Dashboard', 'CANALYTICS2024', 'Real-time analytics dashboard for customer behavior and business intelligence', '2024-03-01', '2024-08-31', 1500000.00, 0.00, 'PLANNING', 'MEDIUM', 4),
(2, 'Digital Transformation Initiative', 'DIGXFORM2024', 'Enterprise-wide digital transformation and process optimization', '2024-01-10', '2024-11-30', 3000000.00, 750000.00, 'IN_PROGRESS', 'CRITICAL', 7),
(3, 'ERP System Implementation', 'ERP2024', 'Implementation of comprehensive ERP system for financial and operational management', '2024-04-01', '2025-03-31', 2000000.00, 500000.00, 'PLANNING', 'HIGH', 9);

INSERT INTO project_assignments (project_id, employee_id, assignment_role, allocation_percentage, start_date, end_date, assignment_status, notes) VALUES
(1, 2, 'Technical Lead', 80.00, '2024-01-15', '2024-12-31', 'ACTIVE', 'Leading the architecture redesign'),
(1, 3, 'Senior Developer', 100.00, '2024-01-15', '2024-12-31', 'ACTIVE', 'Core platform development'),
(2, 3, 'Mobile Developer', 70.00, '2024-02-01', '2024-09-30', 'ACTIVE', 'iOS and Android development'),
(2, 5, 'Product Owner', 50.00, '2024-02-01', '2024-09-30', 'ACTIVE', 'Product oversight and requirements'),
(3, 4, 'Project Manager', 100.00, '2024-03-01', '2024-08-31', 'ACTIVE', 'Overall project coordination'),
(3, 5, 'Analytics Specialist', 40.00, '2024-03-01', '2024-08-31', 'ACTIVE', 'Dashboard design and analytics'),
(4, 7, 'Project Lead', 100.00, '2024-01-10', '2024-11-30', 'ACTIVE', 'Leading the transformation initiative'),
(5, 9, 'ERP Manager', 80.00, '2024-04-01', '2025-03-31', 'ACTIVE', 'ERP implementation and integration');

INSERT INTO performance_reviews (employee_id, reviewer_id, review_period_start, review_period_end, performance_rating, technical_skills_rating, communication_rating, collaboration_rating, leadership_rating, review_comments, goals_for_next_period, improvement_areas) VALUES
(2, 1, '2023-01-01', '2023-12-31', 4.5, 5.0, 4.0, 4.5, 4.5, 'Exceptional technical contributor with strong problem-solving abilities and demonstrated expertise in system architecture and design patterns', 'Lead technical mentorship program and architecture decision making for enterprise systems', 'Improve delegation and team communication in complex cross-functional initiatives'),
(3, 2, '2023-01-01', '2023-12-31', 4.0, 4.5, 3.5, 4.0, 3.5, 'Solid developer with good work ethic and technical knowledge in cloud technologies', 'Complete advanced certification in cloud technologies and lead a project with international scope', 'Enhance presentation and communication skills in stakeholder management'),
(4, 1, '2023-01-01', '2023-12-31', 4.5, 4.5, 5.0, 5.0, 5.0, 'Excellent strategic thinking and team leadership capabilities with demonstrated results in product innovation', 'Expand portfolio to include enterprise architecture decisions and portfolio management', 'Develop deeper technical knowledge in emerging technologies and data science'),
(5, 4, '2023-01-01', '2023-12-31', 4.0, 4.0, 4.5, 4.0, 4.0, 'Strong product sense with good cross-functional collaboration and market awareness', 'Lead customer research initiatives and product strategy with measurable business impact', 'Improve data-driven decision making and advanced analytics skills in product development'),
(7, 7, '2023-01-01', '2023-12-31', 4.5, 4.5, 4.5, 5.0, 4.5, 'Excellent consulting capabilities and client management with strong relationship building', 'Develop junior consultants and take on larger client engagements with executive stakeholders', 'Expand industry expertise in adjacent sectors and emerging market opportunities');

INSERT INTO training_programs (organization_id, program_name, program_description, training_category, duration_hours, completion_criteria, certification_available, cost_per_participant, max_participants, schedule_start_date, schedule_end_date, training_status, instructor_name, location_venue) VALUES
(1, 'Advanced Cloud Architecture', 'Deep dive into cloud infrastructure, microservices, DevOps practices, containerization with Docker and Kubernetes, and serverless architecture patterns', 'Technical', 40, 'Pass final exam with score above 75 percent and complete all hands-on labs with functional implementations', TRUE, 2500.00, 30, '2024-04-15', '2024-05-31', 'SCHEDULED', 'Dr. Andrew Foster', 'San Francisco Training Center'),
(1, 'Leadership Excellence Program', 'Comprehensive leadership development for managers and senior staff covering strategic thinking, team dynamics, and organizational effectiveness', 'Leadership', 24, 'Complete all modules, attend all sessions, and pass capstone project with practical implementation', TRUE, 1800.00, 25, '2024-05-01', '2024-06-30', 'SCHEDULED', 'Patricia Wong', 'San Francisco Training Center'),
(1, 'Data Science and Machine Learning', 'Introduction to machine learning algorithms, data analysis, statistical methods, and practical applications in business intelligence', 'Technical', 30, 'Complete programming assignments and project with minimum 80 percent accuracy and reproducible results', FALSE, 2000.00, 35, '2024-06-01', '2024-07-31', 'PLANNED', 'Professor Rachel Green', 'San Francisco Training Center'),
(2, 'Professional Consulting Skills', 'Client engagement, project delivery, business acumen, consulting methodologies, and stakeholder management for consultants', 'Professional', 28, 'Pass assessment exam and complete case study analysis with industry standards compliance', TRUE, 2200.00, 40, '2024-05-15', '2024-06-30', 'SCHEDULED', 'Marcus Johnson', 'London Training Institute'),
(3, 'SAP ERP System Fundamentals', 'Comprehensive training on SAP system modules, configuration, best practices, and integration with enterprise processes', 'Technical', 50, 'Pass system certification exam with minimum score of 80 percent and demonstrate proficiency in core modules', TRUE, 3000.00, 50, '2024-06-01', '2024-08-31', 'PLANNED', 'Georg Hoffmann', 'Berlin Training Center');

INSERT INTO training_enrollments (program_id, employee_id, enrollment_date, completion_date, attendance_record, certification_achieved, certification_date, score_achieved, enrollment_status, notes) VALUES
(1, 2, '2024-04-15', NULL, 'IN_PROGRESS', FALSE, NULL, NULL, 'ENROLLED', 'On track with course progression and demonstrates excellent grasp of concepts'),
(1, 3, '2024-04-15', NULL, 'IN_PROGRESS', FALSE, NULL, NULL, 'ENROLLED', 'Strong performance in technical labs and hands-on exercises'),
(2, 1, '2024-05-01', NULL, 'IN_PROGRESS', FALSE, NULL, NULL, 'ENROLLED', 'Active participation in discussions and leadership case studies'),
(2, 4, '2024-05-01', NULL, 'IN_PROGRESS', FALSE, NULL, NULL, 'ENROLLED', 'Excellent case study analysis and team collaboration'),
(4, 7, '2024-05-15', NULL, 'IN_PROGRESS', FALSE, NULL, NULL, 'ENROLLED', 'Well-engaged with course material and client scenarios');

INSERT INTO leave_requests (employee_id, approver_id, leave_type, start_date, end_date, number_of_days, reason_for_leave, supporting_documents, approval_status, approval_comments) VALUES
(3, 2, 'VACATION', '2024-07-08', '2024-07-19', 10, 'Summer vacation to Europe with family and cultural exploration', 'Travel itinerary included with booking confirmations', 'APPROVED', 'Approved, coverage arranged with senior team member'),
(5, 4, 'SICK_LEAVE', '2024-06-10', '2024-06-12', 2, 'Medical appointment and recovery from scheduled procedure', 'Doctor note on file with medical details', 'APPROVED', 'Approved with medical documentation and temporary coverage'),
(7, 7, 'PROFESSIONAL_DEVELOPMENT', '2024-08-01', '2024-08-05', 5, 'Industry conference attendance for consulting best practices', 'Conference registration confirmed with agenda', 'PENDING', 'Awaiting final budget confirmation from finance'),
(2, 1, 'VACATION', '2024-09-01', '2024-09-15', 14, 'Extended family leave and personal time for well-being', 'Personal request with project handover plan', 'APPROVED', 'Approved, project coverage confirmed with team lead');

COMMIT;