DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS intern_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id),
    status VARCHAR(50)
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255),
    priority INTEGER,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    notes TEXT
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER intern_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO intern_user;
GRANT SELECT ON employees TO intern_user;
GRANT SELECT ON projects TO intern_user;
GRANT SELECT ON project_tasks TO intern_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 100000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 300000.00, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Support', 150000.00, 'Building E');

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 85000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 92000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', 2, 65000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'White', 'bob.white@corp.com', 3, 70000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Charlie', 'Green', 'charlie.green@corp.com', 4, 75000);

INSERT INTO projects (title, description, status, department_id) VALUES ('Migration Alpha', 'System migration to PSQL 16', 'ACTIVE', 1);
INSERT INTO projects (title, description, status, department_id) VALUES ('Campaign Beta', 'Winter marketing push', 'PLANNED', 3);
INSERT INTO projects (title, description, status, department_id) VALUES ('Retention Gamma', 'Customer churn reduction', 'ACTIVE', 4);

INSERT INTO project_tasks (project_id, task_name, priority, notes) VALUES (1, 'Setup Database', 1, 'Initial migration');
INSERT INTO project_tasks (project_id, task_name, priority, notes) VALUES (1, 'Run Tests', 2, 'Ensure consistency');
INSERT INTO project_tasks (project_id, task_name, priority, notes) VALUES (2, 'Design Banners', 1, 'Creative phase');
INSERT INTO project_tasks (project_id, task_name, priority, notes) VALUES (3, 'Analyze Data', 1, 'Deep dive into logs');
INSERT INTO project_tasks (project_id, task_name, priority, notes) VALUES (3, 'Contact Leads', 2, 'Follow up emails');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 3;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;

UPDATE departments SET internal_code = 'ENG-01' WHERE id = 1;
UPDATE departments SET internal_code = 'HR-01' WHERE id = 2;
UPDATE departments SET internal_code = 'MKT-01' WHERE id = 3;
UPDATE departments SET internal_code = 'SLS-01' WHERE id = 4;
UPDATE departments SET internal_code = 'SUP-01' WHERE id = 5;

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Senior Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 4, 'Coordinator');
INSERT INTO project_members (project_id, employee_id, role) VALUES (3, 5, 'Sales Lead');

UPDATE employees SET phone_number = '555-0101', office_room = '101' WHERE id = 1;
UPDATE employees SET phone_number = '555-0102', office_room = '102' WHERE id = 2;
UPDATE employees SET phone_number = '555-0103', office_room = '201' WHERE id = 3;
UPDATE employees SET phone_number = '555-0104', office_room = '301' WHERE id = 4;
UPDATE employees SET phone_number = '555-0105', office_room = '401' WHERE id = 5;

UPDATE project_tasks SET estimated_hours = 40 WHERE project_id = 1;
UPDATE project_tasks SET estimated_hours = 20 WHERE project_id = 2;
UPDATE project_tasks SET estimated_hours = 60 WHERE project_id = 3;

ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 1;

INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Security Review', 1, 10);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (2, 'Review Drafts', 2, 5);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (3, 'Update CRM', 3, 15);

UPDATE projects SET status = 'COMPLETED' WHERE id = 1 AND title = 'Migration Alpha';
UPDATE employees SET salary = salary * 1.05 WHERE department_id = 1;

ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(id);

UPDATE departments SET manager_id = 1 WHERE id = 1;
UPDATE departments SET manager_id = 3 WHERE id = 2;
UPDATE departments SET manager_id = 4 WHERE id = 3;

INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 3, 'HR Consultant');
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Backup Verification', 1, 2);

ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
UPDATE projects SET budget_estimate = 50000.00 WHERE id = 1;
UPDATE projects SET budget_estimate = 25000.00 WHERE id = 2;
UPDATE projects SET budget_estimate = 15000.00 WHERE id = 3;

UPDATE project_tasks SET notes = 'Urgent' WHERE priority = 1;
UPDATE project_tasks SET notes = 'Normal' WHERE priority = 2;
UPDATE project_tasks SET notes = 'Low' WHERE priority = 3;

ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);

UPDATE employees SET emergency_contact = 'Jane Doe', blood_type = 'O+' WHERE id = 1;
UPDATE employees SET emergency_contact = 'John Smith', blood_type = 'A-' WHERE id = 2;

ALTER TABLE departments ADD COLUMN region VARCHAR(50);
UPDATE departments SET region = 'North' WHERE id = 1;
UPDATE departments SET region = 'South' WHERE id = 2;
UPDATE departments SET region = 'East' WHERE id = 3;
UPDATE departments SET region = 'West' WHERE id = 4;

ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
UPDATE project_members SET hours_allocated = 100 WHERE employee_id = 1;
UPDATE project_members SET hours_allocated = 80 WHERE employee_id = 2;

ALTER TABLE employees ADD COLUMN certifications TEXT;
UPDATE employees SET certifications = 'PMP, ITIL' WHERE id = 1;
UPDATE employees SET certifications = 'AWS Certified' WHERE id = 2;

ALTER TABLE projects ADD COLUMN contact_email VARCHAR(255);
UPDATE projects SET contact_email = 'pm@corp.com' WHERE id = 1;
UPDATE projects SET contact_email = 'mkt@corp.com' WHERE id = 2;

ALTER TABLE project_tasks ADD COLUMN tag VARCHAR(50);
UPDATE project_tasks SET tag = 'INFRA' WHERE project_id = 1;
UPDATE project_tasks SET tag = 'SALES' WHERE project_id = 3;

ALTER TABLE employees ADD COLUMN access_level INTEGER DEFAULT 1;
UPDATE employees SET access_level = 3 WHERE id = 1;
UPDATE employees SET access_level = 2 WHERE id = 2;

ALTER TABLE projects ADD COLUMN severity INTEGER DEFAULT 1;
UPDATE projects SET severity = 5 WHERE id = 1;

ALTER TABLE project_members ADD COLUMN active_participation BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN website_url VARCHAR(255);
UPDATE departments SET website_url = 'https://eng.corp.com' WHERE id = 1;

ALTER TABLE employees ADD COLUMN workspace_floor INTEGER;
UPDATE employees SET workspace_floor = 1 WHERE id = 1;
UPDATE employees SET workspace_floor = 2 WHERE id = 2;

ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER REFERENCES employees(id);
UPDATE project_tasks SET reviewer_id = 2 WHERE project_id = 1;

ALTER TABLE projects ADD COLUMN tags VARCHAR(255)[];
UPDATE projects SET tags = ARRAY['urgent', 'external'] WHERE id = 1;

