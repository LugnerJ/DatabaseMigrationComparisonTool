DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS junior_dev;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    location_code INT,
    is_active BOOLEAN DEFAULT TRUE,
    description TEXT
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INT REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INT,
    job_title VARCHAR(100),
    manager_id INT REFERENCES employees(id),
    status VARCHAR(50)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority INT,
    department_id INT REFERENCES departments(id),
    manager_id INT REFERENCES employees(id),
    budget_allocated INT,
    is_billable BOOLEAN,
    client_name VARCHAR(255)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    task_name VARCHAR(255),
    assigned_to INT REFERENCES employees(id),
    due_date DATE,
    status VARCHAR(50),
    estimated_hours INT,
    actual_hours INT,
    difficulty_score INT,
    category VARCHAR(100)
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(id),
    author_id INT REFERENCES employees(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_public BOOLEAN
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    employee_id INT REFERENCES employees(id),
    role_name VARCHAR(100),
    assignment_start DATE,
    allocation_percentage INT,
    is_lead BOOLEAN
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT ON task_comments TO project_manager;
GRANT SELECT ON departments TO junior_dev;
GRANT SELECT ON employees TO junior_dev;
GRANT SELECT ON projects TO junior_dev;
GRANT SELECT, UPDATE(actual_hours, status) ON project_tasks TO junior_dev;
GRANT INSERT ON task_comments TO junior_dev;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN region_id INT;
ALTER TABLE departments ADD COLUMN head_count_limit INT;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE departments ADD COLUMN annual_review_month INT;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE projects ADD COLUMN project_phase VARCHAR(50);
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN sprint_number INT;
ALTER TABLE project_tasks ADD COLUMN block_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN peer_review_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN version_tag VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN;
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN;
ALTER TABLE task_comments ADD COLUMN sensitivity_level INT;
ALTER TABLE task_comments ADD COLUMN version_reference INT;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN skill_level_required INT;
ALTER TABLE project_assignments ADD COLUMN performance_rating INT;
ALTER TABLE project_assignments ADD COLUMN bonus_eligibility BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN contract_reference_number VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN security_clearance_level INT;

INSERT INTO departments (name, budget, internal_code, region_id, head_count_limit, is_remote_friendly, annual_review_month) 
VALUES ('Engineering', 5000000, 'ENG-001', 1, 50, TRUE, 12);
INSERT INTO departments (name, budget, internal_code, region_id, head_count_limit, is_remote_friendly, annual_review_month) 
VALUES ('Marketing', 2000000, 'MKT-001', 2, 20, FALSE, 6);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title, status) 
VALUES (1, 'John', 'Doe', 'j.doe@company.com', '2020-01-01', 95000, 'Senior Engineer', 'Active');
INSERT INTO projects (title, start_date, end_date, priority, department_id, project_phase, methodology, risk_level) 
VALUES ('Cloud Migration', '2023-01-01', '2024-12-31', 1, 1, 'In Progress', 'Agile', 'Low');
INSERT INTO project_tasks (project_id, task_name, due_date, status, estimated_hours, actual_hours, difficulty_score, category) 
VALUES (1, 'Setup Kubernetes Cluster', '2023-03-01', 'Done', 40, 45, 8, 'Infrastructure');