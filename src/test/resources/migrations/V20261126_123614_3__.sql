DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS organizations;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE organizations (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    industry VARCHAR(100),
    established_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    tax_identifier VARCHAR(50),
    headquarters_address TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(id),
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    manager_email VARCHAR(255),
    floor_number INTEGER,
    office_code VARCHAR(10)
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    emergency_contact VARCHAR(255),
    is_full_time BOOLEAN
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget_allocated NUMERIC(15, 2),
    priority_level VARCHAR(20),
    status VARCHAR(50),
    completion_percentage INTEGER
);
CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description TEXT,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255),
    description TEXT,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    assigned_to_employee_id INTEGER REFERENCES employees(id)
);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO application_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_user;
INSERT INTO organizations (name, industry, established_date) VALUES ('Global Tech Solutions', 'Technology', '2010-01-01');
INSERT INTO departments (org_id, name, budget) VALUES (1, 'Engineering', 500000);
INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-05-15', 85000);
INSERT INTO projects (name, description, status) VALUES ('Cloud Migration', 'Migrating legacy apps to AWS', 'In Progress');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Initial Analysis', 40);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Architecture Design', 80);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Network Setup', 20);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Security Audit', 30);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Database Migration', 120);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'API Integration', 90);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Testing Phase', 60);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Deployment', 50);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Post-launch Support', 100);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Documentation', 25);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'User Training', 35);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Optimization', 45);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Compliance Review', 20);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Client Reporting', 15);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Performance Monitoring', 55);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Scaling Infrastructure', 70);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Disaster Recovery Plan', 40);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Access Management', 30);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Log Configuration', 20);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Backup Setup', 25);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Capacity Planning', 35);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Resource Tagging', 10);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Cost Analysis', 20);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Security Hardening', 50);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Patch Management', 15);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Code Review', 40);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Merge Strategy', 10);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Branching Workflow', 10);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Continuous Integration', 60);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Continuous Deployment', 60);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Automated Testing', 80);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Regression Testing', 50);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Unit Testing', 40);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Integration Testing', 40);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'UAT Coordination', 30);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Issue Triage', 20);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Stakeholder Briefing', 10);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Final Review', 20);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Close Out', 10);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Handover', 20);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Archiving', 5);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Audit Trails', 15);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Cleanup', 10);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Final Invoice', 5);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Project Sign-off', 5);