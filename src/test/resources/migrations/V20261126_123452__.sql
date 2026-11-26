DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS company_projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS staff_members;
DROP USER IF EXISTS hr_admin;
DROP USER IF EXISTS project_manager;

CREATE USER hr_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE staff_members (
    staff_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100),
    dept_location VARCHAR(100),
    budget_allocation NUMERIC(15, 2)
);

CREATE TABLE company_projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);

CREATE TABLE employee_details (
    detail_id INTEGER PRIMARY KEY,
    staff_id INTEGER REFERENCES staff_members(staff_id),
    dept_id INTEGER REFERENCES departments(dept_id),
    office_room_number VARCHAR(20),
    emergency_contact_name VARCHAR(100),
    emergency_contact_phone VARCHAR(20)
);

CREATE TABLE employee_performance (
    perf_id INTEGER PRIMARY KEY,
    staff_id INTEGER REFERENCES staff_members(staff_id),
    review_date DATE,
    rating INTEGER,
    comments TEXT
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    staff_id INTEGER REFERENCES staff_members(staff_id),
    project_id INTEGER REFERENCES company_projects(project_id),
    role_description TEXT,
    hours_allocated INTEGER
);

GRANT SELECT, INSERT, UPDATE ON staff_members TO hr_admin;
GRANT SELECT, INSERT, UPDATE ON departments TO hr_admin;
GRANT SELECT, INSERT, UPDATE ON employee_details TO hr_admin;
GRANT SELECT, INSERT, UPDATE ON employee_performance TO hr_admin;

GRANT SELECT ON staff_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON company_projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

INSERT INTO departments (dept_id, dept_name, dept_location, budget_allocation) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, dept_location, budget_allocation) VALUES (2, 'Human Resources', 'Building B', 150000.00);
INSERT INTO departments (dept_id, dept_name, dept_location, budget_allocation) VALUES (3, 'Marketing', 'Building C', 250000.00);
INSERT INTO departments (dept_id, dept_name, dept_location, budget_allocation) VALUES (4, 'Sales', 'Building D', 300000.00);
INSERT INTO departments (dept_id, dept_name, dept_location, budget_allocation) VALUES (5, 'Support', 'Building A', 200000.00);

INSERT INTO staff_members (staff_id, first_name, last_name, email, hire_date) VALUES (101, 'Alice', 'Smith', 'alice.smith@corp.com', '2020-01-15');
INSERT INTO staff_members (staff_id, first_name, last_name, email, hire_date) VALUES (102, 'Bob', 'Jones', 'bob.jones@corp.com', '2020-02-20');
INSERT INTO staff_members (staff_id, first_name, last_name, email, hire_date) VALUES (103, 'Charlie', 'Brown', 'charlie.brown@corp.com', '2021-03-10');
INSERT INTO staff_members (staff_id, first_name, last_name, email, hire_date) VALUES (104, 'Diana', 'Prince', 'diana.prince@corp.com', '2021-05-12');
INSERT INTO staff_members (staff_id, first_name, last_name, email, hire_date) VALUES (105, 'Edward', 'Norton', 'edward.norton@corp.com', '2022-07-22');

INSERT INTO company_projects (project_id, project_name, start_date, end_date, priority_level) VALUES (1, 'Database Migration', '2023-01-01', '2023-12-31', 1);
INSERT INTO company_projects (project_id, project_name, start_date, end_date, priority_level) VALUES (2, 'Frontend Refresh', '2023-02-01', '2023-06-30', 2);
INSERT INTO company_projects (project_id, project_name, start_date, end_date, priority_level) VALUES (3, 'API Overhaul', '2023-03-01', '2023-09-30', 1);
INSERT INTO company_projects (project_id, project_name, start_date, end_date, priority_level) VALUES (4, 'Security Audit', '2023-04-01', '2023-05-30', 3);
INSERT INTO company_projects (project_id, project_name, start_date, end_date, priority_level) VALUES (5, 'Cloud Migration', '2023-06-01', '2024-06-01', 1);