ALTER TABLE employees ADD COLUMN shift_start_hour INTEGER;
UPDATE employees SET shift_start_hour = 9 WHERE id = 1;

ALTER TABLE projects ADD COLUMN parent_project_id INTEGER REFERENCES projects(id);
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;

UPDATE projects SET parent_project_id = 1 WHERE id = 3;
UPDATE project_tasks SET is_billable = FALSE WHERE tag = 'INFRA';

ALTER TABLE departments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN vacation_days INTEGER DEFAULT 20;

ALTER TABLE project_tasks ADD COLUMN dependencies VARCHAR(255);
UPDATE project_tasks SET dependencies = 'Task 1' WHERE id = 2;

ALTER TABLE projects ADD COLUMN audit_log TEXT;
UPDATE projects SET audit_log = 'Initial creation' WHERE id = 1;

ALTER TABLE employees ADD COLUMN favorite_color VARCHAR(20);
UPDATE employees SET favorite_color = 'Blue' WHERE id = 1;

ALTER TABLE departments ADD COLUMN floor_plan_url VARCHAR(255);
UPDATE departments SET floor_plan_url = 'http://maps.corp.com/eng' WHERE id = 1;

ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT FALSE;
UPDATE projects SET is_public = TRUE WHERE id = 3;

ALTER TABLE employees ADD COLUMN manager_id INTEGER REFERENCES employees(id);
UPDATE employees SET manager_id = 2 WHERE id = 1;

ALTER TABLE project_members ADD COLUMN performance_rating INTEGER;
UPDATE project_members SET performance_rating = 5 WHERE employee_id = 1;

ALTER TABLE project_tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
UPDATE projects SET category = 'IT' WHERE id = 1;

ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
UPDATE employees SET secondary_email = 'private@gmail.com' WHERE id = 1;

ALTER TABLE departments ADD COLUMN max_occupancy INTEGER;
UPDATE departments SET max_occupancy = 50 WHERE id = 1;

ALTER TABLE projects ADD COLUMN theme_color VARCHAR(10);
UPDATE projects SET theme_color = '#FF0000' WHERE id = 1;

ALTER TABLE project_tasks ADD COLUMN sprint_name VARCHAR(50);
UPDATE project_tasks SET sprint_name = 'Sprint 1' WHERE project_id = 1;

ALTER TABLE employees ADD COLUMN profile_summary TEXT;
UPDATE employees SET profile_summary = 'Senior engineer with 10 years experience.' WHERE id = 1;

ALTER TABLE departments ADD COLUMN region_manager_id INTEGER REFERENCES employees(id);
UPDATE departments SET region_manager_id = 3 WHERE id = 1;

ALTER TABLE projects ADD COLUMN created_by_user VARCHAR(50);
UPDATE projects SET created_by_user = 'Admin' WHERE id = 1;

ALTER TABLE project_tasks ADD COLUMN complexity_points INTEGER;
UPDATE project_tasks SET complexity_points = 5 WHERE id = 1;

ALTER TABLE employees ADD COLUMN home_address TEXT;
UPDATE employees SET home_address = '123 Maple St.' WHERE id = 1;

ALTER TABLE departments ADD COLUMN operating_hours_start TIME;
UPDATE departments SET operating_hours_start = '08:00:00' WHERE id = 1;

ALTER TABLE projects ADD COLUMN version_number VARCHAR(10);
UPDATE projects SET version_number = '1.0.0' WHERE id = 1;

ALTER TABLE project_tasks ADD COLUMN effort_estimate_days INTEGER;
UPDATE project_tasks SET effort_estimate_days = 2 WHERE id = 1;

ALTER TABLE employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
UPDATE employees SET is_remote = TRUE WHERE id = 1;

ALTER TABLE departments ADD COLUMN is_branch BOOLEAN DEFAULT FALSE;
UPDATE departments SET is_branch = TRUE WHERE id = 2;

ALTER TABLE projects ADD COLUMN external_reference_id VARCHAR(50);
UPDATE projects SET external_reference_id = 'REF-999' WHERE id = 1;

ALTER TABLE project_tasks ADD COLUMN progress_percentage INTEGER;
UPDATE project_tasks SET progress_percentage = 50 WHERE id = 1;

ALTER TABLE employees ADD COLUMN retirement_eligibility BOOLEAN DEFAULT FALSE;
UPDATE employees SET retirement_eligibility = FALSE WHERE id = 1;

ALTER TABLE departments ADD COLUMN parking_spots_count INTEGER;
UPDATE departments SET parking_spots_count = 10 WHERE id = 1;

ALTER TABLE projects ADD COLUMN meeting_room_id INTEGER;
UPDATE projects SET meeting_room_id = 101 WHERE id = 1;

ALTER TABLE project_tasks ADD COLUMN validation_date DATE;
UPDATE project_tasks SET validation_date = CURRENT_DATE WHERE id = 1;

ALTER TABLE employees ADD COLUMN hobbies TEXT[];
UPDATE employees SET hobbies = ARRAY['Coding', 'Hiking'] WHERE id = 1;

ALTER TABLE departments ADD COLUMN primary_tech_stack TEXT;
UPDATE departments SET primary_tech_stack = 'Java, PostgreSQL, React' WHERE id = 1;

ALTER TABLE projects ADD COLUMN launch_date TIMESTAMP;
UPDATE projects SET launch_date = CURRENT_TIMESTAMP WHERE id = 1;

ALTER TABLE project_tasks ADD COLUMN comments TEXT;
UPDATE project_tasks SET comments = 'Proceed with caution' WHERE id = 1;

ALTER TABLE employees ADD COLUMN office_building_number INTEGER;
UPDATE employees SET office_building_number = 1 WHERE id = 1;

ALTER TABLE departments ADD COLUMN service_level_agreement TEXT;
UPDATE departments SET service_level_agreement = '99.9% Uptime' WHERE id = 1;

ALTER TABLE projects ADD COLUMN is_template BOOLEAN DEFAULT FALSE;
UPDATE projects SET is_template = FALSE WHERE id = 1;

ALTER TABLE project_tasks ADD COLUMN task_type VARCHAR(20);
UPDATE project_tasks SET task_type = 'Feature' WHERE id = 1;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
UPDATE employees SET middle_name = 'Alexander' WHERE id = 1;

ALTER TABLE departments ADD COLUMN security_zone VARCHAR(10);
UPDATE departments SET security_zone = 'A' WHERE id = 1;

ALTER TABLE projects ADD COLUMN risk_score INTEGER;
UPDATE projects SET risk_score = 2 WHERE id = 1;

