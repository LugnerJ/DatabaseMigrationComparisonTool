DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS companies;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE companies (
    company_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    industry VARCHAR(100),
    established_date DATE,
    contact_email VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    company_id INTEGER REFERENCES companies(company_id),
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location_code VARCHAR(10),
    is_remote_friendly BOOLEAN DEFAULT FALSE,
    manager_name VARCHAR(255)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES company_departments(department_id),
    title VARCHAR(255) NOT NULL,
    priority_level INTEGER DEFAULT 1,
    start_date DATE,
    estimated_end_date DATE,
    actual_end_date DATE,
    description TEXT,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    full_name VARCHAR(255) NOT NULL,
    role VARCHAR(100),
    hire_date DATE,
    salary_tier INTEGER,
    access_level INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    assigned_to VARCHAR(255),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    priority_label VARCHAR(20)
);

GRANT SELECT, INSERT, UPDATE ON companies TO project_manager;
GRANT SELECT, INSERT, UPDATE ON company_departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON companies TO data_analyst;
GRANT SELECT ON company_departments TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO companies (name, industry, established_date, contact_email) VALUES ('Tech Innovations', 'Software', '2010-01-01', 'contact@tech.com');
INSERT INTO company_departments (company_id, name, budget, location_code, manager_name) VALUES (1, 'Development', 500000.00, 'US-NY-01', 'Alice Smith');
INSERT INTO projects (department_id, title, priority_level, description) VALUES (1, 'Cloud Migration', 5, 'Moving infrastructure to cloud services');
INSERT INTO project_members (project_id, full_name, role, salary_tier) VALUES (1, 'John Doe', 'Senior Developer', 3);
INSERT INTO project_tasks (project_id, title, estimated_hours, priority_label) VALUES (1, 'Setup VPC', 20, 'High');

INSERT INTO companies (name, industry, established_date, contact_email) VALUES ('Green Energy Corp', 'Energy', '2015-05-12', 'info@green.com');
INSERT INTO company_departments (company_id, name, budget, location_code, manager_name) VALUES (2, 'R&D', 800000.00, 'EU-DE-02', 'Hans Mueller');
INSERT INTO projects (department_id, title, priority_level, description) VALUES (2, 'Solar Panel Efficiency', 4, 'Improving conversion rates');
INSERT INTO project_members (project_id, full_name, role, salary_tier) VALUES (2, 'Jane Brown', 'Researcher', 4);
INSERT INTO project_tasks (project_id, title, estimated_hours, priority_label) VALUES (2, 'Test Materials', 40, 'Medium');

INSERT INTO companies (name, industry, established_date, contact_email) VALUES ('Retail Solutions', 'Commerce', '2018-09-20', 'support@retail.com');
INSERT INTO company_departments (company_id, name, budget, location_code, manager_name) VALUES (3, 'Logistics', 300000.00, 'US-CA-03', 'Robert Wilson');
INSERT INTO projects (department_id, title, priority_level, description) VALUES (3, 'Inventory System', 3, 'New warehouse management software');
INSERT INTO project_members (project_id, full_name, role, salary_tier) VALUES (3, 'Sarah Connor', 'Logistics Lead', 2);
INSERT INTO project_tasks (project_id, title, estimated_hours, priority_label) VALUES (3, 'Barcode Scanner Integration', 15, 'Low');

ALTER TABLE companies ADD COLUMN region VARCHAR(100);
ALTER TABLE companies ADD COLUMN office_count INTEGER;
ALTER TABLE companies ADD COLUMN is_public BOOLEAN;
ALTER TABLE company_departments ADD COLUMN floor_number INTEGER;
ALTER TABLE company_departments ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN version_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_flagged BOOLEAN;
ALTER TABLE project_members ADD COLUMN project_access_token VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INTEGER;

INSERT INTO companies (name, industry, established_date, contact_email, region, office_count, is_public) VALUES ('Global Finance', 'Banking', '1995-11-03', 'admin@finance.com', 'EMEA', 15, TRUE);
INSERT INTO company_departments (company_id, name, budget, location_code, manager_name, floor_number, category) VALUES (4, 'Compliance', 1200000.00, 'UK-LDN-01', 'Emma White', 12, 'Operations');
INSERT INTO projects (department_id, title, priority_level, description, version_code, is_flagged) VALUES (4, 'GDPR Audit', 5, 'Reviewing customer data handling', 'V1.0', TRUE);
INSERT INTO project_members (project_id, full_name, role, salary_tier, project_access_token) VALUES (4, 'David Black', 'Legal Counsel', 5, 'SECURE-TOKEN-001');
INSERT INTO project_tasks (project_id, title, estimated_hours, priority_label, difficulty_rating) VALUES (4, 'Policy Update', 100, 'High', 9);

INSERT INTO companies (name, industry, established_date, contact_email, region, office_count, is_public) VALUES ('Health Path', 'Healthcare', '2020-02-14', 'contact@health.com', 'US', 2, FALSE);
INSERT INTO company_departments (company_id, name, budget, location_code, manager_name, floor_number, category) VALUES (5, 'Patient Records', 450000.00, 'US-TX-04', 'Mark Green', 1, 'Data');
INSERT INTO projects (department_id, title, priority_level, description, version_code, is_flagged) VALUES (5, 'Electronic Health Records', 4, 'Standardizing patient charts', 'V2.1', FALSE);
INSERT INTO project_members (project_id, full_name, role, salary_tier, project_access_token) VALUES (5, 'Lisa Blue', 'Nurse Manager', 3, 'HEALTH-KEY-002');
INSERT INTO project_tasks (project_id, title, estimated_hours, priority_label, difficulty_rating) VALUES (5, 'Audit Records', 50, 'Medium', 7);

