-- Local Services Platform Database Initialization
CREATE DATABASE local_services_user_db;
CREATE DATABASE local_services_provider_db;

CREATE USER local_services_user WITH PASSWORD 'user_service_pwd_2024';
CREATE USER local_services_provider WITH PASSWORD 'provider_service_pwd_2024';

GRANT ALL PRIVILEGES ON DATABASE local_services_user_db TO local_services_user;
GRANT ALL PRIVILEGES ON DATABASE local_services_provider_db TO local_services_provider;

\c local_services_user_db;
GRANT ALL ON SCHEMA public TO local_services_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO local_services_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO local_services_user;

\c local_services_provider_db;
GRANT ALL ON SCHEMA public TO local_services_provider;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO local_services_provider;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO local_services_provider;
