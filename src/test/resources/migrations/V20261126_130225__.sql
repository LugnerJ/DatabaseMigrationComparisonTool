DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS employee_skills;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS read_only_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    hire_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE employee_skills (
    skill_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    skill_name VARCHAR(100),
    proficiency_level INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description TEXT,
    hours_allocated INTEGER
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    operation_type VARCHAR(50),
    performed_by VARCHAR(100),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_skills TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_user;
GRANT SELECT, INSERT ON audit_logs TO application_user;

GRANT SELECT ON departments TO read_only_user;
GRANT SELECT ON employees TO read_only_user;
GRANT SELECT ON projects TO read_only_user;
GRANT SELECT ON employee_skills TO read_only_user;
GRANT SELECT ON project_assignments TO read_only_user;

INSERT INTO departments (department_id, department_name, location, budget) VALUES (1, 'Engineering', 'Building A', 5000000);
INSERT INTO departments (department_id, department_name, location, budget) VALUES (2, 'HR', 'Building B', 1000000);
INSERT INTO departments (department_id, department_name, location, budget) VALUES (3, 'Marketing', 'Building C', 2000000);
INSERT INTO departments (department_id, department_name, location, budget) VALUES (4, 'Sales', 'Building D', 1500000);
INSERT INTO departments (department_id, department_name, location, budget) VALUES (5, 'Legal', 'Building E', 800000);

INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary, job_title) VALUES (101, 'Alice', 'Smith', 'alice.smith@corp.com', 1, 95000, 'Senior Engineer');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary, job_title) VALUES (102, 'Bob', 'Jones', 'bob.jones@corp.com', 1, 85000, 'DevOps Engineer');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary, job_title) VALUES (103, 'Charlie', 'Brown', 'charlie.brown@corp.com', 2, 70000, 'HR Manager');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary, job_title) VALUES (104, 'David', 'Davis', 'david.davis@corp.com', 3, 75000, 'SEO Specialist');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary, job_title) VALUES (105, 'Eve', 'White', 'eve.white@corp.com', 4, 80000, 'Sales Lead');

INSERT INTO projects (project_id, project_name, start_date, priority_level, manager_id) VALUES (501, 'Cloud Migration', '2023-01-01', 1, 101);
INSERT INTO projects (project_id, project_name, start_date, priority_level, manager_id) VALUES (502, 'Internal Portal', '2023-02-15', 2, 102);
INSERT INTO projects (project_id, project_name, start_date, priority_level, manager_id) VALUES (503, 'Global Expansion', '2023-03-10', 1, 105);

INSERT INTO employee_skills (skill_id, employee_id, skill_name, proficiency_level) VALUES (1001, 101, 'Java', 5);
INSERT INTO employee_skills (skill_id, employee_id, skill_name, proficiency_level) VALUES (1002, 101, 'Python', 4);
INSERT INTO employee_skills (skill_id, employee_id, skill_name, proficiency_level) VALUES (1003, 102, 'Docker', 5);
INSERT INTO employee_skills (skill_id, employee_id, skill_name, proficiency_level) VALUES (1004, 104, 'Google Analytics', 4);

INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, hours_allocated) VALUES (9001, 501, 101, 'Lead Architect', 40);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, hours_allocated) VALUES (9002, 501, 102, 'Infrastructure Setup', 30);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, hours_allocated) VALUES (9003, 503, 105, 'Project Owner', 20);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE projects ADD COLUMN status VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employee_skills ADD COLUMN cert_expiry DATE;
ALTER TABLE project_assignments ADD COLUMN is_remote BOOLEAN;
ALTER TABLE departments ALTER COLUMN department_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE audit_logs ALTER COLUMN log_id SET DEFAULT nextval('audit_logs_log_id_seq');
ALTER TABLE project_assignments RENAME COLUMN role_description TO assignment_role;
ALTER TABLE employees RENAME TO staff_members;
ALTER TABLE staff_members RENAME TO employees;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate INTEGER;
ALTER TABLE projects ADD COLUMN stakeholder_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN regional_manager_id INTEGER;
ALTER TABLE departments ADD COLUMN hq_phone VARCHAR(20);
ALTER TABLE employee_skills ADD COLUMN certification_body VARCHAR(100);
ALTER TABLE employee_skills ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN milestone_date DATE;
ALTER TABLE project_assignments ADD COLUMN completion_percentage INTEGER;
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN github_username VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_tags TEXT;
ALTER TABLE projects ADD COLUMN project_description TEXT;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE employee_skills ADD COLUMN notes TEXT;
ALTER TABLE employee_skills ADD COLUMN trainer_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN daily_standup_time TIME;
ALTER TABLE project_assignments ADD COLUMN project_notes TEXT;
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(50);
ALTER TABLE projects ADD COLUMN downtime_expected BOOLEAN;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN cleaning_crew_id INTEGER;
ALTER TABLE employee_skills ADD COLUMN testing_score INTEGER;
ALTER TABLE employee_skills ADD COLUMN practice_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN sign_off_date TIMESTAMP;