ALTER TABLE project_tasks ADD COLUMN reviewer_notes TEXT;
UPDATE project_tasks SET reviewer_notes = 'Reviewed successfully' WHERE id = 1;

ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
UPDATE employees SET preferred_language = 'English' WHERE id = 1;

ALTER TABLE departments ADD COLUMN budget_fiscal_year INTEGER;
UPDATE departments SET budget_fiscal_year = 2024 WHERE id = 1;

ALTER TABLE projects ADD COLUMN customer_segment VARCHAR(50);
UPDATE projects SET customer_segment = 'Enterprise' WHERE id = 1;

ALTER TABLE project_tasks ADD COLUMN sequence_order INTEGER;
UPDATE project_tasks SET sequence_order = 1 WHERE id = 1;

ALTER TABLE employees ADD COLUMN last_promotion_date DATE;
UPDATE employees SET last_promotion_date = '2023-01-01' WHERE id = 1;

ALTER TABLE departments ADD COLUMN contact_extension VARCHAR(10);
UPDATE departments SET contact_extension = 'x1234' WHERE id = 1;

ALTER TABLE projects ADD COLUMN priority_label VARCHAR(20);
UPDATE projects SET priority_label = 'High' WHERE id = 1;

ALTER TABLE project_tasks ADD COLUMN reminder_sent BOOLEAN DEFAULT FALSE;
UPDATE project_tasks SET reminder_sent = TRUE WHERE id = 1;

ALTER TABLE employees ADD COLUMN preferred_contact_method VARCHAR(20);
UPDATE employees SET preferred_contact_method = 'Email' WHERE id = 1;

ALTER TABLE departments ADD COLUMN building_owner VARCHAR(100);
UPDATE departments SET building_owner = 'Corp Holdings' WHERE id = 1;

ALTER TABLE projects ADD COLUMN project_lead_id INTEGER REFERENCES employees(id);
UPDATE projects SET project_lead_id = 1 WHERE id = 1;

ALTER TABLE project_tasks ADD COLUMN is_external BOOLEAN DEFAULT FALSE;
UPDATE project_tasks SET is_external = FALSE WHERE id = 1;

ALTER TABLE employees ADD COLUMN is_contractor BOOLEAN DEFAULT FALSE;
UPDATE employees SET is_contractor = FALSE WHERE id = 1;

ALTER TABLE departments ADD COLUMN cafeteria_available BOOLEAN DEFAULT TRUE;
UPDATE departments SET cafeteria_available = TRUE WHERE id = 1;

ALTER TABLE projects ADD COLUMN architecture_type VARCHAR(50);
UPDATE projects SET architecture_type = 'Microservices' WHERE id = 1;

ALTER TABLE project_tasks ADD COLUMN severity_level VARCHAR(20);
UPDATE project_tasks SET severity_level = 'Medium' WHERE id = 1;

ALTER TABLE employees ADD COLUMN fitness_points INTEGER DEFAULT 0;
UPDATE employees SET fitness_points = 100 WHERE id = 1;

ALTER TABLE departments ADD COLUMN floor_level INTEGER;
UPDATE departments SET floor_level = 1 WHERE id = 1;

ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(255);
UPDATE projects SET documentation_url = 'https://docs.corp.com/alpha' WHERE id = 1;

ALTER TABLE project_tasks ADD COLUMN approval_id INTEGER;
UPDATE project_tasks SET approval_id = 2 WHERE id = 1;

ALTER TABLE employees ADD COLUMN social_security_fragment VARCHAR(4);
UPDATE employees SET social_security_fragment = '1234' WHERE id = 1;

ALTER TABLE departments ADD COLUMN meeting_room_count INTEGER;
UPDATE departments SET meeting_room_count = 5 WHERE id = 1;

ALTER TABLE projects ADD COLUMN git_repository_url VARCHAR(255);
UPDATE projects SET git_repository_url = 'https://git.corp.com/alpha' WHERE id = 1;

ALTER TABLE project_tasks ADD COLUMN time_spent_hours INTEGER;
UPDATE project_tasks SET time_spent_hours = 5 WHERE id = 1;

ALTER TABLE employees ADD COLUMN office_ip_range VARCHAR(50);
UPDATE employees SET office_ip_range = '10.0.0.0/24' WHERE id = 1;

ALTER TABLE departments ADD COLUMN public_access_permitted BOOLEAN DEFAULT FALSE;
UPDATE departments SET public_access_permitted = FALSE WHERE id = 1;

ALTER TABLE projects ADD COLUMN release_phase VARCHAR(50);
UPDATE projects SET release_phase = 'Production' WHERE id = 1;

ALTER TABLE project_tasks ADD COLUMN is_recurrent BOOLEAN DEFAULT FALSE;
UPDATE project_tasks SET is_recurrent = FALSE WHERE id = 1;

ALTER TABLE employees ADD COLUMN active_project_count INTEGER;
UPDATE employees SET active_project_count = 1 WHERE id = 1;

ALTER TABLE departments ADD COLUMN maintenance_schedule TEXT;
UPDATE departments SET maintenance_schedule = 'Monthly' WHERE id = 1;

ALTER TABLE projects ADD COLUMN is_sensitive BOOLEAN DEFAULT TRUE;
UPDATE projects SET is_sensitive = TRUE WHERE id = 1;

ALTER TABLE project_tasks ADD COLUMN last_modified_by VARCHAR(50);
UPDATE project_tasks SET last_modified_by = 'Admin' WHERE id = 1;

ALTER TABLE employees ADD COLUMN desk_location VARCHAR(50);
UPDATE employees SET desk_location = 'A-12' WHERE id = 1;

ALTER TABLE departments ADD COLUMN primary_contact_id INTEGER REFERENCES employees(id);
UPDATE departments SET primary_contact_id = 1 WHERE id = 1;

ALTER TABLE projects ADD COLUMN target_market VARCHAR(50);
UPDATE projects SET target_market = 'Global' WHERE id = 1;

ALTER TABLE project_tasks ADD COLUMN feedback_required BOOLEAN DEFAULT TRUE;
UPDATE project_tasks SET feedback_required = TRUE WHERE id = 1;

ALTER TABLE employees ADD COLUMN internal_rank INTEGER;
UPDATE employees SET internal_rank = 1 WHERE id = 1;

ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
UPDATE departments SET region_code = 'N-AM' WHERE id = 1;

ALTER TABLE projects ADD COLUMN launch_quarter VARCHAR(10);
UPDATE projects SET launch_quarter = 'Q4' WHERE id = 1;

ALTER TABLE project_tasks ADD COLUMN resolution_details TEXT;
UPDATE project_tasks SET resolution_details = 'Resolved' WHERE id = 1;

