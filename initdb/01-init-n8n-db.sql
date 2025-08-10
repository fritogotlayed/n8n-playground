-- Init script to create the n8n database and grant permissions to user n8n
-- This script is executed by the official Postgres image on first initialization
-- because it is mounted into /docker-entrypoint-initdb.d

-- Create database n8n if it does not already exist, with owner n8n
SELECT 'CREATE DATABASE n8n OWNER n8n'
WHERE NOT EXISTS (
  SELECT FROM pg_database WHERE datname = 'n8n'
)\gexec

-- Ensure ownership and grant all privileges on the database to user n8n
ALTER DATABASE n8n OWNER TO n8n;
GRANT ALL PRIVILEGES ON DATABASE n8n TO n8n;
