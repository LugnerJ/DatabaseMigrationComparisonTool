DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_attachments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS company_projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS company_employees;
DROP USER IF EXISTS service_app_user;
DROP USER IF EXISTS report_readonly_user;

CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    budget_code VARCHAR(50),
    cost_center_id INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE company_employees (
    employee_id SERIAL PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INT REFERENCES company_departments(department_id),
    hire_date DATE,
    salary_grade INT,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE company_projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    project_lead_id INT REFERENCES company_employees(employee_id),
    start_date DATE,
    end_date DATE,
    priority_level INT,
    status_code VARCHAR(20)
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES company_projects(project_id),
    milestone_name VARCHAR(255),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    milestone_id INT REFERENCES project_milestones(milestone_id),
    task_description TEXT,
    assigned_to INT REFERENCES company_employees(employee_id),
    difficulty_score INT,
    estimated_hours NUMERIC(10, 2)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    comment_body TEXT,
    author_id INT REFERENCES company_employees(employee_id),
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_attachments (
    attachment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    file_name VARCHAR(512),
    file_size_bytes BIGINT,
    upload_date TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES company_projects(project_id),
    employee_id INT REFERENCES company_employees(employee_id),
    role_description VARCHAR(100),
    allocation_percentage INT
);

CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON company_departments TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON company_employees TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON company_projects TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_milestones TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_attachments TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO service_app_user;

GRANT SELECT ON company_departments TO report_readonly_user;
GRANT SELECT ON company_employees TO report_readonly_user;
GRANT SELECT ON company_projects TO report_readonly_user;
GRANT SELECT ON project_milestones TO report_readonly_user;
GRANT SELECT ON project_tasks TO report_readonly_user;
GRANT SELECT ON task_comments TO report_readonly_user;
GRANT SELECT ON task_attachments TO report_readonly_user;
GRANT SELECT ON project_assignments TO report_readonly_user;

ALTER TABLE company_departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE company_employees ADD COLUMN phone_extension VARCHAR(20);
ALTER TABLE company_projects ADD COLUMN total_budget NUMERIC(15, 2);
ALTER TABLE project_milestones ADD COLUMN phase_id INT;
ALTER TABLE project_tasks ADD COLUMN priority_value INT;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_attachments ADD COLUMN content_type VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN start_date DATE;

INSERT INTO company_departments (department_name, budget_code) VALUES ('Engineering', 'ENG-01');
INSERT INTO company_departments (department_name, budget_code) VALUES ('Marketing', 'MKT-02');
INSERT INTO company_employees (full_name, email) VALUES ('John Doe', 'john@example.com');
INSERT INTO company_employees (full_name, email) VALUES ('Jane Smith', 'jane@example.com');

INSERT INTO company_projects (project_name, priority_level) VALUES ('Alpha Phase', 1);
INSERT INTO project_milestones (milestone_name) VALUES ('Kickoff');
INSERT INTO project_tasks (task_description) VALUES ('Setup Server');
INSERT INTO task_comments (comment_body) VALUES ('First comment');
INSERT INTO task_attachments (file_name) VALUES ('doc.pdf');
INSERT INTO project_assignments (role_description) VALUES ('Lead');