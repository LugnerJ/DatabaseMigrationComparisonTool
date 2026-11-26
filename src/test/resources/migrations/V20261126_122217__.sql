DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS department_staff;
DROP TABLE IF EXISTS company_departments;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS reporting_analyst;

CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE company_departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    floor_number INTEGER,
    office_code VARCHAR(20)
);

CREATE TABLE department_staff (
    staff_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    dept_id INTEGER REFERENCES company_departments(dept_id),
    email VARCHAR(100) UNIQUE,
    hire_date DATE
);

CREATE TABLE user_profiles (
    profile_id INTEGER PRIMARY KEY,
    staff_id INTEGER UNIQUE REFERENCES department_staff(staff_id),
    bio TEXT,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_title VARCHAR(200),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority_level INTEGER,
    assigned_staff_id INTEGER REFERENCES department_staff(staff_id)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    staff_id INTEGER REFERENCES department_staff(staff_id),
    hours_allocated INTEGER,
    role_name VARCHAR(50)
);

GRANT SELECT, INSERT, UPDATE ON company_departments TO application_manager;
GRANT SELECT, INSERT, UPDATE ON department_staff TO application_manager;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO application_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO application_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO application_manager;

GRANT SELECT ON company_departments TO reporting_analyst;
GRANT SELECT ON department_staff TO reporting_analyst;
GRANT SELECT ON user_profiles TO reporting_analyst;
GRANT SELECT ON projects TO reporting_analyst;
GRANT SELECT ON project_tasks TO reporting_analyst;
GRANT SELECT ON project_assignments TO reporting_analyst;

INSERT INTO company_departments VALUES (1, 'Engineering', 2, 'ENG-A1');
INSERT INTO company_departments VALUES (2, 'Marketing', 1, 'MKT-B2');
INSERT INTO company_departments VALUES (3, 'HR', 1, 'HR-C3');
INSERT INTO company_departments VALUES (4, 'Sales', 3, 'SAL-D4');
INSERT INTO company_departments VALUES (5, 'Operations', 2, 'OPS-E5');

INSERT INTO department_staff VALUES (101, 'Alice', 'Smith', 1, 'asmith@corp.com', '2020-01-10');
INSERT INTO department_staff VALUES (102, 'Bob', 'Jones', 1, 'bjones@corp.com', '2021-02-15');
INSERT INTO department_staff VALUES (103, 'Charlie', 'Brown', 2, 'cbrown@corp.com', '2019-05-20');
INSERT INTO department_staff VALUES (104, 'Diana', 'Prince', 3, 'dprince@corp.com', '2022-03-01');
INSERT INTO department_staff VALUES (105, 'Edward', 'Norton', 4, 'enorton@corp.com', '2023-01-10');

INSERT INTO user_profiles (profile_id, staff_id, bio, last_login) VALUES (1, 101, 'Senior Engineer', '2023-10-01 10:00:00');
INSERT INTO user_profiles (profile_id, staff_id, bio, last_login) VALUES (2, 102, 'Junior Engineer', '2023-10-02 09:30:00');
INSERT INTO user_profiles (profile_id, staff_id, bio, last_login) VALUES (3, 103, 'Marketing Lead', '2023-10-03 11:00:00');
INSERT INTO user_profiles (profile_id, staff_id, bio, last_login) VALUES (4, 104, 'HR Specialist', '2023-10-04 08:45:00');
INSERT INTO user_profiles (profile_id, staff_id, bio, last_login) VALUES (5, 105, 'Sales Manager', '2023-10-05 14:20:00');

INSERT INTO projects VALUES (501, 'Cloud Migration', 50000.00, '2023-01-01', '2024-01-01');
INSERT INTO projects VALUES (502, 'Brand Overhaul', 25000.00, '2023-06-01', '2023-12-31');
INSERT INTO projects VALUES (503, 'Q4 Training', 5000.00, '2023-10-01', '2023-11-01');

INSERT INTO project_tasks VALUES (1001, 501, 'Refactor Database Schema', 1, 101);
INSERT INTO project_tasks VALUES (1002, 501, 'Update API Endpoints', 2, 102);
INSERT INTO project_tasks VALUES (1003, 502, 'Redesign Logo', 1, 103);
INSERT INTO project_tasks VALUES (1004, 503, 'Conduct Performance Review', 3, 104);
INSERT INTO project_tasks VALUES (1005, 503, 'Draft Sales Targets', 2, 105);