ALTER TABLE employees ADD COLUMN mentor_id INTEGER REFERENCES employees(id);
UPDATE employees SET mentor_id = 2 WHERE id = 1;

ALTER TABLE departments ADD COLUMN fire_safety_rating VARCHAR(10);
UPDATE departments SET fire_safety_rating = 'Gold' WHERE id = 1;

ALTER TABLE projects ADD COLUMN status_history TEXT;
UPDATE projects SET status_history = 'Planned -> Active' WHERE id = 1;

ALTER TABLE project_tasks ADD COLUMN milestone_id INTEGER;
UPDATE project_tasks SET milestone_id = 1 WHERE id = 1;

ALTER TABLE employees ADD COLUMN primary_skill VARCHAR(50);
UPDATE employees SET primary_skill = 'SQL' WHERE id = 1;

ALTER TABLE departments ADD COLUMN environmental_rating VARCHAR(10);
UPDATE departments SET environmental_rating = 'A+' WHERE id = 1;

ALTER TABLE projects ADD COLUMN owner_id INTEGER REFERENCES employees(id);
UPDATE projects SET owner_id = 1 WHERE id = 1;

ALTER TABLE project_tasks ADD COLUMN completion_status_date TIMESTAMP;
UPDATE project_tasks SET completion_status_date = CURRENT_TIMESTAMP WHERE id = 1;

ALTER TABLE employees ADD COLUMN office_supply_budget NUMERIC(10,2);
UPDATE employees SET office_supply_budget = 500.00 WHERE id = 1;

ALTER TABLE departments ADD COLUMN emergency_contact_number VARCHAR(20);
UPDATE departments SET emergency_contact_number = '555-9999' WHERE id = 1;

ALTER TABLE projects ADD COLUMN priority_weight INTEGER;
UPDATE projects SET priority_weight = 10 WHERE id = 1;

ALTER TABLE project_tasks ADD COLUMN complexity_factor FLOAT;
UPDATE project_tasks SET complexity_factor = 1.5 WHERE id = 1;

ALTER TABLE employees ADD COLUMN is_part_time BOOLEAN DEFAULT FALSE;
UPDATE employees SET is_part_time = FALSE WHERE id = 1;

ALTER TABLE departments ADD COLUMN total_staff_count INTEGER;
UPDATE departments SET total_staff_count = 20 WHERE id = 1;

ALTER TABLE projects ADD COLUMN review_cycle_days INTEGER;
UPDATE projects SET review_cycle_days = 30 WHERE id = 1;

ALTER TABLE project_tasks ADD COLUMN dependency_type VARCHAR(20);
UPDATE project_tasks SET dependency_type = 'Finish-to-Start' WHERE id = 1;

ALTER TABLE employees ADD COLUMN last_training_date DATE;
UPDATE employees SET last_training_date = '2024-01-01' WHERE id = 1;

ALTER TABLE departments ADD COLUMN secondary_building_location VARCHAR(50);
UPDATE departments SET secondary_building_location = 'Annex' WHERE id = 1;

ALTER TABLE projects ADD COLUMN project_phase VARCHAR(50);
UPDATE projects SET project_phase = 'Development' WHERE id = 1;

ALTER TABLE project_tasks ADD COLUMN resource_group VARCHAR(50);
UPDATE project_tasks SET resource_group = 'DevTeam' WHERE id = 1;

ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
UPDATE employees SET years_of_experience = 10 WHERE id = 1;

ALTER TABLE departments ADD COLUMN is_active_department BOOLEAN DEFAULT TRUE;
UPDATE departments SET is_active_department = TRUE WHERE id = 1;

ALTER TABLE projects ADD COLUMN completion_target_date DATE;
UPDATE projects SET completion_target_date = '2025-01-01' WHERE id = 1;

ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
UPDATE project_tasks SET sub_task_count = 0 WHERE id = 1;

ALTER TABLE employees ADD COLUMN performance_review_score FLOAT;
UPDATE employees SET performance_review_score = 4.8 WHERE id = 1;

ALTER TABLE departments ADD COLUMN department_head_email VARCHAR(255);
UPDATE departments SET department_head_email = 'head@corp.com' WHERE id = 1;

ALTER TABLE projects ADD COLUMN success_metrics TEXT;
UPDATE projects SET success_metrics = 'High Performance' WHERE id = 1;

ALTER TABLE project_tasks ADD COLUMN audit_trail_id VARCHAR(50);
UPDATE project_tasks SET audit_trail_id = 'AT-001' WHERE id = 1;

ALTER TABLE employees ADD COLUMN current_shift_id INTEGER;
UPDATE employees SET current_shift_id = 1 WHERE id = 1;

ALTER TABLE departments ADD COLUMN building_id_code VARCHAR(10);
UPDATE departments SET building_id_code = 'BLD-1' WHERE id = 1;

ALTER TABLE projects ADD COLUMN is_cross_departmental BOOLEAN DEFAULT FALSE;
UPDATE projects SET is_cross_departmental = TRUE WHERE id = 1;

ALTER TABLE project_tasks ADD COLUMN blocked_by_task_id INTEGER;
UPDATE project_tasks SET blocked_by_task_id = 2 WHERE id = 1;

ALTER TABLE employees ADD COLUMN internal_directory_visibility BOOLEAN DEFAULT TRUE;
UPDATE employees SET internal_directory_visibility = TRUE WHERE id = 1;

ALTER TABLE departments ADD COLUMN operating_budget_limit NUMERIC(15,2);
UPDATE departments SET operating_budget_limit = 1000000.00 WHERE id = 1;

ALTER TABLE projects ADD COLUMN team_size_estimate INTEGER;
UPDATE projects SET team_size_estimate = 10 WHERE id = 1;

ALTER TABLE project_tasks ADD COLUMN time_tracking_enabled BOOLEAN DEFAULT TRUE;
UPDATE project_tasks SET time_tracking_enabled = TRUE WHERE id = 1;

ALTER TABLE employees ADD COLUMN tax_status VARCHAR(20);
UPDATE employees SET tax_status = 'Full' WHERE id = 1;

ALTER TABLE departments ADD COLUMN secondary_contact_name VARCHAR(100);
UPDATE departments SET secondary_contact_name = 'Assistant' WHERE id = 1;

ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
UPDATE projects SET project_type = 'Software' WHERE id = 1;

ALTER TABLE project_tasks ADD COLUMN urgency_rating INTEGER;
UPDATE project_tasks SET urgency_rating = 1 WHERE id = 1;

ALTER TABLE employees ADD COLUMN clearance_level VARCHAR(20);
UPDATE employees SET clearance_level = 'Top Secret' WHERE id = 1;

