DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    role VARCHAR(50),
    last_login TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE
);
CREATE TABLE employee_details (
    employee_id SERIAL PRIMARY KEY,
    user_id INT REFERENCES users(user_id),
    department_id INT REFERENCES departments(department_id),
    hire_date DATE,
    salary INT,
    performance_rating INT,
    contract_type VARCHAR(50)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INT
);
CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    milestone_name VARCHAR(255),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employee_details(employee_id),
    role_in_project VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE ON users TO application_user;
GRANT SELECT, INSERT, UPDATE ON employee_details TO application_user;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO application_user;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN profile_picture_url TEXT;
ALTER TABLE projects ADD COLUMN manager_id INT;
ALTER TABLE projects ADD COLUMN budget_estimate INT;
ALTER TABLE project_milestones ADD COLUMN complexity_score INT;
ALTER TABLE project_milestones ADD COLUMN assigned_lead_id INT;
ALTER TABLE employee_details ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employee_details ADD COLUMN workspace_location VARCHAR(100);
INSERT INTO departments (name, budget, internal_code, region_code) VALUES ('Engineering', 500000.00, 'ENG-01', 'US-WEST');
INSERT INTO departments (name, budget, internal_code, region_code) VALUES ('Marketing', 250000.00, 'MKT-01', 'US-EAST');
INSERT INTO users (username, email, role, is_admin) VALUES ('jdoe', 'jdoe@corp.com', 'manager', TRUE);
INSERT INTO users (username, email, role, is_admin) VALUES ('asmith', 'asmith@corp.com', 'developer', FALSE);
INSERT INTO projects (title, description, status, priority) VALUES ('Alpha', 'Core infrastructure migration', 'active', 1);
INSERT INTO projects (title, description, status, priority) VALUES ('Beta', 'Cloud expansion', 'planning', 2);
INSERT INTO employee_details (user_id, department_id, salary, performance_rating) VALUES (1, 1, 120000, 5);
INSERT INTO employee_details (user_id, department_id, salary, performance_rating) VALUES (2, 1, 95000, 4);
INSERT INTO project_milestones (project_id, milestone_name, due_date, complexity_score) VALUES (1, 'Requirement Analysis', '2024-06-01', 3);
INSERT INTO project_milestones (project_id, milestone_name, due_date, complexity_score) VALUES (1, 'Implementation Phase', '2024-09-01', 8);
INSERT INTO project_milestones (project_id, milestone_name, due_date, complexity_score) VALUES (2, 'Initial Planning', '2024-07-15', 2);
INSERT INTO project_assignments (project_id, employee_id, role_in_project) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role_in_project) VALUES (1, 2, 'Backend Developer');
UPDATE departments SET budget = budget * 1.1 WHERE name = 'Engineering';
UPDATE users SET role = 'Senior Manager' WHERE username = 'jdoe';
UPDATE projects SET status = 'completed' WHERE title = 'Alpha' AND end_date IS NOT NULL;
UPDATE employee_details SET salary = salary + 5000 WHERE performance_rating >= 4;
UPDATE project_milestones SET is_completed = TRUE WHERE due_date < CURRENT_DATE;
ALTER TABLE projects ADD COLUMN owner_alias VARCHAR(50);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE employee_details ADD COLUMN remote_work_status BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN is_tax_exempt BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN workload_percentage INT DEFAULT 100;
INSERT INTO departments (name, budget, internal_code, region_code) VALUES ('HR', 100000.00, 'HR-01', 'GLOBAL');
INSERT INTO users (username, email, role) VALUES ('hr_user', 'hr@corp.com', 'admin');
INSERT INTO projects (title, description, status, priority) VALUES ('HR System Update', 'Compliance patches', 'in-progress', 3);
UPDATE employee_details SET remote_work_status = TRUE WHERE salary > 100000;
UPDATE projects SET owner_alias = 'SYSTEM_ADMIN' WHERE manager_id IS NULL;
UPDATE users SET preferred_language = 'en-US' WHERE username = 'jdoe';
UPDATE departments SET is_tax_exempt = TRUE WHERE name = 'HR';
UPDATE project_assignments SET workload_percentage = 50 WHERE role_in_project = 'Consultant';
UPDATE employee_details SET workspace_location = 'HQ-Building-A' WHERE salary > 90000;
UPDATE users SET profile_picture_url = 'https://cdn.example.com/profiles/jdoe.jpg' WHERE username = 'jdoe';