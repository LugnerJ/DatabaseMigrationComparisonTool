DROP TABLE IF EXISTS employee_performance_metrics;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS department_projects;
DROP TABLE IF EXISTS staff_directory;
DROP TABLE IF EXISTS department_list;
DROP USER IF EXISTS reporting_service;
DROP USER IF EXISTS data_analyst_user;
CREATE USER reporting_service WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE department_list (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    budget_allocation NUMERIC(15, 2),
    location_code CHAR(5)
);
CREATE TABLE staff_directory (
    staff_id INTEGER PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    department_ref INTEGER REFERENCES department_list(department_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    email_address VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE department_projects (
    project_id INTEGER PRIMARY KEY,
    project_title VARCHAR(200),
    department_ref INTEGER REFERENCES department_list(department_id),
    start_date DATE,
    estimated_end_date DATE,
    priority_level INTEGER
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    staff_ref INTEGER REFERENCES staff_directory(staff_id),
    project_ref INTEGER REFERENCES department_projects(project_id),
    role_description TEXT,
    allocated_hours INTEGER
);
CREATE TABLE employee_performance_metrics (
    metric_id SERIAL PRIMARY KEY,
    staff_ref INTEGER REFERENCES staff_directory(staff_id),
    review_date DATE,
    efficiency_score INTEGER,
    feedback_notes TEXT,
    reviewer_name VARCHAR(255)
);
GRANT SELECT ON department_list TO reporting_service;
GRANT SELECT ON staff_directory TO reporting_service;
GRANT SELECT ON department_projects TO reporting_service;
GRANT SELECT ON project_assignments TO reporting_service;
GRANT SELECT ON employee_performance_metrics TO reporting_service;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO data_analyst_user;
GRANT SELECT, INSERT, UPDATE ON employee_performance_metrics TO data_analyst_user;
INSERT INTO department_list (department_id, department_name, budget_allocation, location_code) VALUES (1, 'Engineering', 500000.00, 'NYC01');
INSERT INTO department_list (department_id, department_name, budget_allocation, location_code) VALUES (2, 'Marketing', 250000.00, 'LON02');
INSERT INTO department_list (department_id, department_name, budget_allocation, location_code) VALUES (3, 'Human Resources', 150000.00, 'BER03');
INSERT INTO staff_directory (staff_id, full_name, department_ref, hire_date, email_address, is_active) VALUES (101, 'Alice Smith', 1, '2020-01-15', 'alice@company.com', TRUE);
INSERT INTO staff_directory (staff_id, full_name, department_ref, hire_date, email_address, is_active) VALUES (102, 'Bob Jones', 1, '2021-03-22', 'bob@company.com', TRUE);
INSERT INTO staff_directory (staff_id, full_name, department_ref, hire_date, email_address, is_active) VALUES (103, 'Charlie Brown', 2, '2019-11-05', 'charlie@company.com', TRUE);
INSERT INTO department_projects (project_id, project_title, department_ref, start_date, estimated_end_date, priority_level) VALUES (501, 'Cloud Migration', 1, '2023-06-01', '2024-06-01', 1);
INSERT INTO department_projects (project_id, project_title, department_ref, start_date, estimated_end_date, priority_level) VALUES (502, 'Brand Overhaul', 2, '2023-08-15', '2024-02-15', 2);
INSERT INTO project_assignments (staff_ref, project_ref, role_description, allocated_hours) VALUES (101, 501, 'Lead Architect', 40);
INSERT INTO project_assignments (staff_ref, project_ref, role_description, allocated_hours) VALUES (102, 501, 'Cloud Engineer', 35);
INSERT INTO project_assignments (staff_ref, project_ref, role_description, allocated_hours) VALUES (103, 502, 'Marketing Lead', 20);
INSERT INTO employee_performance_metrics (staff_ref, review_date, efficiency_score, feedback_notes, reviewer_name) VALUES (101, '2023-12-01', 9, 'Excellent performance on cloud migration', 'Manager X');
INSERT INTO employee_performance_metrics (staff_ref, review_date, efficiency_score, feedback_notes, reviewer_name) VALUES (102, '2023-12-01', 8, 'Steady progress noted', 'Manager X');
INSERT INTO employee_performance_metrics (staff_ref, review_date, efficiency_score, feedback_notes, reviewer_name) VALUES (103, '2023-11-15', 7, 'Good branding ideas', 'Manager Y');
ALTER TABLE staff_directory ADD COLUMN last_login_timestamp TIMESTAMP;
ALTER TABLE department_projects ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_performance_metrics ADD COLUMN review_cycle VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN is_remote BOOLEAN DEFAULT TRUE;
ALTER TABLE department_list ADD COLUMN contact_email VARCHAR(255);
INSERT INTO department_list (department_id, department_name, budget_allocation, location_code, contact_email) VALUES (4, 'Sales', 300000.00, 'PAR04', 'sales@company.com');
INSERT INTO staff_directory (staff_id, full_name, department_ref, hire_date, email_address, is_active, last_login_timestamp) VALUES (104, 'Diana Prince', 4, '2022-07-01', 'diana@company.com', TRUE, CURRENT_TIMESTAMP);
INSERT INTO department_projects (project_id, project_title, department_ref, start_date, estimated_end_date, priority_level, is_completed) VALUES (503, 'Global Sales Expansion', 4, '2024-01-01', '2024-12-31', 1, FALSE);
UPDATE department_projects SET is_completed = TRUE WHERE project_id = 502;
UPDATE staff_directory SET last_login_timestamp = CURRENT_TIMESTAMP WHERE staff_id = 101;
UPDATE employee_performance_metrics SET review_cycle = 'Annual 2023' WHERE efficiency_score >= 8;
UPDATE employee_performance_metrics SET review_cycle = 'Quarterly Q4' WHERE efficiency_score < 8;
ALTER TABLE staff_directory ADD COLUMN internal_rank INTEGER;
ALTER TABLE department_projects ADD COLUMN project_manager VARCHAR(255);
UPDATE staff_directory SET internal_rank = 1 WHERE staff_id = 101;
UPDATE staff_directory SET internal_rank = 2 WHERE staff_id = 102;
UPDATE staff_directory SET internal_rank = 3 WHERE staff_id = 103;
UPDATE staff_directory SET internal_rank = 4 WHERE staff_id = 104;
UPDATE department_projects SET project_manager = 'Manager X' WHERE project_id = 501;
UPDATE department_projects SET project_manager = 'Manager Y' WHERE project_id = 502;
UPDATE department_projects SET project_manager = 'Manager Z' WHERE project_id = 503;
ALTER TABLE department_list ADD COLUMN head_of_department VARCHAR(255);
UPDATE department_list SET head_of_department = 'John Executive' WHERE department_id = 1;
UPDATE department_list SET head_of_department = 'Jane Executive' WHERE department_id = 2;
UPDATE department_list SET head_of_department = 'Mike Executive' WHERE department_id = 3;
UPDATE department_list SET head_of_department = 'Sarah Executive' WHERE department_id = 4;
ALTER TABLE project_assignments ADD COLUMN start_date_on_task DATE DEFAULT CURRENT_DATE;
ALTER TABLE employee_performance_metrics ADD COLUMN target_bonus_amount NUMERIC(12, 2);
UPDATE employee_performance_metrics SET target_bonus_amount = 5000.00 WHERE efficiency_score >= 9;
UPDATE employee_performance_metrics SET target_bonus_amount = 2500.00 WHERE efficiency_score < 9;
ALTER TABLE staff_directory ADD COLUMN home_office_city VARCHAR(100);
UPDATE staff_directory SET home_office_city = 'New York' WHERE department_ref = 1;
UPDATE staff_directory SET home_office_city = 'London' WHERE department_ref = 2;
UPDATE staff_directory SET home_office_city = 'Berlin' WHERE department_ref = 3;
UPDATE staff_directory SET home_office_city = 'Paris' WHERE department_ref = 4;
ALTER TABLE department_projects ADD COLUMN project_tags TEXT;
UPDATE department_projects SET project_tags = 'Infrastructure,Cloud' WHERE project_id = 501;
UPDATE department_projects SET project_tags = 'Branding,Design' WHERE project_id = 502;
UPDATE department_projects SET project_tags = 'Sales,Growth' WHERE project_id = 503;
ALTER TABLE employee_performance_metrics ADD COLUMN next_review_date DATE;
UPDATE employee_performance_metrics SET next_review_date = review_date + INTERVAL '1 year';
ALTER TABLE department_list ADD COLUMN is_virtual BOOLEAN DEFAULT FALSE;
UPDATE department_list SET is_virtual = FALSE WHERE department_id < 4;
UPDATE department_list SET is_virtual = TRUE WHERE department_id = 4;
ALTER TABLE staff_directory ADD COLUMN salary_level INTEGER;
UPDATE staff_directory SET salary_level = 5 WHERE staff_id = 101;
UPDATE staff_directory SET salary_level = 4 WHERE staff_id = 102;
UPDATE staff_directory SET salary_level = 3 WHERE staff_id = 103;
UPDATE staff_directory SET salary_level = 2 WHERE staff_id = 104;
ALTER TABLE project_assignments ADD COLUMN milestone_count INTEGER DEFAULT 0;
UPDATE project_assignments SET milestone_count = 5 WHERE project_ref = 501;
UPDATE project_assignments SET milestone_count = 3 WHERE project_ref = 502;
UPDATE project_assignments SET milestone_count = 10 WHERE project_ref = 503;
ALTER TABLE department_projects ADD COLUMN cost_center_id VARCHAR(50);
UPDATE department_projects SET cost_center_id = 'CC-100' WHERE project_id = 501;
UPDATE department_projects SET cost_center_id = 'CC-200' WHERE project_id = 502;
UPDATE department_projects SET cost_center_id = 'CC-300' WHERE project_id = 503;
ALTER TABLE staff_directory ADD COLUMN training_hours_completed INTEGER DEFAULT 0;
UPDATE staff_directory SET training_hours_completed = 20 WHERE staff_id = 101;
UPDATE staff_directory SET training_hours_completed = 15 WHERE staff_id = 102;
UPDATE staff_directory SET training_hours_completed = 10 WHERE staff_id = 103;
UPDATE staff_directory SET training_hours_completed = 5 WHERE staff_id = 104;
ALTER TABLE department_list ADD COLUMN division_name VARCHAR(100);
UPDATE department_list SET division_name = 'Technology' WHERE department_id = 1;
UPDATE department_list SET division_name = 'Marketing' WHERE department_id = 2;
UPDATE department_list SET division_name = 'Operations' WHERE department_id = 3;
UPDATE department_list SET division_name = 'Sales' WHERE department_id = 4;
ALTER TABLE employee_performance_metrics ADD COLUMN rating_category VARCHAR(50);
UPDATE employee_performance_metrics SET rating_category = 'Exceeds' WHERE efficiency_score >= 9;
UPDATE employee_performance_metrics SET rating_category = 'Meets' WHERE efficiency_score >= 7 AND efficiency_score < 9;
UPDATE employee_performance_metrics SET rating_category = 'Needs Improvement' WHERE efficiency_score < 7;
ALTER TABLE project_assignments ADD COLUMN completion_status VARCHAR(50) DEFAULT 'In Progress';
UPDATE project_assignments SET completion_status = 'Completed' WHERE project_ref = 502;
UPDATE project_assignments SET completion_status = 'In Progress' WHERE project_ref IN (501, 503);
ALTER TABLE staff_directory ADD COLUMN emergency_contact_name VARCHAR(255);
UPDATE staff_directory SET emergency_contact_name = 'Jane Doe' WHERE staff_id = 101;
UPDATE staff_directory SET emergency_contact_name = 'John Doe' WHERE staff_id = 102;
UPDATE staff_directory SET emergency_contact_name = 'Alice Doe' WHERE staff_id = 103;
UPDATE staff_directory SET emergency_contact_name = 'Bob Doe' WHERE staff_id = 104;
ALTER TABLE department_projects ADD COLUMN internal_visibility BOOLEAN DEFAULT TRUE;
UPDATE department_projects SET internal_visibility = TRUE WHERE project_id IN (501, 503);
UPDATE department_projects SET internal_visibility = FALSE WHERE project_id = 502;
ALTER TABLE department_list ADD COLUMN region_code VARCHAR(10);
UPDATE department_list SET region_code = 'NA' WHERE location_code = 'NYC01';
UPDATE department_list SET region_code = 'EMEA' WHERE location_code IN ('LON02', 'BER03', 'PAR04');
ALTER TABLE employee_performance_metrics ADD COLUMN project_context VARCHAR(255);
UPDATE employee_performance_metrics SET project_context = 'Cloud migration team' WHERE staff_ref IN (101, 102);
UPDATE employee_performance_metrics SET project_context = 'Marketing branding group' WHERE staff_ref = 103;