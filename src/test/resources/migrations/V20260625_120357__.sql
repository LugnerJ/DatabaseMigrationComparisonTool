CREATE USER admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER writer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reader_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
  id SERIAL PRIMARY KEY,
  username VARCHAR(50) UNIQUE NOT NULL,
  email VARCHAR(100) UNIQUE NOT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE roles (
  id SERIAL PRIMARY KEY,
  role_name VARCHAR(50) UNIQUE NOT NULL
);

CREATE TABLE user_roles (
  user_id INT NOT NULL REFERENCES users(id),
  role_id INT NOT NULL REFERENCES roles(id),
  granted_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  PRIMARY KEY (user_id, role_id)
);

CREATE TABLE projects (
  id SERIAL PRIMARY KEY,
  name TEXT NOT NULL,
  owner_id INT NOT NULL REFERENCES users(id),
  created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE SEQUENCE tasks_seq START 1;

CREATE TABLE tasks (
  id BIGINT PRIMARY KEY DEFAULT nextval('tasks_seq'),
  project_id INT NOT NULL REFERENCES projects(id),
  assigned_to INT REFERENCES users(id),
  description TEXT,
  status VARCHAR(20) NOT NULL DEFAULT 'pending',
  due_date DATE,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM PUBLIC;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA public FROM PUBLIC;

GRANT USAGE ON SEQUENCE tasks_seq TO writer_user, reader_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON users, roles, user_roles, projects, tasks TO admin_user WITH GRANT OPTION;
GRANT SELECT, INSERT, UPDATE ON projects, tasks TO writer_user;
GRANT SELECT ON users, roles, projects, tasks TO reader_user;