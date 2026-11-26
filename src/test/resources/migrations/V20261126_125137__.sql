DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS project_data;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS department_structures;
DROP USER IF EXISTS reporting_user;
DROP USER IF EXISTS app_admin;

CREATE TABLE department_structures (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    budget_allocation NUMERIC(15, 2),
    location_code VARCHAR(10),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_profiles (
    employee_id INTEGER PRIMARY KEY,
    department_id INTEGER REFERENCES department_structures(department_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email_address VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary_grade INTEGER,
    status_code VARCHAR(5),
    metadata_info TEXT
);

CREATE TABLE project_data (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    owner_id INTEGER REFERENCES employee_profiles(employee_id),
    total_budget NUMERIC(15, 2),
    description_text TEXT,
    is_confidential BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES project_data(project_id),
    milestone_name VARCHAR(255),
    target_date DATE,
    is_achieved BOOLEAN DEFAULT FALSE,
    completion_percentage INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES project_data(project_id),
    task_title VARCHAR(255),
    assigned_to INTEGER REFERENCES employee_profiles(employee_id),
    start_time TIMESTAMP,
    due_time TIMESTAMP,
    task_complexity INTEGER,
    task_status VARCHAR(50)
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES employee_profiles(employee_id),
    comment_body TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES project_data(project_id),
    employee_id INTEGER REFERENCES employee_profiles(employee_id),
    role_name VARCHAR(100),
    hours_allocated NUMERIC(10, 2),
    start_date DATE
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE department_structures TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employee_profiles TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_data TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_milestones TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_comments TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_assignments TO app_admin;

GRANT SELECT ON TABLE department_structures TO reporting_user;
GRANT SELECT ON TABLE employee_profiles TO reporting_user;
GRANT SELECT ON TABLE project_data TO reporting_user;
GRANT SELECT ON TABLE project_milestones TO reporting_user;
GRANT SELECT ON TABLE project_tasks TO reporting_user;
GRANT SELECT ON TABLE task_comments TO reporting_user;
GRANT SELECT ON TABLE project_assignments TO reporting_user;

ALTER TABLE employee_profiles ADD COLUMN internal_rank INTEGER;
ALTER TABLE employee_profiles ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN access_level VARCHAR(20);
ALTER TABLE project_data ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE project_data ADD COLUMN client_reference_id VARCHAR(100);
ALTER TABLE project_data ADD COLUMN last_audit_date DATE;
ALTER TABLE project_tasks ADD COLUMN priority_weighting INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN automated_retry_count INTEGER;

INSERT INTO department_structures (department_id, department_name, budget_allocation) VALUES (1, 'Engineering', 500000.00);
INSERT INTO department_structures (department_id, department_name, budget_allocation) VALUES (2, 'Operations', 300000.00);
INSERT INTO department_structures (department_id, department_name, budget_allocation) VALUES (3, 'Finance', 200000.00);
INSERT INTO department_structures (department_id, department_name, budget_allocation) VALUES (4, 'Sales', 400000.00);
INSERT INTO department_structures (department_id, department_name, budget_allocation) VALUES (5, 'HR', 150000.00);

INSERT INTO employee_profiles (employee_id, department_id, first_name, last_name, email_address) VALUES (101, 1, 'John', 'Doe', 'jdoe@org.com');
INSERT INTO employee_profiles (employee_id, department_id, first_name, last_name, email_address) VALUES (102, 1, 'Jane', 'Smith', 'jsmith@org.com');
INSERT INTO employee_profiles (employee_id, department_id, first_name, last_name, email_address) VALUES (103, 2, 'Robert', 'Brown', 'rbrown@org.com');

INSERT INTO project_data (project_id, project_name, owner_id, total_budget) VALUES (1, 'Cloud Migration', 101, 100000.00);
INSERT INTO project_data (project_id, project_name, owner_id, total_budget) VALUES (2, 'AI Initiative', 102, 250000.00);

INSERT INTO project_milestones (milestone_id, project_id, milestone_name) VALUES (1, 1, 'Phase 1 Complete');
INSERT INTO project_milestones (milestone_id, project_id, milestone_name) VALUES (2, 2, 'Research Phase');

INSERT INTO project_tasks (task_id, project_id, task_title, assigned_to) VALUES (1, 1, 'Provision Servers', 101);
INSERT INTO project_tasks (task_id, project_id, task_title, assigned_to) VALUES (2, 2, 'Data Training', 102);

INSERT INTO task_comments (comment_id, task_id, author_id, comment_body) VALUES (1, 1, 101, 'Servers are ready');
INSERT INTO task_comments (comment_id, task_id, author_id, comment_body) VALUES (2, 2, 102, 'Training in progress');

INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_name) VALUES (1, 1, 101, 'Lead Architect');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_name) VALUES (2, 2, 102, 'Data Scientist');