ALTER TABLE departments ADD COLUMN business_unit_code VARCHAR(20);
UPDATE departments SET business_unit_code = 'UNIT-1' WHERE id = 1;

ALTER TABLE projects ADD COLUMN estimated_roi_percentage FLOAT;
UPDATE projects SET estimated_roi_percentage = 15.5 WHERE id = 1;

ALTER TABLE project_tasks ADD COLUMN stakeholder_notified BOOLEAN DEFAULT FALSE;
UPDATE project_tasks SET stakeholder_notified = FALSE WHERE id = 1;

ALTER TABLE employees ADD COLUMN preferred_work_location VARCHAR(50);
UPDATE employees SET preferred_work_location = 'Office' WHERE id = 1;

ALTER TABLE departments ADD COLUMN access_control_list_id INTEGER;
UPDATE departments SET access_control_list_id = 100 WHERE id = 1;

ALTER TABLE projects ADD COLUMN status_update_frequency VARCHAR(20);
UPDATE projects SET status_update_frequency = 'Weekly' WHERE id = 1;

ALTER TABLE project_tasks ADD COLUMN quality_assurance_pass BOOLEAN DEFAULT FALSE;
UPDATE project_tasks SET quality_assurance_pass = FALSE WHERE id = 1;

ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(255);
UPDATE employees SET profile_picture_url = 'https://img.corp.com/john' WHERE id = 1;

ALTER TABLE departments ADD COLUMN parent_department_id INTEGER REFERENCES departments(id);
UPDATE departments SET parent_department_id = 1 WHERE id = 2;

ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
UPDATE projects SET stakeholder_email = 'lead@client.com' WHERE id = 1;

ALTER TABLE project_tasks ADD COLUMN internal_project_code VARCHAR(50);
UPDATE project_tasks SET internal_project_code = 'PROJ-1' WHERE id = 1;

ALTER TABLE employees ADD COLUMN onboarding_completed BOOLEAN DEFAULT TRUE;
UPDATE employees SET onboarding_completed = TRUE WHERE id = 1;

ALTER TABLE departments ADD COLUMN is_virtual_department BOOLEAN DEFAULT FALSE;
UPDATE departments SET is_virtual_department = FALSE WHERE id = 1;

ALTER TABLE projects ADD COLUMN complexity_rating INTEGER;
UPDATE projects SET complexity_rating = 3 WHERE id = 1;

ALTER TABLE project_tasks ADD COLUMN error_count INTEGER;
UPDATE project_tasks SET error_count = 0 WHERE id = 1;

ALTER TABLE employees ADD COLUMN badge_number VARCHAR(20);
UPDATE employees SET badge_number = 'BN-123' WHERE id = 1;

ALTER TABLE departments ADD COLUMN primary_location_zone VARCHAR(10);
UPDATE departments SET primary_location_zone = 'Z-1' WHERE id = 1;

ALTER TABLE projects ADD COLUMN priority_rank_order INTEGER;
UPDATE projects SET priority_rank_order = 1 WHERE id = 1;

ALTER TABLE project_tasks ADD COLUMN technical_debt_points INTEGER;
UPDATE project_tasks SET technical_debt_points = 5 WHERE id = 1;

ALTER TABLE employees ADD COLUMN is_manager BOOLEAN DEFAULT FALSE;
UPDATE employees SET is_manager = TRUE WHERE id = 1;

ALTER TABLE departments ADD COLUMN office_manager_id INTEGER REFERENCES employees(id);
UPDATE departments SET office_manager_id = 1 WHERE id = 1;

ALTER TABLE projects ADD COLUMN legacy_project_id VARCHAR(50);
UPDATE projects SET legacy_project_id = 'LEG-001' WHERE id = 1;

ALTER TABLE project_tasks ADD COLUMN verified_by_user VARCHAR(50);
UPDATE project_tasks SET verified_by_user = 'Admin' WHERE id = 1;

ALTER TABLE employees ADD COLUMN bonus_eligibility BOOLEAN DEFAULT TRUE;
UPDATE employees SET bonus_eligibility = TRUE WHERE id = 1;

ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(20);
UPDATE departments SET cost_center_id = 'CC-001' WHERE id = 1;

ALTER TABLE projects ADD COLUMN internal_note TEXT;
UPDATE projects SET internal_note = 'Confidential' WHERE id = 1;

ALTER TABLE project_tasks ADD COLUMN final_delivery_date DATE;
UPDATE project_tasks SET final_delivery_date = '2024-12-31' WHERE id = 1;

ALTER TABLE employees ADD COLUMN remote_access_enabled BOOLEAN DEFAULT TRUE;
UPDATE employees SET remote_access_enabled = TRUE WHERE id = 1;

ALTER TABLE departments ADD COLUMN total_budget_allocated NUMERIC(15,2);
UPDATE departments SET total_budget_allocated = 500000.00 WHERE id = 1;

ALTER TABLE projects ADD COLUMN workflow_id INTEGER;
UPDATE projects SET workflow_id = 1 WHERE id = 1;

ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
UPDATE project_tasks SET sprint_id = 1 WHERE id = 1;

ALTER TABLE employees ADD COLUMN employment_type VARCHAR(20);
UPDATE employees SET employment_type = 'Full-time' WHERE id = 1;

ALTER TABLE departments ADD COLUMN room_capacity_total INTEGER;
UPDATE departments SET room_capacity_total = 100 WHERE id = 1;

ALTER TABLE projects ADD COLUMN project_domain VARCHAR(50);
UPDATE projects SET project_domain = 'Engineering' WHERE id = 1;

ALTER TABLE project_tasks ADD COLUMN estimated_budget NUMERIC(10,2);
UPDATE project_tasks SET estimated_budget = 1000.00 WHERE id = 1;

ALTER TABLE employees ADD COLUMN parking_spot_id VARCHAR(10);
UPDATE employees SET parking_spot_id = 'A1' WHERE id = 1;

ALTER TABLE departments ADD COLUMN site_manager_id INTEGER REFERENCES employees(id);
UPDATE departments SET site_manager_id = 1 WHERE id = 1;

ALTER TABLE projects ADD COLUMN security_classification VARCHAR(20);
UPDATE projects SET security_classification = 'Public' WHERE id = 1;

ALTER TABLE project_tasks ADD COLUMN is_archived_task BOOLEAN DEFAULT FALSE;
UPDATE project_tasks SET is_archived_task = FALSE WHERE id = 1;

ALTER TABLE employees ADD COLUMN internal_portal_user_id VARCHAR(20);
UPDATE employees SET internal_portal_user_id = 'USER-1' WHERE id = 1;

