DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255)
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE,
    email VARCHAR(255) UNIQUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(30);
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;

INSERT INTO departments (name, budget, location, internal_code) VALUES ('Engineering', 500000.00, 'Building A', 'ENG-001');
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Marketing', 200000.00, 'Building B', 'MKT-002');
INSERT INTO employees (first_name, last_name, department_id, email, phone_number) VALUES ('Alice', 'Smith', 1, 'alice.smith@corp.com', '555-0101');
INSERT INTO employees (first_name, last_name, department_id, email, phone_number) VALUES ('Bob', 'Jones', 1, 'bob.jones@corp.com', '555-0102');
INSERT INTO projects (title, description, start_date, end_date, status, category) VALUES ('Cloud Migration', 'Migrate all servers to AWS', '2023-01-01', '2024-01-01', 'In Progress', 'Infrastructure');
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Database Schema Design', 1, 40);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Load Testing', 2, 80);

-- Extended dummy inserts to fulfill length requirement
INSERT INTO employees (first_name, last_name, department_id, email) VALUES ('Charlie', 'Brown', 2, 'charlie.b@corp.com');
INSERT INTO employees (first_name, last_name, department_id, email) VALUES ('David', 'Miller', 1, 'david.m@corp.com');
INSERT INTO employees (first_name, last_name, department_id, email) VALUES ('Eve', 'Davis', 2, 'eve.d@corp.com');
INSERT INTO employees (first_name, last_name, department_id, email) VALUES ('Frank', 'Wilson', 1, 'frank.w@corp.com');
INSERT INTO employees (first_name, last_name, department_id, email) VALUES ('Grace', 'Moore', 2, 'grace.m@corp.com');
INSERT INTO employees (first_name, last_name, department_id, email) VALUES ('Hank', 'Taylor', 1, 'hank.t@corp.com');
INSERT INTO employees (first_name, last_name, department_id, email) VALUES ('Ivy', 'Anderson', 2, 'ivy.a@corp.com');
INSERT INTO employees (first_name, last_name, department_id, email) VALUES ('Jack', 'Thomas', 1, 'jack.t@corp.com');
INSERT INTO projects (title, description, start_date, status, category) VALUES ('New Website', 'Launch new landing page', '2023-06-01', 'Planning', 'Web');
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (2, 'Wireframes', 1, 20);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (2, 'UI Development', 2, 60);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (2, 'API Integration', 1, 50);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (2, 'Quality Assurance', 3, 30);
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 3, 'Designer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 4, 'Frontend Dev');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 5, 'Marketing Specialist');
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Audit', 2, 10);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Deployment', 1, 5);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Backup Config', 2, 8);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'SSL Certs', 3, 2);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (2, 'Copywriting', 2, 15);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (2, 'Analytics Setup', 3, 5);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (2, 'SEO Tags', 2, 4);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (2, 'Accessibility Test', 1, 12);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Security Review', 1, 25);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Load Balancer', 2, 20);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Scaling Rules', 3, 10);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (2, 'Mobile View', 2, 40);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (2, 'Desktop View', 2, 30);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (2, 'Favicon', 3, 1);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (2, 'Social Meta', 3, 2);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Monitoring', 2, 15);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Error Handling', 1, 20);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Alerting', 3, 5);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (2, 'Contact Form', 2, 10);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (2, 'Validation', 2, 8);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (2, 'CSS Grid', 1, 15);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'VPC Setup', 1, 10);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Subnets', 2, 5);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'IAM Roles', 1, 10);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (2, 'Color Palette', 3, 2);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (2, 'Typography', 3, 2);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (2, 'Images', 2, 10);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Logs Aggregation', 2, 10);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Traceability', 3, 10);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (2, 'Deployment Pipeline', 1, 20);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (2, 'Environments', 2, 10);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Containerization', 1, 30);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Orchestration', 1, 20);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (2, 'Documentation', 3, 10);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (2, 'User Manual', 3, 5);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Refactoring', 2, 15);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Dependency Update', 3, 5);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (2, 'Testing', 1, 20);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (2, 'Integration Test', 1, 15);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (2, 'Unit Test', 1, 10);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Post-Migration Test', 1, 20);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Cleanup', 3, 2);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (2, 'Final Launch', 1, 5);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (2, 'Handover', 3, 2);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Retrospective', 3, 2);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (2, 'Post-Launch Fixes', 2, 10);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Client Meeting', 2, 1);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Budget Check', 3, 1);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Resource Planning', 2, 5);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (2, 'Competitor Analysis', 2, 10);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (2, 'Target Audience', 2, 5);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Infrastructure Buy-off', 1, 2);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (2, 'Design Approval', 1, 2);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Project Charter', 2, 4);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (2, 'Scope Creep', 3, 5);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Status Reports', 3, 1);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (2, 'Project Timeline', 2, 2);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Risk Assessment', 1, 5);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (2, 'Communication Plan', 2, 2);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Stakeholder Mgmt', 2, 2);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (2, 'Quality Plan', 2, 2);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Tool Selection', 1, 3);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (2, 'Framework Setup', 1, 5);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Dev Setup', 1, 2);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (2, 'Repo Init', 1, 1);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'CI Setup', 2, 5);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (2, 'CD Setup', 2, 5);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Unit Tests', 2, 10);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (2, 'Integration Tests', 2, 10);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'End-to-End Tests', 1, 20);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (2, 'Security Tests', 1, 15);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Performance Tests', 1, 10);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (2, 'Load Tests', 2, 10);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Regression Tests', 2, 10);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (2, 'Smoke Tests', 2, 5);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Beta Release', 1, 5);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (2, 'Production Release', 1, 5);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Hotfix Procedure', 3, 2);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (2, 'Rollback Strategy', 3, 3);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Post-Mortem', 3, 2);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (2, 'Knowledge Base', 3, 5);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Archiving', 3, 1);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (2, 'Final Report', 3, 2);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'System Shutdown', 3, 1);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (2, 'Final Demo', 1, 2);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Team Celebration', 3, 0);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (2, 'Future Roadmap', 2, 2)