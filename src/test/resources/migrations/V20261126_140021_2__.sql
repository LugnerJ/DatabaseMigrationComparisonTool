DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    salary INTEGER,
    hire_date DATE DEFAULT CURRENT_DATE,
    rank_level INTEGER DEFAULT 1
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    budget INTEGER,
    manager_id INTEGER REFERENCES employees(id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(500) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 3,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 105000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', 2, 85000);

INSERT INTO projects (title, budget, manager_id, status) VALUES ('Cloud Migration', 500000, 2, 'active');
INSERT INTO projects (title, budget, manager_id, status) VALUES ('Website Redesign', 150000, 3, 'planned');

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Project Lead');

INSERT INTO project_tasks (project_id, task_name, description, priority) VALUES (1, 'Setup Environment', 'Configure AWS VPC and Subnets', 1);
INSERT INTO project_tasks (project_id, task_name, description, priority) VALUES (1, 'Database Migration', 'Migrate production data to PostgreSQL 16', 1);
INSERT INTO project_tasks (project_id, task_name, description, priority) VALUES (2, 'Design Mockups', 'Create UI/UX designs for landing page', 2);

INSERT INTO project_tasks (project_id, task_name, description, priority) VALUES (1, 'Testing Phase', 'Run smoke tests on environment', 3);
INSERT INTO project_tasks (project_id, task_name, description, priority) VALUES (1, 'Documentation', 'Write technical architecture docs', 4);
INSERT INTO project_tasks (project_id, task_name, description, priority) VALUES (2, 'SEO Audit', 'Analyze website keywords', 3);

INSERT INTO project_tasks (project_id, task_name, description, priority) VALUES (1, 'Deployment', 'Deploy to production environment', 1);
INSERT INTO project_tasks (project_id, task_name, description, priority) VALUES (2, 'Content Creation', 'Draft marketing materials', 2);

INSERT INTO project_tasks (project_id, task_name, description, priority) VALUES (1, 'Cleanup', 'Remove temporary staging resources', 5);
INSERT INTO project_tasks (project_id, task_name, description, priority) VALUES (2, 'Review', 'Client feedback review session', 2);

INSERT INTO project_tasks (project_id, task_name, description, priority) VALUES (1, 'Post-Launch Monitor', 'Monitor logs for 48 hours', 2);
INSERT INTO project_tasks (project_id, task_name, description, priority) VALUES (2, 'Frontend Build', 'Build React application', 1);

INSERT INTO project_tasks (project_id, task_name, description, priority) VALUES (1, 'User Training', 'Train team on new workflow', 4);
INSERT INTO project_tasks (project_id, task_name, description, priority) VALUES (2, 'Backend Integration', 'Connect API endpoints', 1);

INSERT INTO project_tasks (project_id, task_name, description, priority) VALUES (1, 'Final Sign-off', 'Obtain stakeholder approval', 1);
INSERT INTO project_tasks (project_id, task_name, description, priority) VALUES (2, 'Launch Preparation', 'Setup social media integration', 3);

INSERT INTO project_tasks (project_id, task_name, description, priority) VALUES (1, 'Security Scan', 'Conduct penetration test', 1);
INSERT INTO project_tasks (project_id, task_name, description, priority) VALUES (2, 'Performance Test', 'Check page load times', 2);

INSERT INTO project_tasks (project_id, task_name, description, priority) VALUES (1, 'Data Validation', 'Verify records after move', 3);
INSERT INTO project_tasks (project_id, task_name, description, priority) VALUES (2, 'Hosting Setup', 'Configure CDN', 2);

INSERT INTO project_tasks (project_id, task_name, description, priority) VALUES (1, 'Patch Management', 'Apply OS updates', 4);
INSERT INTO project_tasks (project_id, task_name, description, priority) VALUES (2, 'Browser Compatibility', 'Test on mobile and desktop', 3);

INSERT INTO project_tasks (project_id, task_name, description, priority) VALUES (1, 'Load Testing', 'Simulate heavy traffic', 2);
INSERT INTO project_tasks (project_id, task_name, description, priority) VALUES (2, 'Analytics Setup', 'Configure Google Tag Manager', 3);

INSERT INTO project_tasks (project_id, task_name, description, priority) VALUES (1, 'Final Report', 'Summarize project metrics', 5);
INSERT INTO project_tasks (project_id, task_name, description, priority) VALUES (2, 'Campaign Setup', 'Prepare email templates', 2);

INSERT INTO project_tasks (project_id, task_name, description, priority) VALUES (1, 'Vendor Sync', 'Coordinate with AWS support', 3);
INSERT INTO project_tasks (project_id, task_name, description, priority) VALUES (2, 'A/B Testing', 'Set up variant testing', 4);

INSERT INTO project_tasks (project_id, task_name, description, priority) VALUES (1, 'Compliance Check', 'GDPR/CCPA verification', 1);
INSERT INTO project_tasks (project_id, task_name, description, priority) VALUES (2, 'Form Validation', 'Validate inputs on client side', 2);

INSERT INTO project_tasks (project_id, task_name, description, priority) VALUES (1, 'Backup Verification', 'Test restore procedure', 1);
INSERT INTO project_tasks (project_id, task_name, description, priority) VALUES (2, 'Image Optimization', 'Compress assets for speed', 3);

INSERT INTO project_tasks (project_id, task_name, description, priority) VALUES (1, 'Hardware Review', 'Ensure capacity planning', 4);
INSERT INTO project_tasks (project_id, task_name, description, priority) VALUES (2, 'Accessibility Scan', 'Check WCAG compliance', 2);

INSERT INTO project_tasks (project_id, task_name, description, priority) VALUES (1, 'Logging Setup', 'Configure ELK stack', 2);
INSERT INTO project_tasks (project_id, task_name, description, priority) VALUES (2, 'Translation Prep', 'Identify strings for i18n', 4);

INSERT INTO project_tasks (project_id, task_name, description, priority) VALUES (1, 'Alerting Config', 'Setup PagerDuty integration', 3);
INSERT INTO project_tasks (project_id, task_name, description, priority) VALUES (2, 'Copywriting', 'Finalize website text', 2);

INSERT INTO project_tasks (project_id, task_name, description, priority) VALUES (1, 'Firewall Policy', 'Update security group rules', 1);
INSERT INTO project_tasks (project_id, task_name, description, priority) VALUES (2, 'Legal Approval', 'Review terms and privacy policy', 1);

INSERT INTO project_tasks (project_id, task_name, description, priority) VALUES (1, 'SSL Renewal', 'Verify certificate chain', 2);
INSERT INTO project_tasks (project_id, task_name, description, priority) VALUES (2, 'DNS Propagation', 'Configure A records', 1);

INSERT INTO project_tasks (project_id, task_name, description, priority) VALUES (1, 'Cache Strategy', 'Implement Redis caching', 2);
INSERT INTO project_tasks (project_id, task_name, description, priority) VALUES (2, 'Responsive Breakpoints', 'Fix media query issues', 3);

INSERT INTO project_tasks (project_id, task_name, description, priority) VALUES (1, 'Schema Migration', 'Check FK constraints', 1);
INSERT INTO project_tasks (project_id, task_name, description, priority) VALUES (2, 'Favicon Updates', 'Include multi-size icons', 5);

INSERT INTO project_tasks (project_id, task_name, description, priority) VALUES (1, 'CI/CD Pipeline', 'Add automated deployment', 2);
INSERT INTO project_tasks (project_id, task_name, description, priority) VALUES (2, 'Social Integration', 'Link LinkedIn/Twitter feeds', 3);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address VARCHAR(500);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE departments ADD COLUMN budget_center VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE departments ADD COLUMN location VARCHAR(255);