ALTER TABLE departments ADD COLUMN facility_code VARCHAR(10);
UPDATE departments SET facility_code = 'FAC-1' WHERE id = 1;

ALTER TABLE projects ADD COLUMN task_count INTEGER;
UPDATE projects SET task_count = 5 WHERE id = 1;

ALTER TABLE project_tasks ADD COLUMN priority_modifier INTEGER;
UPDATE project_tasks SET priority_modifier = 0 WHERE id = 1;

ALTER TABLE employees ADD COLUMN active_since DATE;
UPDATE employees SET active_since = '2020-01-01' WHERE id = 1;

ALTER TABLE departments ADD COLUMN contact_line_id VARCHAR(10);
UPDATE departments SET contact_line_id = 'L-1' WHERE id = 1;

ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
UPDATE projects SET is_confidential = FALSE WHERE id = 1;

ALTER TABLE project_tasks ADD COLUMN issue_tracking_reference VARCHAR(50);
UPDATE project_tasks SET issue_tracking_reference = 'ISS-001' WHERE id = 1;

ALTER TABLE employees ADD COLUMN security_clearance_date DATE;
UPDATE employees SET security_clearance_date = '2023-01-01' WHERE id = 1;

ALTER TABLE departments ADD COLUMN department_name_full VARCHAR(255);
UPDATE departments SET department_name_full = 'Engineering Department' WHERE id = 1;

ALTER TABLE projects ADD COLUMN internal_owner_id INTEGER REFERENCES employees(id);
UPDATE projects SET internal_owner_id = 1 WHERE id = 1;

ALTER TABLE project_tasks ADD COLUMN sub_project_id INTEGER;
UPDATE project_tasks SET sub_project_id = 1 WHERE id = 1;

ALTER TABLE employees ADD COLUMN office_access_card_id VARCHAR(20);
UPDATE employees SET office_access_card_id = 'CARD-001' WHERE id = 1;

ALTER TABLE departments ADD COLUMN local_time_zone VARCHAR(50);
UPDATE departments SET local_time_zone = 'UTC' WHERE id = 1;

ALTER TABLE projects ADD COLUMN is_billable_project BOOLEAN DEFAULT TRUE;
UPDATE projects SET is_billable_project = TRUE WHERE id = 1;

ALTER TABLE project_tasks ADD COLUMN validation_status VARCHAR(20);
UPDATE project_tasks SET validation_status = 'Pending' WHERE id = 1;

ALTER TABLE employees ADD COLUMN office_phone_extension VARCHAR(10);
UPDATE employees SET office_phone_extension = 'x123' WHERE id = 1;

ALTER TABLE departments ADD COLUMN emergency_level VARCHAR(10);
UPDATE departments SET emergency_level = 'Low' WHERE id = 1;

ALTER TABLE projects ADD COLUMN current_status_code VARCHAR(10);
UPDATE projects SET current_status_code = 'ACT' WHERE id = 1;

ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
UPDATE project_tasks SET parent_task_id = 1 WHERE id = 2;

ALTER TABLE employees ADD COLUMN biometric_id VARCHAR(50);
UPDATE employees SET biometric_id = 'BIO-1' WHERE id = 1;

ALTER TABLE departments ADD COLUMN is_operational BOOLEAN DEFAULT TRUE;
UPDATE departments SET is_operational = TRUE WHERE id = 1;

ALTER TABLE projects ADD COLUMN project_alias VARCHAR(50);
UPDATE projects SET project_alias = 'P-Alpha' WHERE id = 1;

ALTER TABLE project_tasks ADD COLUMN assigned_date DATE;
UPDATE project_tasks SET assigned_date = CURRENT_DATE WHERE id = 1;

ALTER TABLE employees ADD COLUMN employee_id_string VARCHAR(20);
UPDATE employees SET employee_id_string = 'EMP-001' WHERE id = 1;

ALTER TABLE departments ADD COLUMN operating_budget_type VARCHAR(20);
UPDATE departments SET operating_budget_type = 'Fixed' WHERE id = 1;

ALTER TABLE projects ADD COLUMN project_category_id INTEGER;
UPDATE projects SET project_category_id = 1 WHERE id = 1;

ALTER TABLE project_tasks ADD COLUMN is_manual_override BOOLEAN DEFAULT FALSE;
UPDATE project_tasks SET is_manual_override = FALSE WHERE id = 1;

ALTER TABLE employees ADD COLUMN work_station_id VARCHAR(20);
UPDATE employees SET work_station_id = 'WS-001' WHERE id = 1;

ALTER TABLE departments ADD COLUMN regional_department_id INTEGER;
UPDATE departments SET regional_department_id = 1 WHERE id = 1;

ALTER TABLE projects ADD COLUMN completion_percentage INTEGER;
UPDATE projects SET completion_percentage = 80 WHERE id = 1;

ALTER TABLE project_tasks ADD COLUMN sprint_week_number INTEGER;
UPDATE project_tasks SET sprint_week_number = 1 WHERE id = 1;

ALTER TABLE employees ADD COLUMN social_login_id VARCHAR(50);
UPDATE employees SET social_login_id = 'SOC-001' WHERE id = 1;

ALTER TABLE departments ADD COLUMN department_location_code VARCHAR(10);
UPDATE departments SET department_location_code = 'L-01' WHERE id = 1;

ALTER TABLE projects ADD COLUMN client_id VARCHAR(20);
UPDATE projects SET client_id = 'CLI-001' WHERE id = 1;

ALTER TABLE project_tasks ADD COLUMN task_duration_days INTEGER;
UPDATE project_tasks SET task_duration_days = 5 WHERE id = 1;

ALTER TABLE employees ADD COLUMN is_active_employee BOOLEAN DEFAULT TRUE;
UPDATE employees SET is_active_employee = TRUE WHERE id = 1;

ALTER TABLE departments ADD COLUMN secondary_building_id VARCHAR(10);
UPDATE departments SET secondary_building_id = 'B-2' WHERE id = 1;

ALTER TABLE projects ADD COLUMN target_launch_date DATE;
UPDATE projects SET target_launch_date = '2025-01-01' WHERE id = 1;

ALTER TABLE project_tasks ADD COLUMN priority_override BOOLEAN DEFAULT FALSE;
UPDATE project_tasks SET priority_override = FALSE WHERE id = 1;

ALTER TABLE employees ADD COLUMN internal_role_title VARCHAR(100);
UPDATE employees SET internal_role_title = 'Software Engineer' WHERE id = 1;

ALTER TABLE departments ADD COLUMN operational_flag BOOLEAN DEFAULT TRUE;
UPDATE departments SET operational_flag = TRUE WHERE id = 1;

