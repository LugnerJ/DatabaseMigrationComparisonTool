DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS employee_skills;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS skills;
DROP USER IF EXISTS hr_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE skills (
    skill_id SERIAL PRIMARY KEY,
    skill_name VARCHAR(100) UNIQUE NOT NULL,
    category VARCHAR(100)
);

CREATE TABLE employee_skills (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    skill_id INTEGER REFERENCES skills(skill_id),
    proficiency_level INTEGER
);

CREATE TABLE employee_performance (
    performance_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    review_date DATE,
    rating INTEGER,
    comments TEXT
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    hours_allocated INTEGER
);

CREATE USER hr_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO hr_manager;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON employee_performance TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'London', 250000.00);
INSERT INTO projects (project_name, priority) VALUES ('Cloud Migration', 1);
INSERT INTO projects (project_name, priority) VALUES ('AI Integration', 2);
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) 
VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 95000, 'Senior Developer');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) 
VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 2, 85000, 'Marketing Lead');
INSERT INTO skills (skill_name, category) VALUES ('PostgreSQL', 'Database');
INSERT INTO skills (skill_name, category) VALUES ('Python', 'Programming');
INSERT INTO employee_skills (employee_id, skill_id, proficiency_level) VALUES (1, 1, 5);
INSERT INTO employee_skills (employee_id, skill_id, proficiency_level) VALUES (1, 2, 4);
INSERT INTO employee_performance (employee_id, review_date, rating, comments) VALUES (1, '2023-12-01', 5, 'Excellent performance');
INSERT INTO project_assignments (project_id, employee_id, role, hours_allocated) VALUES (1, 1, 'Lead', 40);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN manager_id INTEGER;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN budget_total NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN department_id INTEGER;
ALTER TABLE projects ADD COLUMN created_by_user VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE skills ADD COLUMN description TEXT;
ALTER TABLE skills ADD COLUMN certification_required BOOLEAN DEFAULT FALSE;
ALTER TABLE skills ADD COLUMN version_major INTEGER;
ALTER TABLE skills ADD COLUMN version_minor INTEGER;
ALTER TABLE skills ADD COLUMN language_code VARCHAR(10);
ALTER TABLE skills ADD COLUMN created_by VARCHAR(100);
ALTER TABLE skills ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE skills ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE skills ADD COLUMN is_deprecated BOOLEAN DEFAULT FALSE;
ALTER TABLE skills ADD COLUMN industry_standard VARCHAR(100);
ALTER TABLE departments ADD COLUMN head_of_department VARCHAR(255);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN contact_extension VARCHAR(10);
ALTER TABLE departments ADD COLUMN fiscal_year_start DATE;
ALTER TABLE departments ADD COLUMN is_international BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN country_code VARCHAR(5);
ALTER TABLE departments ADD COLUMN mailing_address TEXT;
ALTER TABLE departments ADD COLUMN audit_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN priority_level INTEGER;
ALTER TABLE employee_performance ADD COLUMN reviewer_id INTEGER;
ALTER TABLE employee_performance ADD COLUMN self_assessment_rating INTEGER;
ALTER TABLE employee_performance ADD COLUMN goal_alignment_score INTEGER;
ALTER TABLE employee_performance ADD COLUMN peer_feedback_score INTEGER;
ALTER TABLE employee_performance ADD COLUMN training_recommendation TEXT;
ALTER TABLE employee_performance ADD COLUMN bonus_percentage NUMERIC(5, 2);
ALTER TABLE employee_performance ADD COLUMN next_review_date DATE;
ALTER TABLE employee_performance ADD COLUMN is_finalized BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_performance ADD COLUMN hr_notes TEXT;
ALTER TABLE employee_performance ADD COLUMN version_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE project_assignments ADD COLUMN billable_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN cost_center_code VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN project_lead_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN approval_status VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN comments TEXT;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN resource_type VARCHAR(50);
ALTER TABLE employee_skills ADD COLUMN certification_date DATE;
ALTER TABLE employee_skills ADD COLUMN expiry_date DATE;
ALTER TABLE employee_skills ADD COLUMN verified_by VARCHAR(100);
ALTER TABLE employee_skills ADD COLUMN training_hours INTEGER;
ALTER TABLE employee_skills ADD COLUMN provider_name VARCHAR(255);
ALTER TABLE employee_skills ADD COLUMN is_active_skill BOOLEAN DEFAULT TRUE;
ALTER TABLE employee_skills ADD COLUMN project_usage_count INTEGER;
ALTER TABLE employee_skills ADD COLUMN primary_skill BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_skills ADD COLUMN evaluation_notes TEXT;
ALTER TABLE employee_skills ADD COLUMN level_description TEXT;