DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    location_code VARCHAR(50),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE users (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    account_status VARCHAR(50) DEFAULT 'pending',
    last_login TIMESTAMP,
    registration_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE employee_details (
    employee_id INTEGER PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    hire_date DATE,
    salary_grade INTEGER,
    emergency_contact_phone VARCHAR(20),
    office_cubicle_id VARCHAR(10)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    start_date DATE,
    estimated_end_date DATE,
    priority_level INTEGER,
    project_lead_id INTEGER REFERENCES employee_details(employee_id)
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employee_details(employee_id),
    task_description TEXT,
    status VARCHAR(50),
    due_date TIMESTAMP,
    estimated_hours DECIMAL(10, 2),
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employee_details(employee_id),
    assignment_role VARCHAR(100),
    allocation_percentage INTEGER,
    start_date DATE,
    end_date DATE,
    comments TEXT
);
INSERT INTO departments (department_id, department_name, location_code, budget_allocation) VALUES (1, 'Engineering', 'NYC-01', 500000.00);
INSERT INTO departments (department_id, department_name, location_code, budget_allocation) VALUES (2, 'Human Resources', 'SFO-02', 150000.00);
INSERT INTO users (user_id, username, email, account_status) VALUES (101, 'jsmith', 'jsmith@company.com', 'active');
INSERT INTO users (user_id, username, email, account_status) VALUES (102, 'jdoh', 'jdoh@company.com', 'active');
INSERT INTO employee_details (employee_id, user_id, department_id, first_name, last_name, hire_date) VALUES (501, 101, 1, 'John', 'Smith', '2022-01-15');
INSERT INTO employee_details (employee_id, user_id, department_id, first_name, last_name, hire_date) VALUES (502, 102, 2, 'Jane', 'Doh', '2023-03-01');
INSERT INTO projects (project_id, project_name, department_id, start_date, priority_level) VALUES (1001, 'Data Migration', 1, '2024-01-01', 1);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, status, due_date) VALUES (9001, 1001, 501, 'Initial Schema Setup', 'in-progress', '2024-02-01');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, assignment_role, allocation_percentage) VALUES (8001, 1001, 501, 'Lead Developer', 100);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_notes TEXT;
ALTER TABLE employee_details ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE departments ADD COLUMN regional_manager_id INTEGER;
GRANT SELECT, INSERT, UPDATE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE ON users TO application_user;
GRANT SELECT, INSERT, UPDATE ON employee_details TO application_user;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO application_user;
INSERT INTO users (user_id, username, email) VALUES (103, 'mroot', 'root@internal.com');
INSERT INTO departments (department_id, department_name) VALUES (3, 'Infrastructure');
INSERT INTO projects (project_id, project_name, department_id) VALUES (1002, 'Security Audit', 3);
INSERT INTO employee_details (employee_id, user_id, department_id, first_name) VALUES (503, 103, 3, 'Mike');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description) VALUES (9002, 1002, 503, 'Vulnerability Scanning');
UPDATE projects SET priority_level = 2 WHERE project_id = 1001;
UPDATE users SET is_active = FALSE WHERE username = 'mroot';
UPDATE employee_details SET salary_grade = 5 WHERE employee_id = 501;
UPDATE departments SET budget_allocation = budget_allocation + 10000 WHERE department_id = 1;
UPDATE project_tasks SET is_completed = TRUE WHERE task_id = 9001;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN birth_date DATE;
ALTER TABLE users ADD COLUMN last_updated TIMESTAMP;
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description) VALUES (9003, 1002, 503, 'Documentation');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description) VALUES (9004, 1001, 501, 'Testing Phase');
INSERT INTO project_assignments (assignment_id, project_id, employee_id) VALUES (8002, 1002, 503);
UPDATE employee_details SET certification_level = 'Senior' WHERE employee_id = 501;
UPDATE projects SET project_notes = 'High priority task' WHERE project_id = 1001;
UPDATE departments SET location_code = 'NYC-02' WHERE department_id = 1;
UPDATE users SET account_status = 'verified' WHERE user_id = 101;
UPDATE users SET account_status = 'verified' WHERE user_id = 102;
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE user_id = 101;
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description) VALUES (9005, 1001, 501, 'Optimization');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description) VALUES (9006, 1002, 503, 'Network Review');
UPDATE project_tasks SET status = 'complete' WHERE task_id = 9005;
UPDATE project_assignments SET allocation_percentage = 50 WHERE assignment_id = 8002;
UPDATE employee_details SET emergency_contact_phone = '555-0101' WHERE employee_id = 501;
UPDATE employee_details SET emergency_contact_phone = '555-0102' WHERE employee_id = 502;
UPDATE projects SET project_lead_id = 501 WHERE project_id = 1001;
UPDATE projects SET project_lead_id = 503 WHERE project_id = 1002;
UPDATE departments SET regional_manager_id = 501 WHERE department_id = 1;
UPDATE departments SET regional_manager_id = 502 WHERE department_id = 2;
INSERT INTO users (user_id, username, email) VALUES (104, 'guest', 'guest@ext.com');
INSERT INTO employee_details (employee_id, user_id, first_name) VALUES (504, 104, 'Anonymous');
UPDATE project_tasks SET assigned_to = 504 WHERE task_id = 9006;
UPDATE project_tasks SET priority_label = 'High' WHERE task_id = 9001;
UPDATE project_tasks SET priority_label = 'Medium' WHERE task_id = 9002;
UPDATE project_tasks SET priority_label = 'Low' WHERE task_id = 9003;
UPDATE project_tasks SET priority_label = 'High' WHERE task_id = 9004;
UPDATE project_tasks SET priority_label = 'Medium' WHERE task_id = 9005;
UPDATE project_tasks SET priority_label = 'Low' WHERE task_id = 9006;
UPDATE users SET last_updated = CURRENT_TIMESTAMP WHERE user_id = 101;
UPDATE users SET last_updated = CURRENT_TIMESTAMP WHERE user_id = 102;
UPDATE users SET last_updated = CURRENT_TIMESTAMP WHERE user_id = 103;
UPDATE users SET last_updated = CURRENT_TIMESTAMP WHERE user_id = 104;
ALTER TABLE employee_details ADD COLUMN primary_language VARCHAR(30);
UPDATE employee_details SET primary_language = 'English' WHERE employee_id = 501;
UPDATE employee_details SET primary_language = 'Spanish' WHERE employee_id = 502;
UPDATE employee_details SET primary_language = 'English' WHERE employee_id = 503;
UPDATE employee_details SET primary_language = 'French' WHERE employee_id = 504;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
UPDATE projects SET is_archived = FALSE WHERE project_id = 1001;
UPDATE projects SET is_archived = FALSE WHERE project_id = 1002;
INSERT INTO project_assignments (assignment_id, project_id, employee_id, assignment_role) VALUES (8003, 1001, 503, 'Consultant');
UPDATE projects SET project_name = 'Enterprise Migration' WHERE project_id = 1001;
UPDATE departments SET department_name = 'Operations' WHERE department_id = 1;
UPDATE users SET email = 'smith.john@corporate.com' WHERE user_id = 101;
UPDATE users SET email = 'doh.jane@corporate.com' WHERE user_id = 102;
UPDATE users SET username = 'jsmith_v2' WHERE user_id = 101;
UPDATE employee_details SET office_cubicle_id = 'A-101' WHERE employee_id = 501;
UPDATE employee_details SET office_cubicle_id = 'B-205' WHERE employee_id = 502;
UPDATE employee_details SET office_cubicle_id = 'C-309' WHERE employee_id = 503;
UPDATE employee_details SET office_cubicle_id = 'D-401' WHERE employee_id = 504;
ALTER TABLE project_tasks ADD COLUMN severity_level VARCHAR(10);
UPDATE project_tasks SET severity_level = 'Critical' WHERE task_id = 9001;
UPDATE project_tasks SET severity_level = 'Major' WHERE task_id = 9002;
UPDATE project_tasks SET severity_level = 'Minor' WHERE task_id = 9003;
UPDATE project_tasks SET severity_level = 'Critical' WHERE task_id = 9004;
UPDATE project_tasks SET severity_level = 'Major' WHERE task_id = 9005;
UPDATE project_tasks SET severity_level = 'Minor' WHERE task_id = 9006;
ALTER TABLE departments ADD COLUMN office_address TEXT;
UPDATE departments SET office_address = '123 Tech Way, NY' WHERE department_id = 1;
UPDATE departments SET office_address = '456 People Blvd, CA' WHERE department_id = 2;
UPDATE departments SET office_address = '789 Server Ln, CA' WHERE department_id = 3;
GRANT ALL PRIVILEGES ON TABLE departments TO application_user;
GRANT ALL PRIVILEGES ON TABLE users TO application_user;
GRANT ALL PRIVILEGES ON TABLE employee_details TO application_user;
GRANT ALL PRIVILEGES ON TABLE projects TO application_user;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO application_user;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO application_user;
COMMIT;