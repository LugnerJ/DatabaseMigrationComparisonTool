DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    dept_code CHAR(5)
);
CREATE TABLE users (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    email VARCHAR(255) NOT NULL,
    full_name VARCHAR(255),
    role VARCHAR(50),
    dept_id INTEGER REFERENCES departments(dept_id),
    last_login TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE,
    account_status VARCHAR(20) DEFAULT 'active'
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users(user_id),
    status VARCHAR(50),
    priority INTEGER,
    budget_allocated NUMERIC(15, 2),
    actual_cost NUMERIC(15, 2)
);
CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_in_project VARCHAR(100),
    joined_date DATE,
    contribution_percentage REAL
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    status VARCHAR(50),
    priority INTEGER,
    estimated_hours REAL,
    actual_hours REAL,
    is_urgent BOOLEAN DEFAULT FALSE,
    notes TEXT,
    created_by INTEGER REFERENCES users(user_id)
);
GRANT SELECT, INSERT, UPDATE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE ON users TO application_user;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_user;
INSERT INTO departments (dept_id, name, location, budget, dept_code) VALUES (1, 'Engineering', 'Building A', 500000.00, 'ENG01');
INSERT INTO departments (dept_id, name, location, budget, dept_code) VALUES (2, 'Design', 'Building B', 250000.00, 'DES02');
INSERT INTO users (user_id, username, email, full_name, role, dept_id) VALUES (1, 'admin_user', 'admin@example.com', 'System Admin', 'Admin', 1);
INSERT INTO users (user_id, username, email, full_name, role, dept_id) VALUES (2, 'jdoe', 'jdoe@example.com', 'John Doe', 'Developer', 1);
INSERT INTO projects (project_id, title, description, manager_id, status, priority, budget_allocated) VALUES (101, 'Alpha', 'Primary Project', 1, 'In Progress', 1, 100000.00);
INSERT INTO project_members (member_id, project_id, user_id, role_in_project, joined_date) VALUES (1, 101, 2, 'Lead Developer', '2023-01-01');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (1, 101, 'Setup Database', 2, 'Open', 1, 40.5);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (2, 101, 'Build API', 2, 'Open', 2, 80.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (3, 101, 'Create UI', 2, 'Pending', 3, 120.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (4, 101, 'Unit Testing', 2, 'Pending', 1, 30.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (5, 101, 'Deployment', 2, 'Pending', 2, 10.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (6, 101, 'Documentation', 2, 'Pending', 4, 50.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (7, 101, 'Security Review', 2, 'Pending', 1, 20.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (8, 101, 'Code Refactor', 2, 'Pending', 3, 40.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (9, 101, 'Bug Fixes', 2, 'Pending', 2, 25.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (10, 101, 'Final Release', 2, 'Pending', 1, 5.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (11, 101, 'Initial Commit', 2, 'Done', 1, 2.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (12, 101, 'Environment Setup', 2, 'Done', 1, 5.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (13, 101, 'Project Kickoff', 1, 'Done', 1, 4.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (14, 101, 'Resource Planning', 1, 'Done', 2, 8.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (15, 101, 'Budget Approval', 1, 'Done', 1, 2.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (16, 101, 'Team Formation', 1, 'Done', 2, 10.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (17, 101, 'Hardware Purchase', 1, 'Done', 3, 5.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (18, 101, 'Software License', 1, 'Done', 3, 3.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (19, 101, 'Meeting 1', 1, 'Done', 4, 1.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (20, 101, 'Meeting 2', 1, 'Done', 4, 1.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (21, 101, 'Planning Session', 2, 'Done', 2, 6.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (22, 101, 'Technical Review', 2, 'Done', 1, 4.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (23, 101, 'Design Draft', 2, 'Done', 2, 15.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (24, 101, 'Wireframes', 2, 'Done', 3, 20.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (25, 101, 'Component Library', 2, 'Done', 2, 25.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (26, 101, 'Style Guide', 2, 'Done', 3, 10.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (27, 101, 'Asset Export', 2, 'Done', 4, 5.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (28, 101, 'Layout Design', 2, 'Done', 2, 12.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (29, 101, 'Prototype A', 2, 'Done', 3, 18.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (30, 101, 'Feedback Integration', 2, 'Done', 1, 8.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (31, 101, 'API Documentation', 2, 'In Progress', 2, 15.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (32, 101, 'API Testing', 2, 'In Progress', 2, 10.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (33, 101, 'Module Testing', 2, 'In Progress', 1, 12.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (34, 101, 'Integrate UI', 2, 'Open', 1, 20.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (35, 101, 'Performance Tuning', 2, 'Open', 2, 15.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (36, 101, 'Load Testing', 2, 'Open', 2, 10.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (37, 101, 'Database Indexing', 2, 'Open', 1, 5.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (38, 101, 'Query Optimization', 2, 'Open', 1, 8.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (39, 101, 'Memory Profiling', 2, 'Open', 3, 10.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (40, 101, 'Security Patching', 2, 'Open', 1, 12.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (41, 101, 'Log Monitoring', 2, 'Open', 3, 5.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (42, 101, 'Error Tracking', 2, 'Open', 2, 6.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (43, 101, 'Backup Logic', 2, 'Open', 1, 4.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (44, 101, 'Data Validation', 2, 'Open', 2, 7.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (45, 101, 'User Auth Implementation', 2, 'Open', 1, 20.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (46, 101, 'Session Management', 2, 'Open', 1, 10.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (47, 101, 'OAuth Integration', 2, 'Open', 2, 15.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (48, 101, 'Role Management', 2, 'Open', 2, 12.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (49, 101, 'Profile Page', 2, 'Open', 3, 15.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (50, 101, 'Settings Page', 2, 'Open', 3, 10.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (51, 101, 'Notification System', 2, 'Open', 2, 25.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (52, 101, 'Email Templates', 2, 'Open', 4, 8.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (53, 101, 'Push Notifications', 2, 'Open', 3, 20.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (54, 101, 'Analytics Integration', 2, 'Open', 2, 15.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (55, 101, 'Report Generation', 2, 'Open', 3, 20.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (56, 101, 'Export PDF', 2, 'Open', 3, 10.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (57, 101, 'Export CSV', 2, 'Open', 3, 10.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (58, 101, 'Dashboard View', 2, 'Open', 2, 30.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (59, 101, 'Widget Implementation', 2, 'Open', 3, 20.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (60, 101, 'Chart Library', 2, 'Open', 3, 15.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (61, 101, 'Interactive Elements', 2, 'Open', 4, 20.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (62, 101, 'Form Validation', 2, 'Open', 2, 10.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (63, 101, 'Input Masking', 2, 'Open', 4, 5.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (64, 101, 'Error Handling', 2, 'Open', 1, 15.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (65, 101, 'Success Messages', 2, 'Open', 4, 5.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (66, 101, 'Loading States', 2, 'Open', 3, 5.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (67, 101, 'Empty States', 2, 'Open', 4, 5.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (68, 101, 'Accessibility Check', 2, 'Open', 2, 10.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (69, 101, 'Color Contrast', 2, 'Open', 3, 5.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (70, 101, 'Keyboard Nav', 2, 'Open', 2, 10.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (71, 101, 'Screen Reader Support', 2, 'Open', 2, 10.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (72, 101, 'Responsive Test', 2, 'Open', 2, 10.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (73, 101, 'Cross Browser Check', 2, 'Open', 2, 10.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (74, 101, 'Mobile Optimization', 2, 'Open', 2, 20.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (75, 101, 'Tablet Optimization', 2, 'Open', 3, 15.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (76, 101, 'Print Media Styles', 2, 'Open', 4, 5.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (77, 101, 'Language Support', 2, 'Open', 3, 20.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (78, 101, 'Date Format Fix', 2, 'Open', 3, 5.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (79, 101, 'Currency Formatting', 2, 'Open', 3, 5.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (80, 101, 'Timezone Handling', 2, 'Open', 2, 10.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (81, 101, 'Cache Strategy', 2, 'Open', 2, 15.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (82, 101, 'CDN Setup', 2, 'Open', 2, 5.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (83, 101, 'Image Optimization', 2, 'Open', 3, 10.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (84, 101, 'Minification', 2, 'Open', 4, 2.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (85, 101, 'Bundling', 2, 'Open', 3, 5.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (86, 101, 'Code Splitting', 2, 'Open', 3, 10.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (87, 101, 'Lazy Loading', 2, 'Open', 3, 10.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (88, 101, 'Preloading Assets', 2, 'Open', 4, 5.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (89, 101, 'Service Worker', 2, 'Open', 3, 15.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (90, 101, 'Offline Mode', 2, 'Open', 4, 15.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (91, 101, 'PWA Manifest', 2, 'Open', 4, 5.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (92, 101, 'Favicon Update', 2, 'Open', 4, 1.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (93, 101, 'Meta Tags Update', 2, 'Open', 3, 2.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (94, 101, 'SEO Audit', 2, 'Open', 2, 10.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (95, 101, 'Site Map Gen', 2, 'Open', 3, 2.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (96, 101, 'Robots.txt', 2, 'Open', 4, 1.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (97, 101, 'Canonical Tags', 2, 'Open', 3, 2.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (98, 101, 'Social Sharing Tags', 2, 'Open', 3, 5.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (99, 101, 'Final Cleanup', 2, 'Open', 1, 10.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, priority, estimated_hours) VALUES (100, 101, 'Handover Doc', 2, 'Open', 2, 5.0);