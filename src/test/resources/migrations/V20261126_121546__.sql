DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS employee_role;
DROP ROLE IF EXISTS junior_dev;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INT REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100),
    metadata_info TEXT
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    department_id INT REFERENCES departments(id),
    project_name VARCHAR(255),
    deadline DATE,
    priority_level SMALLINT,
    description TEXT,
    estimated_hours INTEGER
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    title VARCHAR(255),
    status VARCHAR(50),
    due_date TIMESTAMP,
    assigned_to INT REFERENCES employees(id),
    complexity_score INT
);
CREATE TABLE project_assignments (
    employee_id INT REFERENCES employees(id),
    project_id INT REFERENCES projects(id),
    role_assigned VARCHAR(100),
    allocation_percentage FLOAT,
    PRIMARY KEY (employee_id, project_id)
);
CREATE ROLE manager_role;
CREATE ROLE employee_role;
CREATE ROLE junior_dev WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO employee_role;
GRANT SELECT ON employees TO employee_role;
GRANT SELECT ON projects TO employee_role;
GRANT SELECT ON tasks TO employee_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT manager_role TO junior_dev;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN authentication_key VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_lead_id INT;
ALTER TABLE projects ADD COLUMN progress_percentage INT;
ALTER TABLE projects ADD COLUMN budget_approved BOOLEAN;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN archive_status BOOLEAN;
INSERT INTO departments (name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Marketing', 'Building B', 200000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Sales', 'Building C', 300000.00);
INSERT INTO employees (first_name, last_name, email, job_title) VALUES ('Alice', 'Smith', 'alice@example.com', 'Senior Lead');
INSERT INTO employees (first_name, last_name, email, job_title) VALUES ('Bob', 'Jones', 'bob@example.com', 'Developer');
INSERT INTO employees (first_name, last_name, email, job_title) VALUES ('Charlie', 'Brown', 'charlie@example.com', 'Intern');
INSERT INTO projects (project_name, priority_level, description) VALUES ('Cloud Migration', 1, 'Migrating on-prem servers to AWS');
INSERT INTO projects (project_name, priority_level, description) VALUES ('Website Redesign', 2, 'Updating UI components');
INSERT INTO tasks (title, status, complexity_score) VALUES ('Setup VPC', 'In Progress', 5);
INSERT INTO tasks (title, status, complexity_score) VALUES ('Design Mockups', 'Pending', 3);
UPDATE employees SET salary = 90000 WHERE job_title = 'Senior Lead';
UPDATE employees SET salary = 75000 WHERE job_title = 'Developer';
UPDATE employees SET salary = 40000 WHERE job_title = 'Intern';
UPDATE projects SET progress_percentage = 20 WHERE project_name = 'Cloud Migration';
UPDATE projects SET progress_percentage = 0 WHERE project_name = 'Website Redesign';
INSERT INTO project_assignments (employee_id, project_id, role_assigned, allocation_percentage) VALUES (1, 1, 'Manager', 1.0);
INSERT INTO project_assignments (employee_id, project_id, role_assigned, allocation_percentage) VALUES (2, 1, 'Contributor', 0.8);
INSERT INTO project_assignments (employee_id, project_id, role_assigned, allocation_percentage) VALUES (3, 2, 'Junior', 0.5);
ALTER TABLE tasks ADD COLUMN created_by_user VARCHAR(50);
ALTER TABLE tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE tasks ADD COLUMN priority_weight FLOAT;
ALTER TABLE tasks ADD COLUMN audit_trail_id INT;
ALTER TABLE departments ADD COLUMN department_head VARCHAR(100);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN remote_enabled BOOLEAN;
ALTER TABLE departments ADD COLUMN standard_work_hours INTEGER;
ALTER TABLE departments ADD COLUMN payroll_system_id VARCHAR(50);
INSERT INTO departments (name, office_location, budget) VALUES ('HR', 'Building D', 150000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Legal', 'Building E', 250000.00);
INSERT INTO projects (project_name, priority_level, description) VALUES ('Security Audit', 1, 'Full stack security review');
INSERT INTO tasks (title, status, complexity_score) VALUES ('Review Firewall Logs', 'Pending', 8);
UPDATE departments SET department_head = 'John Doe' WHERE name = 'Engineering';
UPDATE departments SET department_head = 'Jane Doe' WHERE name = 'Marketing';
UPDATE projects SET budget_approved = TRUE WHERE project_name = 'Cloud Migration';
UPDATE projects SET budget_approved = FALSE WHERE project_name = 'Website Redesign';
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN health_insurance_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN error_log_path VARCHAR(255);
ALTER TABLE tasks ADD COLUMN deployment_environment VARCHAR(20);
ALTER TABLE tasks ADD COLUMN git_branch_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN testing_coverage FLOAT;
ALTER TABLE tasks ADD COLUMN documentation_link VARCHAR(500);
UPDATE tasks SET priority_weight = 1.5 WHERE complexity_score > 5;
UPDATE tasks SET priority_weight = 0.5 WHERE complexity_score <= 5;
UPDATE employees SET internal_code = 'ENG-001' WHERE first_name = 'Alice';
UPDATE employees SET internal_code = 'ENG-002' WHERE first_name = 'Bob';
UPDATE employees SET internal_code = 'ENG-003' WHERE first_name = 'Charlie';
INSERT INTO project_assignments (employee_id, project_id, role_assigned, allocation_percentage) VALUES (1, 3, 'Lead', 0.5);
INSERT INTO tasks (title, status, complexity_score) VALUES ('Update Dependency Files', 'Pending', 2);
UPDATE tasks SET status = 'Completed' WHERE id = 1;
UPDATE projects SET archive_status = FALSE WHERE id = 1;
UPDATE projects SET archive_status = TRUE WHERE id = 2;
INSERT INTO departments (name, office_location, budget) VALUES ('Research', 'Building F', 600000.00);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE projects ADD COLUMN repo_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
UPDATE projects SET launch_date = '2024-12-01' WHERE id = 1;
UPDATE projects SET cost_center_code = 'CC-100' WHERE id = 1;
UPDATE projects SET risk_assessment_score = 3 WHERE id = 1;
UPDATE departments SET remote_enabled = TRUE WHERE name = 'Engineering';
UPDATE departments SET remote_enabled = FALSE WHERE name = 'Legal';
INSERT INTO tasks (title, status, complexity_score) VALUES ('Initial Research', 'Pending', 4);
UPDATE tasks SET status = 'In Progress' WHERE id = 4;
UPDATE employees SET last_login = CURRENT_TIMESTAMP WHERE id = 1;
UPDATE employees SET last_login = CURRENT_TIMESTAMP WHERE id = 2;
UPDATE employees SET last_login = CURRENT_TIMESTAMP WHERE id = 3;
ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(1000);
ALTER TABLE employees ADD COLUMN bio_text TEXT;
ALTER TABLE employees ADD COLUMN skills_list TEXT;
ALTER TABLE employees ADD COLUMN language_proficiency TEXT;
ALTER TABLE employees ADD COLUMN social_links TEXT;
GRANT SELECT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT USAGE ON SCHEMA public TO employee_role;
REVOKE ALL PRIVILEGES ON TABLE departments FROM junior_dev;
GRANT SELECT ON TABLE departments TO junior_dev;
ALTER TABLE projects ADD COLUMN project_phase VARCHAR(50);
UPDATE projects SET project_phase = 'Development' WHERE id = 1;
UPDATE projects SET project_phase = 'Planning' WHERE id = 2;
UPDATE projects SET project_phase = 'Design' WHERE id = 3;
ALTER TABLE employees ADD COLUMN current_status VARCHAR(20);
UPDATE employees SET current_status = 'Full-Time' WHERE id = 1;
UPDATE employees SET current_status = 'Full-Time' WHERE id = 2;
UPDATE employees SET current_status = 'Part-Time' WHERE id = 3;
INSERT INTO tasks (title, status, complexity_score) VALUES ('Final Review', 'Pending', 10);
UPDATE tasks SET status = 'Completed' WHERE title = 'Update Dependency Files';
UPDATE departments SET standard_work_hours = 40 WHERE name = 'Engineering';
UPDATE departments SET standard_work_hours = 35 WHERE name = 'HR';
ALTER TABLE tasks ADD COLUMN completion_date TIMESTAMP;
UPDATE tasks SET completion_date = CURRENT_TIMESTAMP WHERE status = 'Completed';
ALTER TABLE tasks ADD COLUMN reviewer_id INT REFERENCES employees(id);
UPDATE tasks SET reviewer_id = 1 WHERE id = 1;
UPDATE tasks SET reviewer_id = 1 WHERE id = 4;