INSERT INTO companies (name, industry, established_date, contact_email, region, office_count, is_public) VALUES ('Auto Dynamics', 'Automotive', '2005-07-30', 'hello@auto.com', 'APAC', 8, TRUE);
INSERT INTO company_departments (company_id, name, budget, location_code, manager_name, floor_number, category) VALUES (6, 'Design', 950000.00, 'JP-TK-05', 'Kenji Sato', 5, 'Creative');
INSERT INTO projects (department_id, title, priority_level, description, version_code, is_flagged) VALUES (6, 'Electric Engine Prototype', 5, 'Next gen powertrain development', 'EV-X1', TRUE);
INSERT INTO project_members (project_id, full_name, role, salary_tier, project_access_token) VALUES (6, 'Yuki Tanaka', 'Mechanical Engineer', 4, 'AUTO-KEY-003');
INSERT INTO project_tasks (project_id, title, estimated_hours, priority_label, difficulty_rating) VALUES (6, 'Simulation Testing', 200, 'High', 10);

INSERT INTO companies (name, industry, established_date, contact_email, region, office_count, is_public) VALUES ('Edu Plus', 'Education', '2021-03-01', 'info@edu.com', 'Global', 1, FALSE);
INSERT INTO company_departments (company_id, name, budget, location_code, manager_name, floor_number, category) VALUES (7, 'Curriculum', 150000.00, 'CA-ON-06', 'Nancy Grey', 2, 'Academic');
INSERT INTO projects (department_id, title, priority_level, description, version_code, is_flagged) VALUES (7, 'Learning Management System', 2, 'Student progress tracking', 'LMS-1', FALSE);
INSERT INTO project_members (project_id, full_name, role, salary_tier, project_access_token) VALUES (7, 'Brian Pink', 'Educator', 2, 'EDU-KEY-004');
INSERT INTO project_tasks (project_id, title, estimated_hours, priority_label, difficulty_rating) VALUES (7, 'Course Upload', 10, 'Low', 3);

INSERT INTO companies (name, industry, established_date, contact_email, region, office_count, is_public) VALUES ('Food Mart', 'Food', '1980-01-01', 'contact@food.com', 'US', 50, TRUE);
INSERT INTO company_departments (company_id, name, budget, location_code, manager_name, floor_number, category) VALUES (8, 'Supply Chain', 2000000.00, 'US-FL-07', 'Paul Yellow', 1, 'Operations');
INSERT INTO projects (department_id, title, priority_level, description, version_code, is_flagged) VALUES (8, 'Cold Storage Expansion', 4, 'New freezer facilities', 'CF-01', FALSE);
INSERT INTO project_members (project_id, full_name, role, salary_tier, project_access_token) VALUES (8, 'Tina Purple', 'Logistician', 3, 'FOOD-KEY-005');
INSERT INTO project_tasks (project_id, title, estimated_hours, priority_label, difficulty_rating) VALUES (8, 'Vendor Review', 30, 'Medium', 5);

INSERT INTO companies (name, industry, established_date, contact_email, region, office_count, is_public) VALUES ('Travel Easy', 'Travel', '2012-08-08', 'sales@travel.com', 'Global', 10, TRUE);
INSERT INTO company_departments (company_id, name, budget, location_code, manager_name, floor_number, category) VALUES (9, 'Booking', 600000.00, 'IT-RM-08', 'Luigi Cyan', 3, 'Customer Support');
INSERT INTO projects (department_id, title, priority_level, description, version_code, is_flagged) VALUES (9, 'Mobile App Refresh', 3, 'Redesign UI/UX', 'APP-2.0', FALSE);
INSERT INTO project_members (project_id, full_name, role, salary_tier, project_access_token) VALUES (9, 'Marco Gold', 'Designer', 3, 'TRAVEL-KEY-006');
INSERT INTO project_tasks (project_id, title, estimated_hours, priority_label, difficulty_rating) VALUES (9, 'Feedback Analysis', 25, 'Medium', 4);

INSERT INTO companies (name, industry, established_date, contact_email, region, office_count, is_public) VALUES ('Sport Focus', 'Sports', '2000-12-25', 'hello@sport.com', 'Global', 20, TRUE);
INSERT INTO company_departments (company_id, name, budget, location_code, manager_name, floor_number, category) VALUES (10, 'Events', 5000000.00, 'AU-SY-09', 'Kelly Silver', 4, 'Marketing');
INSERT INTO projects (department_id, title, priority_level, description, version_code, is_flagged) VALUES (10, 'Marathon Organization', 5, 'Annual city marathon', 'MAR-2024', TRUE);
INSERT INTO project_members (project_id, full_name, role, salary_tier, project_access_token) VALUES (10, 'Bob Bronze', 'Event Planner', 4, 'SPORT-KEY-007');
INSERT INTO project_tasks (project_id, title, estimated_hours, priority_label, difficulty_rating) VALUES (10, 'Sponsorship Acquisition', 150, 'High', 8);

SELECT * FROM companies;
SELECT * FROM company_departments;
SELECT * FROM projects;
SELECT * FROM project_members;
SELECT * FROM project_tasks;