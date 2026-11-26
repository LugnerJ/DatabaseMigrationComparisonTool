DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS companies;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS system_logs;
DROP TABLE IF EXISTS audit_trails;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_read_only;
CREATE TABLE companies (
    company_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    tax_id VARCHAR(50) UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    hq_city VARCHAR(100),
    annual_revenue NUMERIC(15, 2)
);
CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    company_id INTEGER REFERENCES companies(company_id),
    name VARCHAR(100) NOT NULL,
    manager_id INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    role_level INTEGER DEFAULT 1,
    is_verified BOOLEAN DEFAULT FALSE,
    last_login TIMESTAMP,
    login_count INTEGER DEFAULT 0
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    birth_date DATE,
    phone_number VARCHAR(20)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    company_id INTEGER REFERENCES companies(company_id),
    name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(12, 2)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_user_id INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    status VARCHAR(50),
    priority INTEGER,
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    notes TEXT
);
CREATE TABLE audit_trails (
    audit_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    row_id INTEGER,
    action VARCHAR(50),
    changed_by VARCHAR(50),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    previous_value TEXT,
    new_value TEXT
);
CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    severity VARCHAR(20),
    message TEXT,
    module VARCHAR(100),
    occured_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_read_only WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_read_only;
INSERT INTO companies (name, tax_id, hq_city) VALUES ('Global Tech', 'TX-998877', 'Berlin');
INSERT INTO companies (name, tax_id, hq_city) VALUES ('Data Solutions', 'TX-112233', 'London');
INSERT INTO users (username, email, role_level) VALUES ('admin_user', 'admin@example.com', 10);
INSERT INTO users (username, email, role_level) VALUES ('staff_user', 'staff@example.com', 5);
INSERT INTO projects (company_id, name, budget) VALUES (1, 'Cloud Migration', 50000.00);
INSERT INTO projects (company_id, name, budget) VALUES (2, 'Database Optimization', 25000.00);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Setup VPC', 'COMPLETED', 1);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Data Migration', 'IN_PROGRESS', 1);
INSERT INTO system_logs (severity, message, module) VALUES ('INFO', 'Migration initialized', 'SYSTEM');
INSERT INTO system_logs (severity, message, module) VALUES ('INFO', 'Tables created successfully', 'SYSTEM');
INSERT INTO audit_trails (table_name, row_id, action, changed_by) VALUES ('companies', 1, 'INSERT', 'admin_user');
INSERT INTO audit_trails (table_name, row_id, action, changed_by) VALUES ('users', 1, 'INSERT', 'admin_user');
ALTER TABLE users ADD COLUMN registration_ip VARCHAR(45);
ALTER TABLE companies ADD COLUMN website_url VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN labels TEXT[];
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE user_profiles ADD COLUMN internal_rank INTEGER;
ALTER TABLE system_logs ADD COLUMN transaction_id VARCHAR(50);
ALTER TABLE audit_trails ADD COLUMN remote_addr VARCHAR(45);
ALTER TABLE company_departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN owner_user_id INTEGER;
ALTER TABLE users ADD COLUMN password_hash VARCHAR(255);
INSERT INTO company_departments (company_id, name) VALUES (1, 'Engineering');
INSERT INTO company_departments (company_id, name) VALUES (1, 'Human Resources');
INSERT INTO company_departments (company_id, name) VALUES (2, 'Development');
INSERT INTO company_departments (company_id, name) VALUES (2, 'Support');
ALTER TABLE users ALTER COLUMN email SET NOT NULL;
ALTER TABLE projects ALTER COLUMN name SET NOT NULL;
ALTER TABLE companies ALTER COLUMN name SET NOT NULL;
ALTER TABLE system_logs ALTER COLUMN message SET NOT NULL;
ALTER TABLE audit_trails ALTER COLUMN action SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE user_profiles ALTER COLUMN user_id SET NOT NULL;
ALTER TABLE company_departments ALTER COLUMN name SET NOT NULL;
ALTER TABLE project_members ALTER COLUMN user_id SET NOT NULL;
ALTER TABLE project_members ALTER COLUMN project_id SET NOT NULL;
ALTER TABLE projects ALTER COLUMN budget SET DEFAULT 0;
ALTER TABLE users ALTER COLUMN login_count SET DEFAULT 0;
ALTER TABLE companies ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE projects ALTER COLUMN company_id SET NOT NULL;
ALTER TABLE company_departments ALTER COLUMN company_id SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN project_id SET NOT NULL;
ALTER TABLE system_logs ALTER COLUMN severity SET DEFAULT 'INFO';
ALTER TABLE user_profiles ALTER COLUMN profile_id SET NOT NULL;
ALTER TABLE companies ADD CONSTRAINT unique_tax_id UNIQUE (tax_id);
ALTER TABLE users ADD CONSTRAINT unique_email UNIQUE (email);
ALTER TABLE users ADD CONSTRAINT unique_username UNIQUE (username);
ALTER TABLE project_members ADD CONSTRAINT fk_pm_projects FOREIGN KEY (project_id) REFERENCES projects(project_id);
ALTER TABLE project_members ADD CONSTRAINT fk_pm_users FOREIGN KEY (user_id) REFERENCES users(user_id);
ALTER TABLE company_departments ADD CONSTRAINT fk_cd_companies FOREIGN KEY (company_id) REFERENCES companies(company_id);
ALTER TABLE user_profiles ADD CONSTRAINT fk_up_users FOREIGN KEY (user_id) REFERENCES users(user_id);
ALTER TABLE project_tasks ADD CONSTRAINT fk_pt_projects FOREIGN KEY (project_id) REFERENCES projects(project_id);
ALTER TABLE project_tasks ADD CONSTRAINT fk_pt_users FOREIGN KEY (assigned_user_id) REFERENCES users(user_id);
ALTER TABLE projects ADD CONSTRAINT fk_p_companies FOREIGN KEY (company_id) REFERENCES companies(company_id);
ALTER TABLE audit_trails ADD CONSTRAINT fk_at_users FOREIGN KEY (changed_by) REFERENCES users(username);
INSERT INTO system_logs (severity, message, module) VALUES ('INFO', 'Migration completed successfully', 'SYSTEM');