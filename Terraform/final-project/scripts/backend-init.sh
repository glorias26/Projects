bash
#!/bin/bash
apt update -y
apt install -y postgresql postgresql-contrib
systemctl start postgresql
systemctl enable postgresql

# Configure PostgreSQL for remote connections
sed -i "s/#listen_addresses = 'localhost'/listen_addresses = '*'/" /etc/postgresql/12/main/postgresql.conf
echo "host all all 10.1.1.0/24 md5" >> /etc/postgresql/12/main/pg_hba.conf  #kujdes
echo "host all all 10.2.1.0/24 md5" >> /etc/postgresql/12/main/pg_hba.conf

# Create database and user
sudo -u postgres psql << 'EOF'
CREATE DATABASE weatherdb;
CREATE USER azureuser WITH PASSWORD 'Helloworld123@';
GRANT ALL PRIVILEGES ON DATABASE weatherdb TO azureuser;
EOF

# Create table and sample data
sudo -u postgres psql -d weatherdb << 'EOF'
CREATE TABLE weather_data (
    id SERIAL PRIMARY KEY,
    city TEXT NOT NULL,
    temperature INTEGER,
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO weather_data (city, temperature) VALUES ('Tirana', 23);
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO azureuser;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO azureuser;
EOF
systemctl restart postgresql
