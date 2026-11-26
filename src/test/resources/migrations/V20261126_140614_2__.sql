DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employee_details (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    department_id INTEGER REFERENCES departments(id),
    salary INTEGER,
    job_title VARCHAR(50)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id),
    status VARCHAR(20) DEFAULT 'planned'
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employee_details(employee_id)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employee_details(employee_id),
    role_name VARCHAR(50),
    hours_allocated INTEGER
);
INSERT INTO departments (department_name, location, budget) VALUES ('Engineering', 'New York', 500000);
INSERT INTO departments (department_name, location, budget) VALUES ('Marketing', 'San Francisco', 250000);
INSERT INTO employee_details (first_name, last_name, email, department_id, salary, job_title) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 90000, 'Developer');
INSERT INTO employee_details (first_name, last_name, email, department_id, salary, job_title) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 2, 85000, 'Manager');
INSERT INTO projects (project_name, department_id, status) VALUES ('Cloud Migration', 1, 'active');
INSERT INTO projects (project_name, department_id, status) VALUES ('Global Branding', 2, 'planning');
INSERT INTO project_tasks (project_id, task_description, priority, assigned_to) VALUES (1, 'Setup Kubernetes Cluster', 1, 1);
INSERT INTO project_tasks (project_id, task_description, priority, assigned_to) VALUES (2, 'Design Social Media Campaign', 2, 2);
INSERT INTO project_assignments (project_id, employee_id, role_name, hours_allocated) VALUES (1, 1, 'Lead', 40);
INSERT INTO project_assignments (project_id, employee_id, role_name, hours_allocated) VALUES (2, 2, 'Supervisor', 20);
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employee_details TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employee_details TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
ALTER TABLE employee_details ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
UPDATE employee_details SET phone_number = '555-0101' WHERE employee_id = 1;
UPDATE employee_details SET phone_number = '555-0102' WHERE employee_id = 2;
UPDATE projects SET priority_level = 1 WHERE project_id = 1;
UPDATE projects SET priority_level = 2 WHERE project_id = 2;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
UPDATE departments SET internal_code = 'ENG-01' WHERE department_name = 'Engineering';
UPDATE departments SET internal_code = 'MKT-01' WHERE department_name = 'Marketing';
ALTER TABLE employee_details ADD COLUMN isActive BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN description TEXT;
UPDATE projects SET description = 'Migration of legacy systems to AWS' WHERE project_id = 1;
UPDATE projects SET description = 'Refreshing the global corporate brand' WHERE project_id = 2;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN start_date DATE DEFAULT CURRENT_DATE;
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employee_details(employee_id);
UPDATE departments SET manager_id = 2 WHERE department_name = 'Engineering';
ALTER TABLE employee_details ADD COLUMN office_building VARCHAR(50);
UPDATE employee_details SET office_building = 'Building A' WHERE department_id = 1;
UPDATE employee_details SET office_building = 'Building B' WHERE department_id = 2;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
UPDATE projects SET budget_estimate = 100000 WHERE project_id = 1;
UPDATE projects SET budget_estimate = 50000 WHERE project_id = 2;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
UPDATE project_tasks SET complexity_score = 5 WHERE task_id = 1;
UPDATE project_tasks SET complexity_score = 3 WHERE task_id = 2;
ALTER TABLE project_assignments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_details ADD COLUMN certification_level VARCHAR(20);
UPDATE employee_details SET certification_level = 'Senior' WHERE job_title = 'Developer';
UPDATE employee_details SET certification_level = 'Expert' WHERE job_title = 'Manager';
ALTER TABLE departments ADD COLUMN sector_type VARCHAR(50);
UPDATE departments SET sector_type = 'Technical' WHERE department_name = 'Engineering';
UPDATE departments SET sector_type = 'Creative' WHERE department_name = 'Marketing';
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(10);
UPDATE projects SET risk_level = 'Low' WHERE status = 'active';
UPDATE projects SET risk_level = 'Medium' WHERE status = 'planning';
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
UPDATE project_tasks SET estimated_hours = 20 WHERE task_id = 1;
UPDATE project_tasks SET estimated_hours = 15 WHERE task_id = 2;
ALTER TABLE employee_details ADD COLUMN emergency_contact VARCHAR(100);
UPDATE employee_details SET emergency_contact = 'Sarah Doe' WHERE employee_id = 1;
UPDATE employee_details SET emergency_contact = 'Mike Smith' WHERE employee_id = 2;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN sponsor_id INTEGER REFERENCES employee_details(employee_id);
UPDATE projects SET sponsor_id = 2 WHERE project_id = 1;
ALTER TABLE project_assignments ADD COLUMN cost_center VARCHAR(20);
UPDATE project_assignments SET cost_center = 'CC-100' WHERE assignment_id = 1;
UPDATE project_assignments SET cost_center = 'CC-200' WHERE assignment_id = 2;
ALTER TABLE employee_details ADD COLUMN access_level INTEGER DEFAULT 1;
UPDATE employee_details SET access_level = 5 WHERE job_title = 'Manager';
ALTER TABLE projects ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN milestone_name VARCHAR(100);
UPDATE project_tasks SET milestone_name = 'Phase 1 Completion' WHERE task_id = 1;
UPDATE project_tasks SET milestone_name = 'Concept Approval' WHERE task_id = 2;
ALTER TABLE project_assignments ADD COLUMN comments TEXT;
UPDATE project_assignments SET comments = 'Assigned for the duration of the migration' WHERE assignment_id = 1;
UPDATE project_assignments SET comments = 'Part of the planning phase' WHERE assignment_id = 2;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
UPDATE departments SET region = 'North America' WHERE location = 'New York';
UPDATE departments SET region = 'North America' WHERE location = 'San Francisco'