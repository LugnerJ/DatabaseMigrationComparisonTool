DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS report_viewer;

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    salary INTEGER,
    joined_date DATE,
    metadata_info TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    description TEXT,
    budget INTEGER,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id)
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER,
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50)
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_app;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_viewer;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (name, code) VALUES ('Finance', 'FIN');
INSERT INTO departments (name, code) VALUES ('Sales', 'SAL');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 85000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 70000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Diana', 'Prince', 'diana@company.com', 3, 110000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Evan', 'Wright', 'evan@company.com', 4, 75000);

INSERT INTO projects (title, description, budget, start_date, manager_id) VALUES ('Cloud Migration', 'Migrate on-prem servers to AWS', 500000, '2023-01-01', 1);
INSERT INTO projects (title, description, budget, start_date, manager_id) VALUES ('Q4 Audit', 'Annual financial audit', 200000, '2023-10-01', 4);
INSERT INTO projects (title, description, budget, start_date, manager_id) VALUES ('Product Launch', 'Marketing campaign for new tool', 150000, '2024-02-15', 2);

INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, status) VALUES (1, 1, 'Analyze legacy data', 1, 'Done');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, status) VALUES (1, 2, 'Setup AWS environment', 1, 'In Progress');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, status) VALUES (2, 4, 'Gather financial statements', 2, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, status) VALUES (3, 5, 'Create promotional assets', 3, 'Pending');

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 4, 'Manager');
INSERT INTO project_members (project_id, employee_id, role) VALUES (3, 5, 'Specialist');

ALTER TABLE employees ADD COLUMN seniority_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN performance_rating NUMERIC(3,2);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE departments ADD COLUMN budget_allocation INTEGER;
ALTER TABLE departments ADD COLUMN head_count_limit INTEGER;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE projects ALTER COLUMN budget SET DEFAULT 0;
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE employees ALTER COLUMN joined_date SET DEFAULT CURRENT_DATE;
ALTER TABLE project_members ALTER COLUMN joined_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN office_location VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN blockers TEXT;
ALTER TABLE employees ADD COLUMN github_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN slack_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN delivery_phase VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_automated BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN office_desk_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE departments ADD COLUMN regional_manager_id INTEGER REFERENCES employees(id);
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER REFERENCES project_tasks(id);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN contract_url TEXT;
ALTER TABLE project_tasks ADD COLUMN review_needed BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN vaccination_status BOOLEAN;
ALTER TABLE projects ADD COLUMN status VARCHAR(50);
ALTER TABLE departments ADD COLUMN timezone VARCHAR(50);
ALTER TABLE employees ADD COLUMN languages_spoken TEXT;
ALTER TABLE projects ADD COLUMN tech_stack TEXT;
ALTER TABLE project_tasks ADD COLUMN effort_estimate_days INTEGER;
ALTER TABLE employees ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN key_stakeholder_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN security_clearance_required BOOLEAN;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE projects ADD COLUMN approval_date DATE;
ALTER TABLE project_tasks ADD COLUMN labels TEXT;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE departments ADD COLUMN primary_contact_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN documentation_link TEXT;
ALTER TABLE project_tasks ADD COLUMN testing_requirements TEXT;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE projects ADD COLUMN sustainability_impact_rating INTEGER;
ALTER TABLE departments ADD COLUMN virtual_meeting_room_url TEXT;
ALTER TABLE employees ADD COLUMN secondary_department_id INTEGER REFERENCES departments(id);
ALTER TABLE projects ADD COLUMN quality_assurance_lead_id INTEGER REFERENCES employees(id);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE employees ADD COLUMN training_completed BOOLEAN;
ALTER TABLE projects ADD COLUMN phase_start_date DATE;
ALTER TABLE departments ADD COLUMN reporting_line_manager_id INTEGER REFERENCES employees(id);
ALTER TABLE employees ADD COLUMN preferred_pronouns VARCHAR(20);
ALTER TABLE projects ADD COLUMN maintenance_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE projects ADD COLUMN client_contact_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN external_facing_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN travel_preferences TEXT;
ALTER TABLE projects ADD COLUMN project_logo_url TEXT;
ALTER TABLE project_tasks ADD COLUMN validation_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN equipment_issued_ids TEXT;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE departments ADD COLUMN slack_channel_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN competitor_analysis_link TEXT;
ALTER TABLE project_tasks ADD COLUMN error_logs TEXT;
ALTER TABLE employees ADD COLUMN performance_review_date DATE;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE departments ADD COLUMN floor_map_link TEXT;
ALTER TABLE employees ADD COLUMN work_from_home_days INTEGER;
ALTER TABLE projects ADD COLUMN retention_policy_years INTEGER;
ALTER TABLE project_tasks ADD COLUMN last_updated_by_user_id INTEGER REFERENCES employees(id)