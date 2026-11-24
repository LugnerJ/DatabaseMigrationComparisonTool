DROP DATABASE IF EXISTS enterprise_db;
CREATE DATABASE enterprise_db;

DROP USER IF EXISTS db_admin;
DROP USER IF EXISTS db_analyst;
DROP USER IF EXISTS db_auditor;

CREATE USER db_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER db_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER db_auditor WITH PASSWORD 'iAmAHighlySecure!Password!1'