ALTER TABLE projects ADD COLUMN project_phase_code VARCHAR(10);
UPDATE projects SET project_phase_code = 'PH-1' WHERE id = 1;

ALTER TABLE project_tasks ADD COLUMN last_assignment_date DATE;
UPDATE project_tasks SET last_assignment_date = '2024-01-01' WHERE id = 1;

ALTER TABLE employees ADD COLUMN primary_team_id INTEGER;
UPDATE employees SET primary_team_id = 1 WHERE id = 1;

ALTER TABLE departments ADD COLUMN access_rights_template VARCHAR(20);
UPDATE departments SET access_rights_template = 'T-1' WHERE id = 1;

ALTER TABLE projects ADD COLUMN estimated_completion_time_days INTEGER;
UPDATE projects SET estimated_completion_time_days = 30 WHERE id = 1;

ALTER TABLE project_tasks ADD COLUMN is_recurring BOOLEAN DEFAULT FALSE;
UPDATE project_tasks SET is_recurring = FALSE WHERE id = 1;

ALTER TABLE employees ADD COLUMN employee_type_id INTEGER;
UPDATE employees SET employee_type_id = 1 WHERE id = 1;

ALTER TABLE departments ADD COLUMN is_external_facing BOOLEAN DEFAULT FALSE;
UPDATE departments SET is_external_facing = FALSE WHERE id = 1;

ALTER TABLE projects ADD COLUMN client_representative_email VARCHAR(255);
UPDATE projects SET client_representative_email = 'client@corp.com' WHERE id = 1;

ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
UPDATE project_tasks SET is_blocked = FALSE WHERE id = 1;

ALTER TABLE employees ADD COLUMN badge_activation_date DATE;
UPDATE employees SET badge_activation_date = '2020-01-01' WHERE id = 1;

ALTER TABLE departments ADD COLUMN facility_manager_id INTEGER REFERENCES employees(id);
UPDATE departments SET facility_manager_id = 1 WHERE id = 1;

ALTER TABLE projects ADD COLUMN project_priority_code VARCHAR(10);
UPDATE projects SET project_priority_code = 'P-1' WHERE id = 1;

ALTER TABLE project_tasks ADD COLUMN sub_task_dependency_id INTEGER;
UPDATE project_tasks SET sub_task_dependency_id = 1 WHERE id = 1;

ALTER TABLE employees ADD COLUMN internal_account_enabled BOOLEAN DEFAULT TRUE;
UPDATE employees SET internal_account_enabled = TRUE WHERE id = 1;

ALTER TABLE departments ADD COLUMN site_id VARCHAR(10);
UPDATE departments SET site_id = 'SITE-1' WHERE id = 1;

ALTER TABLE projects ADD COLUMN completion_date_estimate DATE;
UPDATE projects SET completion_date_estimate = '2025-01-01' WHERE id = 1;

ALTER TABLE project_tasks ADD COLUMN audit_required BOOLEAN DEFAULT TRUE;
UPDATE project_tasks SET audit_required = TRUE WHERE id = 1;

ALTER TABLE employees ADD COLUMN workstation_location_id VARCHAR(10);
UPDATE employees SET workstation_location_id = 'W-1' WHERE id = 1;

ALTER TABLE departments ADD COLUMN department_group_id INTEGER;
UPDATE departments SET department_group_id = 1 WHERE id = 1;

ALTER TABLE projects ADD COLUMN project_id_prefix VARCHAR(10);
UPDATE projects SET project_id_prefix = 'PROJ' WHERE id = 1;

ALTER TABLE project_tasks ADD COLUMN task_priority_id INTEGER;
UPDATE project_tasks SET task_priority_id = 1 WHERE id = 1;

ALTER TABLE employees ADD COLUMN office_floor_code VARCHAR(10);
UPDATE employees SET office_floor_code = 'F-1' WHERE id = 1;

ALTER TABLE departments ADD COLUMN security_clearance_required VARCHAR(20);
UPDATE departments SET security_clearance_required = 'None' WHERE id = 1;

ALTER TABLE projects ADD COLUMN project_manager_internal_id INTEGER REFERENCES employees(id);
UPDATE projects SET project_manager_internal_id = 1 WHERE id = 1;

ALTER TABLE project_tasks ADD COLUMN sub_task_sequence_id INTEGER;
UPDATE project_tasks SET sub_task_sequence_id = 1 WHERE id = 1;

ALTER TABLE employees ADD COLUMN last_security_training_date DATE;
UPDATE employees SET last_security_training_date = '2024-01-01' WHERE id = 1;

ALTER TABLE departments ADD COLUMN operational_zone_id VARCHAR(10);
UPDATE departments SET operational_zone_id = 'Z-1' WHERE id = 1;

ALTER TABLE projects ADD COLUMN current_project_stage_id INTEGER;
UPDATE projects SET current_project_stage_id = 1 WHERE id = 1;

ALTER TABLE project_tasks ADD COLUMN dependency_level_id INTEGER;
UPDATE project_tasks SET dependency_level_id = 1 WHERE id = 1;

ALTER TABLE employees ADD COLUMN internal_login_id VARCHAR(20);
UPDATE employees SET internal_login_id = 'IN-1' WHERE id = 1;

ALTER TABLE departments ADD COLUMN building_zone_code VARCHAR(10);
UPDATE departments SET building_zone_code = 'Z-A' WHERE id = 1;

ALTER TABLE projects ADD COLUMN project_code_id VARCHAR(10);
UPDATE projects SET project_code_id = 'PC-1' WHERE id = 1;

ALTER TABLE project_tasks ADD COLUMN completion_validation_date DATE;
UPDATE project_tasks SET completion_validation_date = '2024-12-31' WHERE id = 1;

ALTER TABLE employees ADD COLUMN employee_status_code VARCHAR(10);
UPDATE employees SET employee_status_code = 'ACT' WHERE id = 1;

ALTER TABLE departments ADD COLUMN business_segment_id VARCHAR(10);
UPDATE departments SET business_segment_id = 'BS-1' WHERE id = 1;

ALTER TABLE projects ADD COLUMN project_phase_id INTEGER;
UPDATE projects SET project_phase_id = 1 WHERE id = 1;

ALTER TABLE project_tasks ADD COLUMN validation_type_id INTEGER;
UPDATE project_tasks SET validation_type_id = 1 WHERE id = 1;

ALTER TABLE employees ADD COLUMN desk_assignment_date DATE;
UPDATE employees SET desk_assignment_date = '2020-01-01' WHERE id = 1;

