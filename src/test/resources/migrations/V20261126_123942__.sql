DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS office_locations;
DROP TABLE IF EXISTS organization_metadata;
DROP ROLE IF EXISTS admin_user;
DROP ROLE IF EXISTS analyst_user;
CREATE ROLE admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE organization_metadata (
    id SERIAL PRIMARY KEY,
    org_name TEXT NOT NULL,
    tax_id TEXT NOT NULL,
    established_date DATE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE office_locations (
    id SERIAL PRIMARY KEY,
    city TEXT NOT NULL,
    country TEXT NOT NULL,
    floor_count INTEGER,
    zip_code TEXT
);
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    dept_name TEXT NOT NULL,
    head_of_department TEXT,
    budget_allocation NUMERIC(15, 2),
    location_id INTEGER REFERENCES office_locations(id)
);
CREATE TABLE employee_details (
    id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    hire_date DATE,
    salary NUMERIC(12, 2),
    department_id INTEGER REFERENCES departments(id),
    job_title TEXT,
    performance_score INTEGER,
    is_full_time BOOLEAN
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    start_date DATE,
    end_date DATE,
    total_cost NUMERIC(15, 2),
    status_code TEXT
);
CREATE TABLE project_milestones (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    milestone_name TEXT NOT NULL,
    due_date DATE,
    completion_percentage INTEGER
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employee_details(id),
    project_id INTEGER REFERENCES projects(id),
    role_assignment TEXT,
    hours_allocated INTEGER
);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO admin_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
ALTER TABLE employee_details ADD COLUMN middle_name TEXT;
ALTER TABLE employee_details ADD COLUMN emergency_contact_name TEXT;
ALTER TABLE employee_details ADD COLUMN emergency_contact_phone TEXT;
ALTER TABLE employee_details ADD COLUMN home_address TEXT;
ALTER TABLE employee_details ADD COLUMN blood_type TEXT;
ALTER TABLE employee_details ADD COLUMN linkedin_url TEXT;
ALTER TABLE employee_details ADD COLUMN github_url TEXT;
ALTER TABLE employee_details ADD COLUMN bio_summary TEXT;
ALTER TABLE projects ADD COLUMN client_name TEXT;
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN funding_source TEXT;
ALTER TABLE projects ADD COLUMN complexity_level INTEGER;
ALTER TABLE projects ADD COLUMN risks_identified BOOLEAN;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE projects ADD COLUMN priority_rank INTEGER;
ALTER TABLE departments ADD COLUMN internal_code TEXT;
ALTER TABLE departments ADD COLUMN office_phone TEXT;
ALTER TABLE departments ADD COLUMN server_room_id TEXT;
ALTER TABLE departments ADD COLUMN meeting_room_count INTEGER;
ALTER TABLE departments ADD COLUMN has_kitchen BOOLEAN;
ALTER TABLE departments ADD COLUMN security_level INTEGER;
ALTER TABLE office_locations ADD COLUMN latitude DOUBLE PRECISION;
ALTER TABLE office_locations ADD COLUMN longitude DOUBLE PRECISION;
ALTER TABLE office_locations ADD COLUMN square_footage INTEGER;
ALTER TABLE office_locations ADD COLUMN ventilation_system_type TEXT;
ALTER TABLE office_locations ADD COLUMN energy_rating TEXT;
ALTER TABLE office_locations ADD COLUMN parking_spaces INTEGER;
ALTER TABLE project_milestones ADD COLUMN deliverables_list TEXT;
ALTER TABLE project_milestones ADD COLUMN dependency_milestone_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN auditor_notes TEXT;
ALTER TABLE project_milestones ADD COLUMN quality_assurance_status TEXT;
ALTER TABLE project_milestones ADD COLUMN last_reviewed_by TEXT;
ALTER TABLE project_milestones ADD COLUMN review_date DATE;
ALTER TABLE project_assignments ADD COLUMN skill_set_utilized TEXT;
ALTER TABLE project_assignments ADD COLUMN peer_review_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN overtime_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN vacation_overlap BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN assigned_manager_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN workspace_desk_number TEXT;
INSERT INTO office_locations (city, country, floor_count, zip_code) VALUES ('New York', 'USA', 10, '10001');
INSERT INTO departments (dept_name, budget_allocation) VALUES ('Engineering', 500000.00);
INSERT INTO employee_details (first_name, last_name, email) VALUES ('John', 'Doe', 'john.doe@example.com');
INSERT INTO projects (project_name, status_code) VALUES ('Alpha Migration', 'IN_PROGRESS');
INSERT INTO project_milestones (project_id, milestone_name) VALUES (1, 'Phase 1 Completion');
INSERT INTO project_assignments (employee_id, project_id) VALUES (1, 1);
UPDATE employee_details SET performance_score = 95 WHERE id = 1;
UPDATE projects SET total_cost = 75000.50 WHERE id = 1;
UPDATE departments SET head_of_department = 'Jane Smith' WHERE dept_name = 'Engineering';
UPDATE office_locations SET floor_count = 12 WHERE city = 'New York';
UPDATE project_milestones SET completion_percentage = 50 WHERE milestone_name = 'Phase 1 Completion';
UPDATE project_assignments SET role_assignment = 'Lead Developer' WHERE id = 1;
INSERT INTO organization_metadata (org_name, tax_id, established_date) VALUES ('Global Corp', 'TAX-998877', '2020-01-01');
UPDATE organization_metadata SET is_active = TRUE WHERE id = 1;
DELETE FROM project_assignments WHERE id = 1000;
DELETE FROM project_milestones WHERE id = 1000;
DELETE FROM projects WHERE id = 1000;
DELETE FROM employee_details WHERE id = 1000;
DELETE FROM departments WHERE id = 1000;
DELETE FROM office_locations WHERE id = 1000;
DELETE FROM organization_metadata WHERE id = 1000;