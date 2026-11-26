DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS job_positions;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE job_positions (
    position_id SERIAL PRIMARY KEY,
    position_title TEXT NOT NULL,
    base_salary INTEGER NOT NULL,
    risk_level INTEGER DEFAULT 1,
    min_years_experience INTEGER DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    position_id INTEGER REFERENCES job_positions(position_id),
    status TEXT DEFAULT 'active'
);
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name TEXT NOT NULL UNIQUE,
    head_of_dept INTEGER REFERENCES employees(employee_id),
    budget INTEGER NOT NULL DEFAULT 0,
    office_location TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    priority_level INTEGER DEFAULT 3
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    assignment_date DATE DEFAULT CURRENT_DATE,
    role_description TEXT
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name TEXT NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);
INSERT INTO job_positions (position_title, base_salary, risk_level, min_years_experience) VALUES ('Junior Engineer', 60000, 1, 0);
INSERT INTO job_positions (position_title, base_salary, risk_level, min_years_experience) VALUES ('Senior Engineer', 120000, 2, 5);
INSERT INTO job_positions (position_title, base_salary, risk_level, min_years_experience) VALUES ('Manager', 150000, 3, 8);
INSERT INTO employees (first_name, last_name, email, position_id) VALUES ('John', 'Doe', 'john.doe@example.com', 1);
INSERT INTO employees (first_name, last_name, email, position_id) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 2);
INSERT INTO employees (first_name, last_name, email, position_id) VALUES ('Bob', 'Johnson', 'bob.j@example.com', 3);
INSERT INTO departments (dept_name, head_of_dept, budget, office_location) VALUES ('Engineering', 3, 500000, 'Building A');
INSERT INTO departments (dept_name, head_of_dept, budget, office_location) VALUES ('Operations', 3, 250000, 'Building B');
INSERT INTO projects (project_name, start_date, dept_id, priority_level) VALUES ('Cloud Migration', '2023-01-01', 1, 1);
INSERT INTO projects (project_name, start_date, dept_id, priority_level) VALUES ('Legacy Cleanup', '2023-06-01', 1, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours) VALUES (1, 'Setup VPC', 1, '2023-02-01', 40);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours) VALUES (1, 'Deploy Database', 2, '2023-03-01', 80);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours) VALUES (2, 'Remove Unused Modules', 1, '2023-07-01', 120);
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (1, 1, 'Developer');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (1, 2, 'Lead');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (2, 1, 'Support');
GRANT SELECT, INSERT, UPDATE ON employees TO application_user;
GRANT SELECT, INSERT, UPDATE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO application_user;
GRANT SELECT ON job_positions TO application_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_user;
ALTER TABLE employees ADD COLUMN phone_number TEXT;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE departments ADD COLUMN tax_id TEXT;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN priority_label TEXT;
ALTER TABLE job_positions ADD COLUMN bonus_percentage NUMERIC(5,2) DEFAULT 0.00;
ALTER TABLE employees ALTER COLUMN status SET DEFAULT 'onboarding';
ALTER TABLE departments ALTER COLUMN office_location SET DEFAULT 'HQ';
ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 5;
UPDATE employees SET status = 'active' WHERE hire_date < '2023-01-01';
UPDATE departments SET budget = budget + 10000 WHERE dept_name = 'Engineering';
UPDATE projects SET progress_percentage = 50 WHERE project_name = 'Cloud Migration';
UPDATE job_positions SET bonus_percentage = 10.5 WHERE position_title = 'Manager';
UPDATE project_tasks SET priority_label = 'High' WHERE estimated_hours > 60;
UPDATE project_tasks SET priority_label = 'Low' WHERE estimated_hours <= 60;
ALTER TABLE employees RENAME COLUMN phone_number TO contact_number;
ALTER TABLE departments RENAME COLUMN tax_id TO registration_number;
ALTER TABLE job_positions RENAME COLUMN base_salary TO annual_salary;
ALTER TABLE project_tasks RENAME COLUMN task_name TO description;
ALTER TABLE projects RENAME COLUMN priority_level TO impact_score;
ALTER TABLE employees ALTER COLUMN last_login SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employees ALTER COLUMN contact_number SET DEFAULT '000-000-0000';
ALTER TABLE departments ALTER COLUMN registration_number SET DEFAULT 'N/A';
ALTER TABLE projects ALTER COLUMN impact_score SET DEFAULT 10;
ALTER TABLE job_positions ALTER COLUMN annual_salary SET DEFAULT 0;
ALTER TABLE project_tasks ALTER COLUMN description SET DEFAULT 'New Task';
INSERT INTO job_positions (position_title, annual_salary, risk_level, min_years_experience, bonus_percentage) VALUES ('Intern', 30000, 0, 0, 0.00);
INSERT INTO employees (first_name, last_name, email, position_id, status) VALUES ('Alice', 'Brown', 'alice.b@example.com', 4, 'active');
INSERT INTO departments (dept_name, head_of_dept, budget, office_location, registration_number) VALUES ('HR', 3, 100000, 'Building C', 'HR-99');
INSERT INTO projects (project_name, start_date, dept_id, impact_score, progress_percentage) VALUES ('Employee Training', '2023-09-01', 3, 2, 0);
INSERT INTO project_tasks (project_id, description, assigned_to, due_date, estimated_hours, is_completed, priority_label) VALUES (3, 'Conduct Interviews', 3, '2023-10-01', 20, FALSE, 'Medium');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (3, 3, 'Coordinator');
ALTER TABLE employees ADD COLUMN internal_rating INTEGER;
ALTER TABLE departments ADD COLUMN department_code CHAR(5);
ALTER TABLE projects ADD COLUMN budget_allocated INTEGER;
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INTEGER;
ALTER TABLE job_positions ADD COLUMN full_time BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ALTER COLUMN internal_rating SET DEFAULT 3;
ALTER TABLE departments ALTER COLUMN department_code SET DEFAULT '00000';
ALTER TABLE projects ALTER COLUMN budget_allocated SET DEFAULT 0;
ALTER TABLE project_tasks ALTER COLUMN difficulty_rating SET DEFAULT 1;
ALTER TABLE job_positions ALTER COLUMN full_time SET DEFAULT TRUE;
UPDATE employees SET internal_rating = 5 WHERE last_name = 'Smith';
UPDATE departments SET department_code = 'ENG01' WHERE dept_name = 'Engineering';
UPDATE projects SET budget_allocated = 50000 WHERE project_name = 'Cloud Migration';
UPDATE project_tasks SET difficulty_rating = 5 WHERE description = 'Deploy Database';
UPDATE job_positions SET full_time = FALSE WHERE position_title = 'Intern';
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO application_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO application_user;
ALTER TABLE employees ADD COLUMN emergency_contact TEXT;
ALTER TABLE departments ADD COLUMN mailing_address TEXT;
ALTER TABLE projects ADD COLUMN stakeholders TEXT;
ALTER TABLE project_tasks ADD COLUMN review_notes TEXT;
ALTER TABLE job_positions ADD COLUMN required_certification TEXT;
ALTER TABLE employees ALTER COLUMN emergency_contact SET DEFAULT 'None';
ALTER TABLE departments ALTER COLUMN mailing_address SET DEFAULT 'N/A';
ALTER TABLE projects ALTER COLUMN stakeholders SET DEFAULT 'None';
ALTER TABLE project_tasks ALTER COLUMN review_notes SET DEFAULT 'No notes';
ALTER TABLE job_positions ALTER COLUMN required_certification SET DEFAULT 'None';
UPDATE employees SET emergency_contact = 'Not provided';
UPDATE departments SET mailing_address = 'Main Street';
UPDATE projects SET stakeholders = 'Management';
UPDATE project_tasks SET review_notes = 'Initial review completed';
UPDATE job_positions SET required_certification = 'None';
ALTER TABLE employees ALTER COLUMN emergency_contact DROP DEFAULT;
ALTER TABLE departments ALTER COLUMN mailing_address DROP DEFAULT;
ALTER TABLE projects ALTER COLUMN stakeholders DROP DEFAULT;
ALTER TABLE project_tasks ALTER COLUMN review_notes DROP DEFAULT;
ALTER TABLE job_positions ALTER COLUMN required_certification DROP DEFAULT;
ALTER TABLE employees ADD COLUMN created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ADD COLUMN created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE job_positions ADD COLUMN created_at_ts TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employees ALTER COLUMN created_at DROP DEFAULT;
ALTER TABLE departments ALTER COLUMN created_at DROP DEFAULT;
ALTER TABLE projects ALTER COLUMN created_at DROP DEFAULT;
ALTER TABLE project_tasks ALTER COLUMN created_at DROP DEFAULT;
ALTER TABLE job_positions ALTER COLUMN created_at_ts DROP DEFAULT;
VACUUM ANALYZE employees;
VACUUM ANALYZE departments;
VACUUM ANALYZE projects;
VACUUM ANALYZE project_tasks;
VACUUM ANALYZE job_positions;