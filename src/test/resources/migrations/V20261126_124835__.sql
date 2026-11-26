DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(100),
    office_location VARCHAR(200),
    headcount_limit INTEGER
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary_grade INTEGER,
    job_title VARCHAR(150),
    status VARCHAR(50),
    years_of_experience INTEGER
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    department_id INTEGER REFERENCES departments(id),
    owner_id INTEGER REFERENCES employees(id),
    budget_allocated NUMERIC(15, 2),
    project_code VARCHAR(50) UNIQUE,
    description TEXT
);
CREATE TABLE project_milestones (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    milestone_name VARCHAR(255),
    due_date DATE,
    completion_percentage INTEGER,
    status_label VARCHAR(50),
    reviewer_id INTEGER REFERENCES employees(id)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    milestone_id INTEGER REFERENCES project_milestones(id),
    task_name VARCHAR(255),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    assigned_to INTEGER REFERENCES employees(id),
    difficulty_rank INTEGER,
    notes TEXT
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_internal BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_assignments (
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    assignment_role VARCHAR(100),
    start_date DATE,
    PRIMARY KEY (employee_id, project_id)
);
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments, employees, projects, project_milestones, project_tasks, task_comments, project_assignments TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON departments, employees, projects, project_milestones, project_tasks, task_comments, project_assignments TO manager_user;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority_value VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN completion_date DATE;
ALTER TABLE project_milestones ADD COLUMN complexity_score INTEGER;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN fiscal_year_start DATE;
INSERT INTO departments (name, budget, headcount_limit) VALUES ('Engineering', 5000000.00, 50);
INSERT INTO departments (name, budget, headcount_limit) VALUES ('Marketing', 2000000.00, 20);
INSERT INTO employees (department_id, first_name, last_name, email, job_title) VALUES (1, 'John', 'Doe', 'jdoe@corp.com', 'Senior Engineer');
INSERT INTO employees (department_id, first_name, last_name, email, job_title) VALUES (1, 'Jane', 'Smith', 'jsmith@corp.com', 'Lead Architect');
INSERT INTO projects (name, project_code, department_id, budget_allocated) VALUES ('Migration Alpha', 'MIG-001', 1, 150000.00);
INSERT INTO projects (name, project_code, department_id, budget_allocated) VALUES ('Q3 Campaign', 'MKT-099', 2, 85000.00);
INSERT INTO project_milestones (project_id, milestone_name, completion_percentage) VALUES (1, 'Infrastructure Setup', 100);
INSERT INTO project_tasks (milestone_id, task_name, estimated_hours, assigned_to) VALUES (1, 'Database Config', 20, 1);
INSERT INTO project_tasks (milestone_id, task_name, estimated_hours, assigned_to) VALUES (1, 'Load Balancing', 40, 2);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Initial setup complete');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 2, 'Still pending approval');
UPDATE projects SET description = 'Phase one database migration' WHERE project_code = 'MIG-001';
UPDATE employees SET salary_grade = 5 WHERE email = 'jdoe@corp.com';
UPDATE departments SET office_location = 'Building A' WHERE name = 'Engineering';
UPDATE departments SET office_location = 'Building B' WHERE name = 'Marketing';
UPDATE projects SET priority_level = 1 WHERE project_code = 'MIG-001';
UPDATE project_tasks SET priority_value = 'HIGH' WHERE task_name = 'Database Config';
UPDATE project_tasks SET priority_value = 'MEDIUM' WHERE task_name = 'Load Balancing';
UPDATE employees SET years_of_experience = 8 WHERE email = 'jdoe@corp.com';
UPDATE employees SET years_of_experience = 12 WHERE email = 'jsmith@corp.com';
UPDATE project_milestones SET status_label = 'DONE' WHERE milestone_name = 'Infrastructure Setup';
UPDATE project_tasks SET is_completed = TRUE WHERE task_name = 'Database Config';
UPDATE projects SET last_updated_by = 'SystemAdmin' WHERE project_code = 'MIG-001';
UPDATE project_tasks SET notes = 'Completed on schedule' WHERE task_name = 'Database Config';
INSERT INTO project_assignments (employee_id, project_id, assignment_role) VALUES (1, 1, 'Lead');
INSERT INTO project_assignments (employee_id, project_id, assignment_role) VALUES (2, 1, 'Support');
INSERT INTO departments (name, budget) VALUES ('HR', 1000000.00);
INSERT INTO employees (department_id, first_name, last_name, job_title) VALUES (3, 'Alice', 'Wonder', 'HR Manager');
UPDATE projects SET end_date = CURRENT_DATE + INTERVAL '30 days' WHERE project_code = 'MIG-001';
UPDATE projects SET start_date = CURRENT_DATE WHERE project_code = 'MKT-099';
UPDATE employees SET status = 'ACTIVE' WHERE email IS NOT NULL;
UPDATE departments SET is_active = TRUE WHERE name IN ('Engineering', 'Marketing', 'HR');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Verified.');
UPDATE projects SET version_number = 2 WHERE project_code = 'MIG-001';
UPDATE employees SET middle_name = 'Middle' WHERE email = 'jdoe@corp.com';
UPDATE project_milestones SET complexity_score = 5 WHERE milestone_name = 'Infrastructure Setup';
UPDATE departments SET tax_id = 'TAX-123' WHERE name = 'Engineering';
UPDATE departments SET tax_id = 'TAX-456' WHERE name = 'Marketing';
UPDATE departments SET tax_id = 'TAX-789' WHERE name = 'HR';
INSERT INTO project_tasks (milestone_id, task_name) VALUES (1, 'Backup Creation');
UPDATE project_tasks SET notes = 'None' WHERE notes IS NULL;
UPDATE employees SET emergency_contact_name = 'Parent' WHERE first_name = 'John';
UPDATE employees SET emergency_contact_name = 'Spouse' WHERE first_name = 'Jane';
UPDATE employees SET phone_number = '555-0101' WHERE first_name = 'John';
UPDATE employees SET phone_number = '555-0202' WHERE first_name = 'Jane';
UPDATE departments SET fiscal_year_start = '2024-01-01' WHERE name = 'Engineering';
UPDATE departments SET fiscal_year_start = '2024-04-01' WHERE name = 'Marketing';
UPDATE departments SET fiscal_year_start = '2024-07-01' WHERE name = 'HR';
UPDATE projects SET description = 'Q3 marketing blast' WHERE project_code = 'MKT-099';
UPDATE projects SET last_updated_by = 'Manager' WHERE project_code = 'MKT-099';
UPDATE project_milestones SET status_label = 'IN_PROGRESS' WHERE milestone_name != 'Infrastructure Setup';
UPDATE project_tasks SET difficulty_rank = 3 WHERE difficulty_rank IS NULL;
UPDATE projects SET priority_level = 2 WHERE priority_level IS NULL;
UPDATE employees SET salary_grade = 4 WHERE salary_grade IS NULL;
UPDATE employees SET hire_date = CURRENT_DATE WHERE hire_date IS NULL;
INSERT INTO project_assignments (employee_id, project_id, assignment_role) VALUES (3, 2, 'Lead');
UPDATE project_tasks SET completion_date = CURRENT_DATE WHERE is_completed = TRUE;
UPDATE projects SET budget_allocated = 90000.00 WHERE project_code = 'MKT-099';
UPDATE task_comments SET is_internal = TRUE WHERE is_internal = FALSE;
UPDATE employees SET email = 'hr_manager@corp.com' WHERE job_title = 'HR Manager';
UPDATE projects SET version_number = 1 WHERE project_code = 'MKT-099';
UPDATE project_milestones SET complexity_score = 3 WHERE milestone_name != 'Infrastructure Setup';
UPDATE departments SET headcount_limit = 100 WHERE headcount_limit < 50;
UPDATE project_tasks SET actual_hours = 15 WHERE task_name = 'Database Config';
UPDATE project_tasks SET actual_hours = 0 WHERE actual_hours IS NULL;
UPDATE employees SET job_title = 'Senior Software Engineer' WHERE job_title = 'Senior Engineer';
UPDATE projects SET name = 'Migration Beta' WHERE project_code = 'MIG-001';
UPDATE project_milestones SET milestone_name = 'Planning Phase' WHERE milestone_name = 'Infrastructure Setup';
UPDATE projects SET department_id = 1 WHERE project_code = 'MIG-001';
UPDATE projects SET department_id = 2 WHERE project_code = 'MKT-099';
UPDATE projects SET owner_id = 1 WHERE project_code = 'MIG-001';
UPDATE projects SET owner_id = 3 WHERE project_code = 'MKT-099';
UPDATE task_comments SET comment_text = 'Archived' WHERE comment_text = 'None';
UPDATE project_tasks SET is_completed = FALSE WHERE is_completed IS NULL;
UPDATE employees SET status = 'RETIRED' WHERE last_name = 'Old' AND last_name IS NULL;
UPDATE departments SET manager_name = 'Boss A' WHERE name = 'Engineering';
UPDATE departments SET manager_name = 'Boss B' WHERE name = 'Marketing';
UPDATE departments SET manager_name = 'Boss C' WHERE name = 'HR';
UPDATE projects SET name = 'Alpha Project' WHERE project_code = 'MIG-001';
UPDATE projects SET name = 'Beta Project' WHERE project_code = 'MKT-099';
UPDATE project_tasks SET notes = 'Verified tasks' WHERE task_name = 'Backup Creation';
UPDATE project_tasks SET priority_value = 'LOW' WHERE task_name = 'Backup Creation';
UPDATE employees SET phone_number = '555-0303' WHERE email = 'hr_manager@corp.com';
UPDATE projects SET priority_level = 3 WHERE project_code = 'MKT-099';
UPDATE project_milestones SET due_date = CURRENT_DATE + INTERVAL '10 days' WHERE milestone_name = 'Planning Phase';
UPDATE employees SET salary_grade = 6 WHERE job_title = 'Lead Architect';
UPDATE departments SET budget = 6000000.00 WHERE name = 'Engineering';
UPDATE departments SET budget = 2500000.00 WHERE name = 'Marketing';
UPDATE departments SET budget = 1200000.00 WHERE name = 'HR';
UPDATE employees SET emergency_contact_name = 'Relative' WHERE job_title = 'HR Manager';
UPDATE projects SET last_updated_by = 'Automation' WHERE project_code = 'MIG-001';
UPDATE projects SET last_updated_by = 'Automation' WHERE project_code = 'MKT-099';
UPDATE project_tasks SET difficulty_rank = 1 WHERE task_name = 'Backup Creation';
UPDATE project_tasks SET estimated_hours = 5 WHERE task_name = 'Backup Creation';
UPDATE project_tasks SET actual_hours = 2 WHERE task_name = 'Backup Creation';
UPDATE project_tasks SET completion_date = NULL WHERE is_completed = FALSE;
UPDATE projects SET start_date = '2024-01-01' WHERE project_code = 'MIG-001';
UPDATE projects SET end_date = '2024-12-31' WHERE project_code = 'MIG-001';
UPDATE projects SET description = 'Detailed Project Alpha' WHERE project_code = 'MIG-001';
UPDATE projects SET description = 'Detailed Project Beta' WHERE project_code = 'MKT-099'