DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS app_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2)
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    hire_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE employee_profiles (
    employee_id INTEGER PRIMARY KEY REFERENCES employees(id),
    bio TEXT,
    address_line1 VARCHAR(255),
    city VARCHAR(100),
    zip_code VARCHAR(20),
    emergency_contact_name VARCHAR(200)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id),
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(50),
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP
);

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

INSERT INTO departments (name, code, budget) VALUES ('Engineering', 'ENG', 500000.00);
INSERT INTO departments (name, code, budget) VALUES ('Human Resources', 'HR', 150000.00);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('John', 'Doe', 'john.doe@corp.com', 1);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 2);
INSERT INTO projects (title, start_date, department_id) VALUES ('Cloud Migration', '2023-01-01', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Setup AWS', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Database Schema', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Load Testing', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'API Documentation', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Security Review', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'CI/CD Pipeline', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Monitoring Setup', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'User Auth', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Frontend UI', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Backend Logic', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'External Audit', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'User Training', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Go Live', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Post-Launch Support', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Bug Fixes', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Documentation Review', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Performance Tuning', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Scaling Infrastructure', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Backup Strategy', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Disaster Recovery', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Encryption Implementation', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Key Management', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Network Isolation', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Access Controls', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Compliance Check', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Stakeholder Briefing', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Project Sign-off', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Lessons Learned', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Final Report', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Vendor Handover', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'License Renewal', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Hardware Refresh', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Software Patching', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Upgrade Planning', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Capacity Analysis', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Cost Optimization', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Cloud Cost Analysis', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Service Level Agreement', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Vendor Management', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Client Feedback', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Survey Analysis', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Roadmap Update', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Strategy Review', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Competitor Analysis', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Market Research', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Product Positioning', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Feature Prioritization', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Release Schedule', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Deployment Strategy', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Rollback Plan', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Hotfix Procedure', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Communication Plan', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Change Management', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Risk Assessment', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Mitigation Plan', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Incident Response', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Continuous Monitoring', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Health Checks', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Logging Aggregation', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Alerting Config', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Incident Root Cause', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Post-Mortem Meeting', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Process Improvement', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Knowledge Base Update', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Team Training', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Skill Matrix Update', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Staff Recruitment', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Onboarding Process', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Mentorship Program', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Performance Review', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Goal Setting', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Employee Engagement', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Work-Life Balance', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Conflict Resolution', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Policy Updates', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Internal Communication', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Town Hall Meeting', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Newsletter Publishing', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Internal Portal Update', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Budget Forecasting', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Expense Tracking', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Vendor Invoicing', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Contract Review', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Asset Management', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Inventory Audit', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Procurement Process', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Compliance Reporting', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Internal Audit', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'External Audit Prep', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Regulatory Filing', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Privacy Impact Assessment', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Data Retention Policy', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Archive Strategy', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Legal Review', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Final Archiving', 3);