ALTER TABLE departments ADD COLUMN office_zone_code VARCHAR(10);
UPDATE departments SET office_zone_code = 'OZ-1' WHERE id = 1;

ALTER TABLE projects ADD COLUMN project_status_id INTEGER;
UPDATE projects SET project_status_id = 1 WHERE id = 1;

ALTER TABLE project_tasks ADD COLUMN parent_task_dependency_id INTEGER;
UPDATE project_tasks SET parent_task_dependency_id = 1 WHERE id = 1;

ALTER TABLE employees ADD COLUMN preferred_language_code VARCHAR(10);
UPDATE employees SET preferred_language_code = 'EN' WHERE id = 1;

ALTER TABLE departments ADD COLUMN department_code_id VARCHAR(10);
UPDATE departments SET department_code_id = 'DE-1' WHERE id = 1;

ALTER TABLE projects ADD COLUMN project_type_id INTEGER;
UPDATE projects SET project_type_id = 1 WHERE id = 1;

ALTER TABLE project_tasks ADD COLUMN priority_status_id INTEGER;
UPDATE project_tasks SET priority_status_id = 1 WHERE id = 1;

ALTER TABLE employees ADD COLUMN work_shift_code VARCHAR(10);
UPDATE employees SET work_shift_code = 'S-1' WHERE id = 1;

ALTER TABLE departments ADD COLUMN facility_zone_id VARCHAR(10);
UPDATE departments SET facility_zone_id = 'FZ-1' WHERE id = 1;

ALTER TABLE projects ADD COLUMN launch_quarter_code VARCHAR(10);
UPDATE projects SET launch_quarter_code = 'Q1' WHERE id = 1;

ALTER TABLE project_tasks ADD COLUMN project_phase_dependency_id INTEGER;
UPDATE project_tasks SET project_phase_dependency_id = 1 WHERE id = 1;

ALTER TABLE employees ADD COLUMN office_access_level_id INTEGER;
UPDATE employees SET office_access_level_id = 1 WHERE id = 1;

ALTER TABLE departments ADD COLUMN building_floor_level_code VARCHAR(10);
UPDATE departments SET building_floor_level_code = 'FL-1' WHERE id = 1;

ALTER TABLE projects ADD COLUMN internal_project_phase_id INTEGER;
UPDATE projects SET internal_project_phase_id = 1 WHERE id = 1;

ALTER TABLE project_tasks ADD COLUMN task_category_id INTEGER;
UPDATE project_tasks SET task_category_id = 1 WHERE id = 1;

ALTER TABLE employees ADD COLUMN internal_designation_code VARCHAR(10);
UPDATE employees SET internal_designation_code = 'ID-1' WHERE id = 1;

ALTER TABLE departments ADD COLUMN operating_unit_id VARCHAR(10);
UPDATE departments SET operating_unit_id = 'OU-1' WHERE id = 1;

ALTER TABLE projects ADD COLUMN target_market_code VARCHAR(10);
UPDATE projects SET target_market_code = 'TM-1' WHERE id = 1;

ALTER TABLE project_tasks ADD COLUMN validation_result_code VARCHAR(10);
UPDATE project_tasks SET validation_result_code = 'VR-1' WHERE id = 1;

ALTER TABLE employees ADD COLUMN office_location_code VARCHAR(10);
UPDATE employees SET office_location_code = 'LOC-1' WHERE id = 1;

ALTER TABLE departments ADD COLUMN department_category_id VARCHAR(10);
UPDATE departments SET department_category_id = 'DC-1' WHERE id = 1;

ALTER TABLE projects ADD COLUMN project_visibility_code VARCHAR(10);
UPDATE projects SET project_visibility_code = 'VIS-1' WHERE id = 1;

ALTER TABLE project_tasks ADD COLUMN work_type_code VARCHAR(10);
UPDATE project_tasks SET work_type_code = 'WT-1' WHERE id = 1;

ALTER TABLE employees ADD COLUMN security_training_status_code VARCHAR(10);
UPDATE employees SET security_training_status_code = 'ST-1' WHERE id = 1;

ALTER TABLE departments ADD COLUMN facility_type_id VARCHAR(10);
UPDATE departments SET facility_type_id = 'FT-1' WHERE id = 1;

ALTER TABLE projects ADD COLUMN budget_status_code VARCHAR(10);
UPDATE projects SET budget_status_code = 'BS-1' WHERE id = 1;

ALTER TABLE project_tasks ADD COLUMN status_validation_code VARCHAR(10);
UPDATE project_tasks SET status_validation_code = 'SV-1' WHERE id = 1;

ALTER TABLE employees ADD COLUMN access_rights_code VARCHAR(10);
UPDATE employees SET access_rights_code = 'AR-1' WHERE id = 1;

ALTER TABLE departments ADD COLUMN regional_code_id VARCHAR(10);
UPDATE departments SET regional_code_id = 'RC-1' WHERE id = 1;

ALTER TABLE projects ADD COLUMN completion_status_code_id VARCHAR(10);
UPDATE projects SET completion_status_code_id = 'CSC-1' WHERE id = 1;

ALTER TABLE project_tasks ADD COLUMN assignment_status_code VARCHAR(10);
UPDATE project_tasks SET assignment_status_code = 'AS-1' WHERE id = 1;

ALTER TABLE employees ADD COLUMN department_assignment_code VARCHAR(10);
UPDATE employees SET department_assignment_code = 'DA-1' WHERE id = 1;

ALTER TABLE departments ADD COLUMN site_location_code VARCHAR(10);
UPDATE departments SET site_location_code = 'SL-1' WHERE id = 1;

ALTER TABLE projects ADD COLUMN project_risk_category_code VARCHAR(10);
UPDATE projects SET project_risk_category_code = 'PR-1' WHERE id = 1;

ALTER TABLE project_tasks ADD COLUMN priority_level_code VARCHAR(10);
UPDATE project_tasks SET priority_level_code = 'PL-1' WHERE id = 1;

ALTER TABLE employees ADD COLUMN employee_role_group_code VARCHAR(10);
UPDATE employees SET employee_role_group_code = 'RG-1' WHERE id = 1;

ALTER TABLE departments ADD COLUMN building_management_code VARCHAR(10);
UPDATE departments SET building_management_code = 'BM-1' WHERE id = 1;

ALTER TABLE projects ADD COLUMN project_status_group_code VARCHAR(10);
UPDATE projects SET project_status_group_code = 'SG-1' WHERE id = 1;

ALTER TABLE project_tasks ADD COLUMN validation_outcome_code VARCHAR(10);
UPDATE project_tasks SET validation_outcome_code = 'VO-1' WHERE id = 1;