INSERT INTO project_assignments VALUES (9001, 501, 101, 40, 'Lead');
INSERT INTO project_assignments VALUES (9002, 501, 102, 30, 'Support');
INSERT INTO project_assignments VALUES (9003, 502, 103, 50, 'Manager');
INSERT INTO project_assignments VALUES (9004, 503, 104, 10, 'Coordinator');
INSERT INTO project_assignments VALUES (9005, 503, 105, 15, 'Executive');

ALTER TABLE department_staff ADD COLUMN phone_number VARCHAR(15);
ALTER TABLE projects ADD COLUMN status VARCHAR(20) DEFAULT 'planned';
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE user_profiles ADD COLUMN internal_rank INTEGER;
ALTER TABLE company_departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE department_staff ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE department_staff ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_title SET NOT NULL;
ALTER TABLE projects ALTER COLUMN budget SET DEFAULT 0.00;
ALTER TABLE project_tasks ALTER COLUMN task_description SET NOT NULL;
ALTER TABLE user_profiles ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE company_departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN role_name SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN hours_allocated SET DEFAULT 0;
ALTER TABLE department_staff ALTER COLUMN phone_number SET DEFAULT '000-000-0000';
ALTER TABLE projects ALTER COLUMN status SET NOT NULL;
ALTER TABLE user_profiles ALTER COLUMN internal_rank SET DEFAULT 1;
ALTER TABLE company_departments ALTER COLUMN region_code SET DEFAULT 'NA';
ALTER TABLE department_staff ADD COLUMN middle_initial CHAR(1);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE user_profiles ADD COLUMN access_level INTEGER;
ALTER TABLE company_departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE department_staff ALTER COLUMN middle_initial SET DEFAULT '';
ALTER TABLE projects ALTER COLUMN project_manager_id SET DEFAULT 0;
ALTER TABLE project_tasks ALTER COLUMN estimated_hours SET DEFAULT 0;
ALTER TABLE user_profiles ALTER COLUMN access_level SET DEFAULT 1;
ALTER TABLE company_departments ALTER COLUMN cost_center_id SET DEFAULT 0;
ALTER TABLE department_staff ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN priority_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE company_departments ADD COLUMN is_active BOOLEAN;
ALTER TABLE department_staff ALTER COLUMN home_address SET DEFAULT '';
ALTER TABLE projects ALTER COLUMN priority_score SET DEFAULT 5;
ALTER TABLE project_tasks ALTER COLUMN dependency_id SET DEFAULT 0;
ALTER TABLE user_profiles ALTER COLUMN emergency_contact SET DEFAULT '';
ALTER TABLE company_departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE department_staff ADD COLUMN preferred_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE user_profiles ADD COLUMN department_access_list TEXT;
ALTER TABLE company_departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE department_staff ALTER COLUMN preferred_name SET DEFAULT '';
ALTER TABLE projects ALTER COLUMN objective SET DEFAULT '';
ALTER TABLE project_tasks ALTER COLUMN completion_percentage SET DEFAULT 0;
ALTER TABLE user_profiles ALTER COLUMN department_access_list SET DEFAULT '';
ALTER TABLE company_departments ALTER COLUMN parent_dept_id SET DEFAULT 0;
ALTER TABLE department_staff ADD COLUMN nationality VARCHAR(50);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN archived BOOLEAN;
ALTER TABLE user_profiles ADD COLUMN authentication_type VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN building_name VARCHAR(50);
ALTER TABLE department_staff ALTER COLUMN nationality SET DEFAULT 'Unknown';
ALTER TABLE projects ALTER COLUMN funding_source SET DEFAULT 'Internal';
ALTER TABLE project_tasks ALTER COLUMN archived SET DEFAULT FALSE;
ALTER TABLE user_profiles ALTER COLUMN authentication_type SET DEFAULT 'Standard';
ALTER TABLE company_departments ALTER COLUMN building_name SET DEFAULT 'Main Campus';
ALTER TABLE department_staff ADD COLUMN social_security_hash TEXT;
ALTER TABLE projects ADD COLUMN stakeholder_contact VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE user_profiles ADD COLUMN system_role_tags TEXT;
ALTER TABLE company_departments ADD COLUMN supervisor_id INTEGER;
ALTER TABLE department_staff ALTER COLUMN social_security_hash SET DEFAULT 'N/A';
ALTER TABLE projects ALTER COLUMN stakeholder_contact SET DEFAULT 'N/A';
ALTER TABLE project_tasks ALTER COLUMN resolution_notes SET DEFAULT 'N/A';
ALTER TABLE user_profiles ALTER COLUMN system_role_tags SET DEFAULT 'N/A';
ALTER TABLE company_departments ALTER COLUMN supervisor_id SET DEFAULT 0;