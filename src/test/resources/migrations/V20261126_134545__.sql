DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS db_user_app;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    dept_code VARCHAR(10) UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    office_location VARCHAR(255)
);

CREATE TABLE employee_profiles (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary_grade INTEGER,
    hire_date DATE,
    performance_rating NUMERIC(3, 2),
    remote_eligible BOOLEAN DEFAULT FALSE,
    emergency_contact_name VARCHAR(100),
    emergency_contact_phone VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(20),
    priority_level INTEGER,
    manager_id INTEGER REFERENCES employee_profiles(emp_id),
    description TEXT,
    client_name VARCHAR(100),
    tags TEXT[]
);

CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(150),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_percentage NUMERIC(5, 2),
    notes TEXT
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200),
    assigned_to INTEGER REFERENCES employee_profiles(emp_id),
    estimated_hours NUMERIC(6, 2),
    actual_hours NUMERIC(6, 2),
    due_date DATE,
    severity_level VARCHAR(20)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employee_profiles(emp_id),
    role_description VARCHAR(100),
    assigned_date DATE DEFAULT CURRENT_DATE,
    is_lead BOOLEAN DEFAULT FALSE,
    utilization_rate NUMERIC(4, 2)
);

CREATE ROLE manager_role;
CREATE ROLE analyst_role;
CREATE USER db_user_app WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employee_profiles TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_milestones TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO analyst_role;
GRANT SELECT ON employee_profiles TO analyst_role;
GRANT SELECT ON projects TO analyst_role;
GRANT SELECT ON project_milestones TO analyst_role;
GRANT SELECT ON project_tasks TO analyst_role;

GRANT manager_role TO db_user_app;

ALTER TABLE departments ADD COLUMN internal_notes TEXT;
ALTER TABLE departments ADD COLUMN head_of_department_id INTEGER;
ALTER TABLE employee_profiles ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE employee_profiles ADD COLUMN office_building_code CHAR(5);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN verification_code UUID;
ALTER TABLE project_tasks ADD COLUMN dependencies_list TEXT[];
ALTER TABLE project_assignments ADD COLUMN exit_date DATE;
ALTER TABLE project_assignments ADD COLUMN performance_review_text TEXT;

INSERT INTO departments (dept_id, dept_name, dept_code) VALUES (1, 'Engineering', 'ENG');
INSERT INTO departments (dept_id, dept_name, dept_code) VALUES (2, 'Sales', 'SAL');
INSERT INTO departments (dept_id, dept_name, dept_code) VALUES (3, 'HR', 'HRM');
INSERT INTO departments (dept_id, dept_name, dept_code) VALUES (4, 'Marketing', 'MKT');
INSERT INTO departments (dept_id, dept_name, dept_code) VALUES (5, 'Legal', 'LEG');

INSERT INTO employee_profiles (emp_id, first_name, last_name, email, dept_id) VALUES (101, 'John', 'Doe', 'jdoe@corp.com', 1);
INSERT INTO employee_profiles (emp_id, first_name, last_name, email, dept_id) VALUES (102, 'Jane', 'Smith', 'jsmith@corp.com', 1);
INSERT INTO employee_profiles (emp_id, first_name, last_name, email, dept_id) VALUES (103, 'Bob', 'Johnson', 'bjohnson@corp.com', 2);
INSERT INTO employee_profiles (emp_id, first_name, last_name, email, dept_id) VALUES (104, 'Alice', 'Williams', 'awilliams@corp.com', 4);
INSERT INTO employee_profiles (emp_id, first_name, last_name, email, dept_id) VALUES (105, 'Charlie', 'Brown', 'cbrown@corp.com', 3);

INSERT INTO projects (project_id, project_name, status, manager_id) VALUES (5001, 'Cloud Migration', 'IN_PROGRESS', 101);
INSERT INTO projects (project_id, project_name, status, manager_id) VALUES (5002, 'Sales CRM Refactor', 'PLANNING', 103);
INSERT INTO projects (project_id, project_name, status, manager_id) VALUES (5003, 'Policy Update', 'COMPLETED', 105);

INSERT INTO project_milestones (milestone_id, project_id, title, is_completed) VALUES (9001, 5001, 'Phase 1 Core', TRUE);
INSERT INTO project_milestones (milestone_id, project_id, title, is_completed) VALUES (9002, 5001, 'Phase 2 Cloud', FALSE);
INSERT INTO project_milestones (milestone_id, project_id, title, is_completed) VALUES (9003, 5002, 'Discovery', TRUE);

INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to) VALUES (7001, 5001, 'Load Balancer Setup', 101);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to) VALUES (7002, 5001, 'DB Sync', 102);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to) VALUES (7003, 5002, 'Lead Interview', 103);

INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description) VALUES (1, 5001, 101, 'Technical Lead');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description) VALUES (2, 5001, 102, 'DevOps Engineer');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description) VALUES (3, 5002, 103, 'Sales Manager');

UPDATE employee_profiles SET salary_grade = 5 WHERE emp_id = 101;
UPDATE employee_profiles SET salary_grade = 4 WHERE emp_id = 102;
UPDATE employee_profiles SET salary_grade = 3 WHERE emp_id = 103;
UPDATE employee_profiles SET salary_grade = 4 WHERE emp_id = 104;
UPDATE employee_profiles SET salary_grade = 2 WHERE emp_id = 105;

UPDATE projects SET priority_level = 1 WHERE project_id = 5001;
UPDATE projects SET priority_level = 2 WHERE project_id = 5002;
UPDATE projects SET priority_level = 3 WHERE project_id = 5003;

UPDATE project_milestones SET completion_percentage = 100.00 WHERE milestone_id = 9001;
UPDATE project_milestones SET completion_percentage = 25.50 WHERE milestone_id = 9002;
UPDATE project_milestones SET completion_percentage = 100.00 WHERE milestone_id = 9003;

UPDATE project_tasks SET estimated_hours = 40.00, actual_hours = 38.50 WHERE task_id = 7001;
UPDATE project_tasks SET estimated_hours = 80.00, actual_hours = 80.00 WHERE task_id = 7002;
UPDATE project_tasks SET estimated_hours = 12.00, actual_hours = 10.00 WHERE task_id = 7003;

UPDATE project_assignments SET utilization_rate = 0.85 WHERE assignment_id = 1;
UPDATE project_assignments SET utilization_rate = 0.95 WHERE assignment_id = 2;
UPDATE project_assignments SET utilization_rate = 0.50 WHERE assignment_id = 3;

DELETE FROM project_tasks WHERE task_id = 7003 AND project_id = 5002;
DELETE FROM project_assignments WHERE assignment_id = 3 AND emp_id = 103;

UPDATE departments SET office_location = 'Building A' WHERE dept_id = 1;
UPDATE departments SET office_location = 'Building B' WHERE dept_id = 2;
UPDATE departments SET office_location = 'Building C' WHERE dept_id = 3;
UPDATE departments SET office_location = 'Building D' WHERE dept_id = 4;
UPDATE departments SET office_location = 'Building E' WHERE dept_id = 5;