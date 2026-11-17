DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location_code INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    code VARCHAR(20)
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INT,
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary_grade INT,
    emergency_contact VARCHAR(255),
    home_address TEXT,
    national_id VARCHAR(50),
    office_room VARCHAR(10),
    phone_extension VARCHAR(10),
    blood_type VARCHAR(5),
    health_insurance_id VARCHAR(50)
);

CREATE TABLE employee_profiles (
    employee_id INT PRIMARY KEY REFERENCES employees(id),
    bio TEXT,
    linkedin_url VARCHAR(500),
    github_handle VARCHAR(255),
    technical_skills TEXT[],
    certification_list TEXT,
    last_performance_score INT,
    office_location VARCHAR(255)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    total_budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'Pending',
    priority_level INT,
    client_name VARCHAR(255),
    audit_trail_id UUID,
    manager_id INT,
    tags TEXT,
    archive_flag BOOLEAN DEFAULT FALSE,
    version_number INT DEFAULT 1
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    task_name VARCHAR(255),
    assigned_to INT REFERENCES employees(id),
    due_date TIMESTAMP,
    completion_percentage INT,
    notes TEXT,
    complexity_score INT DEFAULT 1
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(id),
    author_id INT REFERENCES employees(id),
    body TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_internal BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    employee_id INT REFERENCES employees(id),
    project_id INT REFERENCES projects(id),
    assignment_date DATE DEFAULT CURRENT_DATE,
    role_description VARCHAR(255),
    is_lead BOOLEAN,
    PRIMARY KEY (employee_id, project_id)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_user;

INSERT INTO departments (name, budget, location_code, code) VALUES ('Engineering', 550000.00, 101, 'ENG');
INSERT INTO departments (name, budget, location_code, code) VALUES ('Sales', 200000.00, 202, 'SLS');
INSERT INTO departments (name, budget, location_code, code) VALUES ('Human Resources', 100000.00, 303, 'HR');
INSERT INTO departments (name, budget, location_code, code) VALUES ('Marketing', 150000.00, 404, 'MKT');
INSERT INTO departments (name, budget, location_code, code) VALUES ('Legal', 80000.00, 505, 'LEG');

INSERT INTO employees (full_name, email, hire_date, salary_grade, phone_extension, blood_type) VALUES ('John Doe', 'john.doe@corp.com', '2023-01-15', 6, '1001', 'O+');
INSERT INTO employees (full_name, email, hire_date, salary_grade, phone_extension, blood_type) VALUES ('Jane Smith', 'jane.smith@corp.com', '2023-02-20', 6, '1002', 'A-');
INSERT INTO employees (full_name, email, hire_date, salary_grade, phone_extension, blood_type) VALUES ('Alice Brown', 'alice.brown@corp.com', '2023-03-10', 4, '1003', 'B+');
INSERT INTO employees (full_name, email, hire_date, salary_grade, phone_extension, blood_type) VALUES ('Bob White', 'bob.white@corp.com', '2023-04-05', 7, '1004', 'AB+');
INSERT INTO employees (full_name, email, hire_date, salary_grade, phone_extension, blood_type) VALUES ('Charlie Green', 'charlie.green@corp.com', '2023-05-12', 3, '1005', 'O-');
INSERT INTO employees (full_name, email, hire_date, salary_grade) VALUES ('David Black', 'david.black@corp.com', '2023-06-01', 5);
INSERT INTO employees (full_name, email, hire_date, salary_grade) VALUES ('Eve Gray', 'eve.gray@corp.com', '2023-07-15', 8);
INSERT INTO employees (full_name, email, hire_date, salary_grade) VALUES ('Frank Gold', 'frank.gold@corp.com', '2023-08-20', 4);

INSERT INTO employee_profiles (employee_id, technical_skills) VALUES (1, ARRAY['PostgreSQL', 'Python', 'Docker']);
INSERT INTO employee_profiles (employee_id, technical_skills) VALUES (2, ARRAY['Java', 'Kubernetes']);

INSERT INTO projects (project_name, total_budget, status, priority_level, client_name) VALUES ('Database Migration', 15000.00, 'Completed', 1, 'Acme Corp');
INSERT INTO projects (project_name, total_budget, status, priority_level, client_name) VALUES ('Cloud Transition', 25000.00, 'Planned', 2, 'Globex');
INSERT INTO projects (project_name, total_budget, status, priority_level, client_name) VALUES ('Mobile App Redesign', 50000.00, 'Draft', 3, 'Soylent Corp');
INSERT INTO projects (project_name, total_budget, status, priority_level) VALUES ('Security Audit', 12000.00, 'Planned', 1);
INSERT INTO projects (project_name, total_budget, status, priority_level) VALUES ('Training Program', 5000.00, 'Active', 2);

INSERT INTO project_tasks (project_id, task_name, complexity_score, completion_percentage) VALUES (1, 'Schema Design', 8, 50);
INSERT INTO project_tasks (project_id, task_name, complexity_score, completion_percentage) VALUES (1, 'Query Optimization', 9, 50);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (2, 'Infrastructure Setup', 7);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (2, 'Load Testing', 5);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (3, 'UI Wireframes', 6);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (3, 'API Integration', 8);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (4, 'Initial Assessment', 4);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (4, 'Compliance Check', 9);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (5, 'Team Workshop', 3);

INSERT INTO task_comments (task_id, author_id, body, is_internal) VALUES (1, 1, 'Initial phase started.', TRUE);
INSERT INTO task_comments (task_id, author_id, body) VALUES (1, 2, 'Need to review indexing strategy.');
INSERT INTO task_comments (task_id, author_id, body) VALUES (3, 2, 'Starting wireframes soon.');
INSERT INTO task_comments (task_id, author_id, body) VALUES (4, 1, 'Waiting for hardware.');
INSERT INTO task_comments (task_id, author_id, body) VALUES (5, 3, 'API documentation is ready.');

INSERT INTO project_assignments (employee_id, project_id, role_description, is_lead) VALUES (1, 1, 'Technical Lead', TRUE);
INSERT INTO project_assignments (employee_id, project_id, role_description, is_lead) VALUES (2, 1, 'Developer', FALSE);
INSERT INTO project_assignments (employee_id, project_id, role_description, is_lead) VALUES (3, 2, 'System Architect', TRUE);
INSERT INTO project_assignments (employee_id, project_id, role_description, is_lead) VALUES (4, 2, 'Security Analyst', FALSE);
INSERT INTO project_assignments (employee_id, project_id, role_description, is_lead) VALUES (5, 3, 'UX Designer', FALSE)