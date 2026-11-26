DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2) DEFAULT 0,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER DEFAULT 1,
    status VARCHAR(50) DEFAULT 'pending',
    due_date DATE
);

GRANT SELECT ON employees, departments, projects, project_members, project_tasks TO data_analyst;
GRANT SELECT, INSERT, UPDATE ON projects, project_tasks TO project_manager;

INSERT INTO employees (first_name, last_name, email, salary) VALUES ('John', 'Doe', 'john.doe@example.com', 75000);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 85000);
INSERT INTO departments (department_name, location, manager_id) VALUES ('Engineering', 'Building A', 1);
INSERT INTO projects (project_name, start_date, budget, department_id) VALUES ('Alpha', '2023-01-01', 500000, 1);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Design Database Schema', 5);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Develop API Endpoints', 4);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Setup CI/CD Pipeline', 3);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Perform Load Testing', 2);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Final Documentation', 1);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Client Presentation', 5);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Security Audit', 4);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Bug Fixes', 3);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Deployment', 2);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Maintenance', 1);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Backup', 5);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Scaling', 4);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Monitoring', 3);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Optimization', 2);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Refactoring', 1);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Integration', 5);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Testing', 4);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Quality Assurance', 3);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Requirements Gathering', 2);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Scope Definition', 1);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Resource Allocation', 5);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Risk Assessment', 4);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Budget Planning', 3);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Schedule Planning', 2);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Communication Plan', 1);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Stakeholder Management', 5);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Quality Control', 4);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Procurement', 3);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Vendor Management', 2);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Legal Compliance', 1);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Regulatory Filing', 5);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Security Training', 4);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Compliance Reporting', 3);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Audit Logging', 2);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Incident Response', 1);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Emergency Protocol', 5);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Disaster Recovery', 4);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Business Continuity', 3);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Change Management', 2);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Training Manuals', 1);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'User Guides', 5);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Support Desk Setup', 4);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Feedback Collection', 3);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Data Migration', 2);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Data Cleansing', 1);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Data Validation', 5);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Data Transformation', 4);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Data Visualization', 3);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Reporting Engine', 2);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Dashboard Creation', 1);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'API Documentation', 5);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Unit Testing', 4);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Integration Testing', 3);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'System Testing', 2);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'User Acceptance Testing', 1);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Beta Testing', 5);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Performance Tuning', 4);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Code Review', 3);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Continuous Integration', 2);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Continuous Deployment', 1);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Version Control', 5);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Branching Strategy', 4);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Release Management', 3);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Environment Setup', 2);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Server Provisioning', 1);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Network Configuration', 5);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Firewall Rules', 4);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Load Balancer', 3);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Database Indexing', 2);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Query Optimization', 1);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Caching Strategy', 5);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Logging Architecture', 4);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Error Handling', 3);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Security Patching', 2);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Dependency Updates', 1);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'License Management', 5);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Asset Tracking', 4);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Inventory Management', 3);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Vendor Procurement', 2);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Invoice Processing', 1);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Contract Review', 5);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'SLA Management', 4);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Vendor Relationship', 3);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Client Communication', 2);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Project Kickoff', 1);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Milestone Review', 5);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Status Reporting', 4);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Change Request Handling', 3);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Scope Baseline', 2);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Schedule Baseline', 1);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Cost Baseline', 5);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Quality Baseline', 4);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Communications Baseline', 3);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Risk Baseline', 2);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Procurement Baseline', 1);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Stakeholder Baseline', 5);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Project Handover', 4);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Lessons Learned', 3);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Closure Meeting', 2);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Final Sign-off', 1);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Archiving', 5);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Post-Project Review', 4);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Resource Release', 3);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Contract Closure', 2);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Financial Closure', 1);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Administrative Closure', 5);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Success Metrics Analysis', 4);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Customer Satisfaction Survey', 3);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Project Final Report', 2);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Thank You Notes', 1);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Team Celebration', 5);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Database Backup', 4);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Repository Cleanup', 3);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Documentation Upload', 2);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Final Cleanup', 1)