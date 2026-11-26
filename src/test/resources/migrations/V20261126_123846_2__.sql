DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS company_employees;
DROP USER IF EXISTS application_user_service;
DROP USER IF EXISTS reporting_user_readonly;
CREATE USER application_user_service WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE company_employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email_address VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    active_status BOOLEAN DEFAULT TRUE,
    internal_rank INTEGER DEFAULT 1,
    base_salary_numeric NUMERIC(12, 2) DEFAULT 0.00
);
CREATE TABLE employee_profiles (
    profile_id SERIAL PRIMARY KEY,
    employee_id INTEGER UNIQUE REFERENCES company_employees(employee_id),
    bio_text TEXT,
    skills_list TEXT[],
    last_login_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL,
    office_location VARCHAR(200),
    manager_employee_id INTEGER REFERENCES company_employees(employee_id)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES company_departments(department_id),
    project_title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget_allocated NUMERIC(15, 2)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    priority_level INTEGER DEFAULT 3,
    estimated_hours INTEGER,
    assigned_to_employee_id INTEGER REFERENCES company_employees(employee_id)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_employee_id INTEGER REFERENCES company_employees(employee_id),
    comment_body TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES company_employees(employee_id),
    assignment_role VARCHAR(100),
    is_lead BOOLEAN DEFAULT FALSE
);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_user_service;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_user_readonly;
INSERT INTO company_employees (first_name, last_name, email_address, internal_rank) VALUES ('John', 'Doe', 'john.doe@corp.com', 5);
INSERT INTO company_employees (first_name, last_name, email_address, internal_rank) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 4);
INSERT INTO company_departments (department_name, office_location) VALUES ('Engineering', 'Building A');
INSERT INTO company_departments (department_name, office_location) VALUES ('Sales', 'Building B');
INSERT INTO projects (project_title, budget_allocated) VALUES ('Migration Alpha', 50000.00);
INSERT INTO projects (project_title, budget_allocated) VALUES ('Internal Portal', 75000.00);
INSERT INTO project_tasks (task_name, priority_level) VALUES ('Database Setup', 1);
INSERT INTO project_tasks (task_name, priority_level) VALUES ('UI Design', 2);
INSERT INTO project_tasks (task_name, priority_level) VALUES ('API Development', 1);
INSERT INTO project_tasks (task_name, priority_level) VALUES ('Documentation', 3);
INSERT INTO project_tasks (task_name, priority_level) VALUES ('User Testing', 2);
INSERT INTO project_tasks (task_name, priority_level) VALUES ('Deployment', 1);
INSERT INTO project_tasks (task_name, priority_level) VALUES ('Backup Configuration', 2);
INSERT INTO project_tasks (task_name, priority_level) VALUES ('Monitoring Setup', 3);
INSERT INTO project_tasks (task_name, priority_level) VALUES ('Security Audit', 1);
INSERT INTO project_tasks (task_name, priority_level) VALUES ('Performance Tuning', 2);
INSERT INTO employee_profiles (employee_id, bio_text, skills_list) VALUES (1, 'Senior Engineer', ARRAY['Postgres', 'SQL', 'Python']);
INSERT INTO employee_profiles (employee_id, bio_text, skills_list) VALUES (2, 'Lead Developer', ARRAY['Java', 'Spring', 'Docker']);
ALTER TABLE company_employees ADD COLUMN department_id INTEGER REFERENCES company_departments(department_id);
ALTER TABLE company_employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE company_employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE company_employees ADD COLUMN emergency_contact_phone VARCHAR(50);
ALTER TABLE company_employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE projects ADD COLUMN project_status VARCHAR(50) DEFAULT 'planned';
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN created_by_employee_id INTEGER REFERENCES company_employees(employee_id);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN importance_score INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(1000);
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN original_message_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN start_date_assignment DATE;
ALTER TABLE project_assignments ADD COLUMN end_date_assignment DATE;
ALTER TABLE project_assignments ADD COLUMN hours_allocated_per_week INTEGER;
ALTER TABLE project_assignments ADD COLUMN manager_approval_status VARCHAR(50) DEFAULT 'pending';
ALTER TABLE project_assignments ADD COLUMN internal_reference_code VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN floor_number INTEGER;
ALTER TABLE company_departments ADD COLUMN budget_center_code VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN extension_number VARCHAR(10);
ALTER TABLE company_departments ADD COLUMN operating_hours_start TIME;
ALTER TABLE company_departments ADD COLUMN operating_hours_end TIME;
ALTER TABLE employee_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employee_profiles ADD COLUMN personal_website VARCHAR(500);
ALTER TABLE employee_profiles ADD COLUMN languages_spoken TEXT[];
ALTER TABLE employee_profiles ADD COLUMN certifications TEXT[];
ALTER TABLE employee_profiles ADD COLUMN current_project_id INTEGER REFERENCES projects(project_id)