INSERT INTO employee_details (detail_id, staff_id, dept_id, office_room_number, emergency_contact_name, emergency_contact_phone) VALUES (1, 101, 1, '101A', 'John Smith', '555-0101');
INSERT INTO employee_details (detail_id, staff_id, dept_id, office_room_number, emergency_contact_name, emergency_contact_phone) VALUES (2, 102, 1, '102A', 'Mary Jones', '555-0102');
INSERT INTO employee_details (detail_id, staff_id, dept_id, office_room_number, emergency_contact_name, emergency_contact_phone) VALUES (3, 103, 2, '201B', 'Lucy Brown', '555-0103');
INSERT INTO employee_details (detail_id, staff_id, dept_id, office_room_number, emergency_contact_name, emergency_contact_phone) VALUES (4, 104, 3, '301C', 'Steve Prince', '555-0104');
INSERT INTO employee_details (detail_id, staff_id, dept_id, office_room_number, emergency_contact_name, emergency_contact_phone) VALUES (5, 105, 4, '401D', 'Sarah Norton', '555-0105');

INSERT INTO employee_performance (perf_id, staff_id, review_date, rating, comments) VALUES (1, 101, '2023-01-01', 5, 'Excellent');
INSERT INTO employee_performance (perf_id, staff_id, review_date, rating, comments) VALUES (2, 102, '2023-01-01', 4, 'Very Good');
INSERT INTO employee_performance (perf_id, staff_id, review_date, rating, comments) VALUES (3, 103, '2023-01-01', 3, 'Satisfactory');
INSERT INTO employee_performance (perf_id, staff_id, review_date, rating, comments) VALUES (4, 104, '2023-01-01', 5, 'Exceptional');
INSERT INTO employee_performance (perf_id, staff_id, review_date, rating, comments) VALUES (5, 105, '2023-01-01', 4, 'Good');

INSERT INTO project_assignments (assignment_id, staff_id, project_id, role_description, hours_allocated) VALUES (1, 101, 1, 'Lead Developer', 160);
INSERT INTO project_assignments (assignment_id, staff_id, project_id, role_description, hours_allocated) VALUES (2, 102, 1, 'Database Architect', 120);
INSERT INTO project_assignments (assignment_id, staff_id, project_id, role_description, hours_allocated) VALUES (3, 103, 2, 'UI Designer', 80);
INSERT INTO project_assignments (assignment_id, staff_id, project_id, role_description, hours_allocated) VALUES (4, 104, 3, 'Backend Engineer', 140);
INSERT INTO project_assignments (assignment_id, staff_id, project_id, role_description, hours_allocated) VALUES (5, 105, 5, 'Cloud Specialist', 200);

ALTER TABLE staff_members ADD COLUMN last_login TIMESTAMP;
ALTER TABLE staff_members ADD COLUMN internal_rank INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE company_projects ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employee_details ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE employee_performance ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN phase_id INTEGER;

UPDATE staff_members SET internal_rank = 1 WHERE staff_id = 101;
UPDATE staff_members SET internal_rank = 2 WHERE staff_id = 102;
UPDATE staff_members SET internal_rank = 3 WHERE staff_id = 103;
UPDATE staff_members SET internal_rank = 4 WHERE staff_id = 104;
UPDATE staff_members SET internal_rank = 5 WHERE staff_id = 105;

UPDATE departments SET manager_id = 101 WHERE dept_id = 1;
UPDATE departments SET manager_id = 103 WHERE dept_id = 2;
UPDATE departments SET manager_id = 104 WHERE dept_id = 3;
UPDATE departments SET manager_id = 105 WHERE dept_id = 4;
UPDATE departments SET manager_id = 102 WHERE dept_id = 5;

UPDATE employee_details SET preferred_language = 'English';
UPDATE employee_performance SET reviewer_id = 101;
UPDATE project_assignments SET phase_id = 1;