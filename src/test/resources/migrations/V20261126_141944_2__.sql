DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    login_count INTEGER DEFAULT 0,
    profile_data TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    title VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    hours_allocated INTEGER
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO users (username, email, profile_data) VALUES ('admin_user', 'admin@corp.com', 'System Administrator');
INSERT INTO users (username, email, profile_data) VALUES ('dev_user', 'dev@corp.com', 'Lead Developer');
INSERT INTO projects (owner_id, title, budget, status) VALUES (1, 'Legacy Migration', 50000.00, 'in_progress');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 2, 'Developer');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 2, 'Database Schema Design', 1);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Security Review', 1);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 2, 'Data Cleaning', 2);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Backup Strategy', 3);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 2, 'Integration Testing', 2);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Final Deployment', 1);
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO service_app;
GRANT USAGE, SELECT ON SEQUENCE users_user_id_seq TO service_app;
GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO service_app;
GRANT USAGE, SELECT ON SEQUENCE project_members_member_id_seq TO service_app;
GRANT USAGE, SELECT ON SEQUENCE project_tasks_task_id_seq TO service_app;
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
INSERT INTO users (username, email, department) VALUES ('qa_tester', 'qa@corp.com', 'QA');
INSERT INTO projects (owner_id, title, budget, priority_level) VALUES (1, 'UI Redesign', 15000.00, 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Draft Mockups', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'User Testing', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Accessibility Compliance', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Color Palette Update', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Iconography Refresh', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Component Refactor', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Documentation', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Browser Compatibility', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Performance Profiling', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Mobile Layout', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Asset Compression', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Font Loading Strategy', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Global CSS Reset', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Theme Implementation', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Dark Mode Support', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Keyboard Navigation', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Responsive Breakpoints', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Touch Targets', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Motion Graphics', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Print Media Styles', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Form Validation UI', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Loading Skeletons', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Notification Banners', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Breadcrumb Navigation', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Modal Overlay', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Tooltips', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Dropdown Menus', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Table Styling', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Pagination Control', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Search Input', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Tagging System', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Date Picker', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'File Upload UI', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Stepper Component', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Accordion Widget', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Slider Inputs', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Color Picker', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Calendar View', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Drag and Drop', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Virtual Scroll', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Lazy Loading', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Code Splitting', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Bundle Optimization', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Tree Shaking', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Unit Testing', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'E2E Testing', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Visual Regression', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Snapshot Testing', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Coverage Reporting', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Deployment Pipeline', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Monitoring Setup', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Error Logging', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Analytics Tracking', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'User Feedback Form', 4)