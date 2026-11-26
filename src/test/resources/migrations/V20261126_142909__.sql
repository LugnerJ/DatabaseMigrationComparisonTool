DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    headcount INT,
    location VARCHAR(255),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INT REFERENCES departments(id),
    hire_date DATE,
    salary INT,
    status VARCHAR(50),
    performance_rating INT,
    years_experience INT,
    is_manager BOOLEAN DEFAULT FALSE,
    office_phone VARCHAR(50)
);

CREATE TABLE project_milestones (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255),
    description TEXT,
    deadline DATE,
    priority INT,
    completion_percentage INT,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    milestone_id INT REFERENCES project_milestones(id),
    task_name VARCHAR(255),
    assigned_to INT REFERENCES employees(id),
    hours_estimated INT,
    hours_actual INT,
    status VARCHAR(50),
    due_date TIMESTAMP,
    created_by VARCHAR(100),
    priority_level VARCHAR(50)
);

CREATE TABLE employee_projects (
    employee_id INT REFERENCES employees(id),
    milestone_id INT REFERENCES project_milestones(id),
    role_description TEXT,
    assignment_date DATE,
    PRIMARY KEY (employee_id, milestone_id)
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON project_milestones TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_projects TO manager_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE employees ADD COLUMN bonus_percentage DECIMAL(5, 2);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN internal_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN project_lead_id INT;

ALTER TABLE project_tasks ADD COLUMN review_comments TEXT;
ALTER TABLE project_tasks ADD COLUMN complexity_score INT;
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN last_modified_by VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN dependencies VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN;

ALTER TABLE departments ADD COLUMN division_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN sector_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN audit_compliance_status BOOLEAN;
ALTER TABLE departments ADD COLUMN fiscal_year_start DATE;
ALTER TABLE departments ADD COLUMN resource_allocation_notes TEXT;
ALTER TABLE departments ADD COLUMN primary_contact_email VARCHAR(255);

ALTER TABLE project_milestones ADD COLUMN phase_name VARCHAR(100);
ALTER TABLE project_milestones ADD COLUMN budget_allocated NUMERIC(15, 2);
ALTER TABLE project_milestones ADD COLUMN risk_assessment_score INT;
ALTER TABLE project_milestones ADD COLUMN stakeholder_list TEXT;
ALTER TABLE project_milestones ADD COLUMN success_criteria TEXT;
ALTER TABLE project_milestones ADD COLUMN project_owner VARCHAR(255);

ALTER TABLE employee_projects ADD COLUMN hours_allocated INT;
ALTER TABLE employee_projects ADD COLUMN access_level VARCHAR(50);
ALTER TABLE employee_projects ADD COLUMN department_access_granted BOOLEAN;

INSERT INTO departments (name, budget, headcount, location) VALUES ('Engineering', 5000000, 50, 'HQ-1');
INSERT INTO departments (name, budget, headcount, location) VALUES ('Marketing', 2000000, 20, 'HQ-2');
INSERT INTO departments (name, budget, headcount, location) VALUES ('Human Resources', 500000, 10, 'HQ-3');
INSERT INTO departments (name, budget, headcount, location) VALUES ('Sales', 3000000, 30, 'HQ-4');
INSERT INTO departments (name, budget, headcount, location) VALUES ('Research', 8000000, 40, 'HQ-5');

INSERT INTO employees (first_name, last_name, email, department_id, salary, status) VALUES ('John', 'Doe', 'jdoe@corp.com', 1, 95000, 'active');
INSERT INTO employees (first_name, last_name, email, department_id, salary, status) VALUES ('Jane', 'Smith', 'jsmith@corp.com', 2, 85000, 'active');
INSERT INTO employees (first_name, last_name, email, department_id, salary, status) VALUES ('Robert', 'Brown', 'rbrown@corp.com', 1, 105000, 'active');
INSERT INTO employees (first_name, last_name, email, department_id, salary, status) VALUES ('Emily', 'Davis', 'edavis@corp.com', 3, 75000, 'active');

INSERT INTO project_milestones (name, description, deadline, priority) VALUES ('Alpha Phase', 'Initial prototype design', '2024-12-31', 1);
INSERT INTO project_milestones (name, description, deadline, priority) VALUES ('Beta Phase', 'User testing and feedback', '2025-06-30', 2);
INSERT INTO project_milestones (name, description, deadline, priority) VALUES ('Production Launch', 'Final deployment', '2025-12-31', 1);

INSERT INTO project_tasks (task_name, milestone_id, assigned_to, status, priority_level) VALUES ('Setup Server', 1, 1, 'in-progress', 'high');
INSERT INTO project_tasks (task_name, milestone_id, assigned_to, status, priority_level) VALUES ('Design UI', 1, 2, 'pending', 'medium');
INSERT INTO project_tasks (task_name, milestone_id, assigned_to, status, priority_level) VALUES ('Database Schema', 1, 3, 'in-progress', 'high');

INSERT INTO employee_projects (employee_id, milestone_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO employee_projects (employee_id, milestone_id, role_description) VALUES (3, 1, 'Senior Developer');
INSERT INTO employee_projects (employee_id, milestone_id, role_description) VALUES (2, 2, 'UX Specialist');