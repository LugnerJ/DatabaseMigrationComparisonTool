DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users_profiles;
DROP ROLE IF EXISTS admin_user;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE users_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    department_id INTEGER REFERENCES departments(id)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id),
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1
);
CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users_profiles(id),
    role VARCHAR(50),
    joined_at DATE DEFAULT CURRENT_DATE,
    PRIMARY KEY (project_id, user_id)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES users_profiles(id),
    status VARCHAR(50) DEFAULT 'pending',
    estimated_hours INTEGER
);
CREATE ROLE admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO admin_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
INSERT INTO departments (name, code, budget) VALUES ('Engineering', 'ENG', 500000.00);
INSERT INTO departments (name, code, budget) VALUES ('Human Resources', 'HR', 100000.00);
INSERT INTO users_profiles (username, email, first_name, last_name, department_id) VALUES ('jdoe', 'jdoe@example.com', 'John', 'Doe', 1);
INSERT INTO users_profiles (username, email, first_name, last_name, department_id) VALUES ('asmith', 'asmith@example.com', 'Alice', 'Smith', 2);
INSERT INTO projects (title, description, start_date, end_date, department_id, status, priority) VALUES ('Cloud Migration', 'Migrating data to cloud', '2023-01-01', '2023-12-31', 1, 'in-progress', 2);
INSERT INTO projects (title, description, start_date, end_date, department_id, status, priority) VALUES ('Internal Portal', 'Build new portal', '2023-06-01', '2023-09-01', 1, 'planned', 1);
INSERT INTO project_tasks (project_id, title, description, due_date, assigned_to, status, estimated_hours) VALUES (1, 'Setup AWS', 'Initial setup', '2023-02-01', 1, 'completed', 40);
INSERT INTO project_tasks (project_id, title, description, due_date, assigned_to, status, estimated_hours) VALUES (2, 'Design UX', 'Create wireframes', '2023-07-01', 1, 'pending', 80);
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 2, 'Coordinator');
INSERT INTO departments (name, code, budget) VALUES ('Finance', 'FIN', 250000.00);
INSERT INTO departments (name, code, budget) VALUES ('Marketing', 'MKT', 150000.00);
INSERT INTO departments (name, code, budget) VALUES ('Sales', 'SLS', 300000.00);
INSERT INTO departments (name, code, budget) VALUES ('Research', 'RND', 750000.00);
INSERT INTO departments (name, code, budget) VALUES ('Customer Support', 'SUP', 120000.00);
INSERT INTO departments (name, code, budget) VALUES ('Logistics', 'LOG', 200000.00);
INSERT INTO departments (name, code, budget) VALUES ('Legal', 'LGL', 90000.00);
INSERT INTO departments (name, code, budget) VALUES ('Facilities', 'FAC', 110000.00);
INSERT INTO departments (name, code, budget) VALUES ('Operations', 'OPS', 400000.00);
INSERT INTO departments (name, code, budget) VALUES ('IT Services', 'ITS', 250000.00);
INSERT INTO departments (name, code, budget) VALUES ('Training', 'TRN', 50000.00);
INSERT INTO departments (name, code, budget) VALUES ('Product', 'PRD', 600000.00);
INSERT INTO departments (name, code, budget) VALUES ('Quality Assurance', 'QAS', 180000.00);
INSERT INTO departments (name, code, budget) VALUES ('Design', 'DSN', 220000.00);
INSERT INTO departments (name, code, budget) VALUES ('Communications', 'COM', 130000.00);
INSERT INTO departments (name, code, budget) VALUES ('Security', 'SEC', 350000.00);
INSERT INTO departments (name, code, budget) VALUES ('Executive', 'EXE', 1000000.00);
INSERT INTO departments (name, code, budget) VALUES ('Data Science', 'DAT', 550000.00);
INSERT INTO departments (name, code, budget) VALUES ('Public Relations', 'PRB', 140000.00);
INSERT INTO departments (name, code, budget) VALUES ('Procurement', 'PRO', 190000.00);
INSERT INTO departments (name, code, budget) VALUES ('Maintenance', 'MNT', 80000.00);
INSERT INTO departments (name, code, budget) VALUES ('Development', 'DEV', 450000.00);
INSERT INTO departments (name, code, budget) VALUES ('Testing', 'TST', 160000.00);
INSERT INTO departments (name, code, budget) VALUES ('Strategic Planning', 'STR', 320000.00);
INSERT INTO departments (name, code, budget) VALUES ('Analysis', 'ANA', 210000.00);
INSERT INTO departments (name, code, budget) VALUES ('Administration', 'ADM', 170000.00);
INSERT INTO departments (name, code, budget) VALUES ('Compliance', 'CMP', 140000.00);
INSERT INTO departments (name, code, budget) VALUES ('Database Admin', 'DBA', 280000.00);
INSERT INTO departments (name, code, budget) VALUES ('Web Dev', 'WEB', 310000.00);
INSERT INTO departments (name, code, budget) VALUES ('Network Ops', 'NET', 290000.00);
INSERT INTO departments (name, code, budget) VALUES ('Help Desk', 'HDS', 95000.00);
INSERT INTO departments (name, code, budget) VALUES ('Security Ops', 'SOC', 330000.00);
INSERT INTO departments (name, code, budget) VALUES ('Architecture', 'ARC', 420000.00);
INSERT INTO departments (name, code, budget) VALUES ('Business Intelligence', 'BI', 360000.00);
INSERT INTO departments (name, code, budget) VALUES ('Infrastructure', 'INF', 480000.00);
INSERT INTO departments (name, code, budget) VALUES ('Cloud Ops', 'CLD', 410000.00);
INSERT INTO departments (name, code, budget) VALUES ('DevOps', 'DVO', 430000.00);
INSERT INTO departments (name, code, budget) VALUES ('User Research', 'URC', 230000.00);
INSERT INTO departments (name, code, budget) VALUES ('Content Strategy', 'CON', 155000.00);
INSERT INTO departments (name, code, budget) VALUES ('Brand', 'BRD', 260000.00);
INSERT INTO departments (name, code, budget) VALUES ('Digital Marketing', 'DMK', 270000.00);
INSERT INTO departments (name, code, budget) VALUES ('SEO', 'SEO', 125000.00);
INSERT INTO departments (name, code, budget) VALUES ('Social Media', 'SOCM', 115000.00);
INSERT INTO departments (name, code, budget) VALUES ('Affiliate', 'AFF', 105000.00);
INSERT INTO departments (name, code, budget) VALUES ('Email Marketing', 'EML', 95000.00);
INSERT INTO departments (name, code, budget) VALUES ('Events', 'EVT', 145000.00);
INSERT INTO departments (name, code, budget) VALUES ('Copywriting', 'CPY', 85000.00);
INSERT INTO departments (name, code, budget) VALUES ('Community', 'CMU', 75000.00);
INSERT INTO departments (name, code, budget) VALUES ('Growth', 'GRW', 340000.00);
INSERT INTO departments (name, code, budget) VALUES ('Partnerships', 'PRT', 205000.00);
INSERT INTO departments (name, code, budget) VALUES ('Investor Relations', 'IRL', 215000.00);
INSERT INTO departments (name, code, budget) VALUES ('Risk Management', 'RSK', 245000.00);
INSERT INTO departments (name, code, budget) VALUES ('Internal Audit', 'AUD', 135000.00);
INSERT INTO departments (name, code, budget) VALUES ('Tax', 'TAX', 175000.00);
INSERT INTO departments (name, code, budget) VALUES ('Payroll', 'PAY', 65000.00);
INSERT INTO departments (name, code, budget) VALUES ('Accounts Payable', 'AP', 115000.00);
INSERT INTO departments (name, code, budget) VALUES ('Accounts Receivable', 'AR', 125000.00);
INSERT INTO departments (name, code, budget) VALUES ('Treasury', 'TRS', 185000.00);
INSERT INTO departments (name, code, budget) VALUES ('Financial Planning', 'FP', 195000.00);
INSERT INTO departments (name, code, budget) VALUES ('Global Expansion', 'GLB', 500000.00);
INSERT INTO departments (name, code, budget) VALUES ('Local Operations', 'LOC', 165000.00);
INSERT INTO departments (name, code, budget) VALUES ('Office Mgmt', 'OFF', 95000.00);
INSERT INTO departments (name, code, budget) VALUES ('Travel', 'TRV', 55000.00);
INSERT INTO departments (name, code, budget) VALUES ('Real Estate', 'EST', 850000.00);
INSERT INTO departments (name, code, budget) VALUES ('Diversity', 'DIV', 60000.00);
INSERT INTO departments (name, code, budget) VALUES ('Sustainability', 'SUS', 145000.00);
INSERT INTO departments (name, code, budget) VALUES ('Innovation', 'INN', 300000.00);
INSERT INTO departments (name, code, budget) VALUES ('Business Dev', 'BUS', 380000.00);
INSERT INTO departments (name, code, budget) VALUES ('Account Management', 'ACM', 290000.00);
INSERT INTO departments (name, code, budget) VALUES ('Customer Success', 'CSS', 275000.00);
INSERT INTO departments (name, code, budget) VALUES ('Technical Support', 'TCS', 230000.00);
INSERT INTO departments (name, code, budget) VALUES ('Client Services', 'CLS', 240000.00);
INSERT INTO departments (name, code, budget) VALUES ('Field Operations', 'FLD', 320000.00);
INSERT INTO departments (name, code, budget) VALUES ('Corporate Strategy', 'COR', 440000.00);
INSERT INTO departments (name, code, budget) VALUES ('Chief of Staff', 'COS', 250000.00);
INSERT INTO departments (name, code, budget) VALUES ('Office of CEO', 'CEO', 900000.00);
INSERT INTO departments (name, code, budget) VALUES ('Office of CTO', 'CTO', 850000.00);
INSERT INTO departments (name, code, budget) VALUES ('Office of CFO', 'CFO', 800000.00);
INSERT INTO departments (name, code, budget) VALUES ('Office of COO', 'COO', 750000.00);
INSERT INTO departments (name, code, budget) VALUES ('Public Policy', 'POL', 160000.00);
INSERT INTO departments (name, code, budget) VALUES ('Translation', 'TRA', 70000.00);
INSERT INTO departments (name, code, budget) VALUES ('Design Systems', 'DSY', 260000.00);
INSERT INTO departments (name, code, budget) VALUES ('Data Engineering', 'DTE', 420000.00);
INSERT INTO departments (name, code, budget) VALUES ('Machine Learning', 'ML', 580000.00);
INSERT INTO departments (name, code, budget) VALUES ('Artificial Intelligence', 'AI', 700000.00);
INSERT INTO departments (name, code, budget) VALUES ('VR/AR', 'VRA', 490000.00);
INSERT INTO departments (name, code, budget) VALUES ('Gaming', 'GAM', 620000.00);
INSERT INTO departments (name, code, budget) VALUES ('Hardware', 'HWR', 950000.00);
INSERT INTO departments (name, code, budget) VALUES ('Software Tools', 'TOL', 190000.00);
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN version VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN owner_id INTEGER REFERENCES users_profiles(id)