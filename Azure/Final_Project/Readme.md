**Introduction**

Design and deploy a comprehensive cloud infrastructure in Microsoft Azure exclusively through the Azure Portal (UI). This project simulates a production-ready environment featuring distinct frontend and backend layers, each hosted within separate Virtual Networks (VNets). A lightweight Python web application is deployed behind a public load balancer, while a secure PostgreSQL database runs on a backend VM Scale Set (VMSS) accessible through an internal load balancer. 

**Architecture Summary**

RG= Vnets, load balancers, Vmss, NSGs, Storage account.

![alt text](image.png)

**Building the infrastructure step-by-step**

<details>
<summary> Frontend Python App & PostgreSQL Setup </summary> 

1. This is a frontend-facing web application that allows users to interact with weather data through a browser interface.
 - Structure

 ![alt text](image-27.png)
 - Hosted on: https://lhind-devops-bootcamp@dev.azure.com/lhind-devops-bootcamp/lhind-devboot-04-25/_git/gloria-speci
2. PostgreSQL Setup 

 ![alt text](image-28.png)
 </details>


<details>
<summary> Networking </summary>

1.  Created 2 Virtual Networks: 
 - vnet-frontend → Address space: 10.1.0.0/16  
 - vnet-backend → space: 10.2.0.0/16 

 ![alt text](image-4.png)
 ![alt text](image-6.png)

2. Created subnets within each VNet:
 - frontend-subnet & backend-subnet
 
 ![alt text](image-7.png)
 ![alt text](image-8.png)

3. Peered the VNets to enable cross-communication
  
  ![alt text](image-10.png)
  ![alt text](image-12.png)

  </details>

<details>
<summary> Creating loadbalancers </summary> 

1. PUBLIC LOAD BALANCER: 
 Created a frontend load balancer associated with the vnet-frontend virtual network. Since the frontend needs to be accessible from outside the network, the load balancer is configured with a public IP address to handle external traffic.
 ![alt text](image-14.png)
2. Added Health Probe and Load Balancing Rule for port 80
 ![alt text](image-15.png)
 ![alt text](image-16.png)
3. INTERNAL LOAD BALANCER: 
 Created a backend load balancer associated with the vnet-backend virtual network. Since the backend is only meant to be accessed internally the load balancer is configured with a private IP address to handle internal traffic only within the virtual network.
 ![alt text](image-17.png)
4. Added Health Probe and Load Balancing Rule for port 5432
 ![alt text](image-18.png)
 ![alt text](image-19.png)

 </details>
 

<details>
<summary> Creating VMSS </summary> 

1. Deployed a Virtual Machine Scale Set (VMSS) in vnet-frontend. Configured with the Ubuntu image.  Enabled autoscaling with a default of 2 instances Intended to host the frontend application. 
 ![alt text](image-20.png)
2. Deployed a Virtual Machine Scale Set (VMSS) in vnet-backend.  Configured with the Ubuntu image.  Enabled autoscaling with a default of 2 instances. Designed to host the backend PostgreSQL database.
 ![alt text](image-22.png)
 ![alt text](image-23.png)
 ![alt text](image-24.png)
3. Deployment of Frontend APP (VMSS-Frontend)
  - While creating the frontend VMSS, I used a custom data script to deploy the application, but it didn’t work as expected.
  - To resolve this, I accessed the VM via SSH and deployed the app manually. 
  - I created a Storage Account and added a Blob Container, where I uploaded the application's ZIP file.
  - On the VM, I installed Python, pip, and venv, then set up NGINX as a reverse proxy to serve the app on port 80.
4. Deployment of PostgreSQL database (VMSS-Backend)
  - While creating the backend VMSS, i used a custom data script to create the database. 
   
     <details>
     <summary> Customer data script </summary>
     #!/bin/bash
     apt update -y
     apt install -y postgresql postgresql-contrib
     # Create a PostgreSQL user named 'admin' if it doesn't already exist
     sudo -u postgres psql -tc "SELECT 1 FROM pg_roles WHERE rolname='admin'" | grep -q 1 || \
     sudo -u postgres psql -c "CREATE USER admin WITH PASSWORD 'admin1234';"
     # Create a database named 'weatherapp' owned by 'admin' if it doesn't exist
     sudo -u postgres psql -tc "SELECT 1 FROM pg_database WHERE datname='weatherapp'" | grep -q 1 || \
     sudo -u postgres createdb weatherapp -O admin
     # Define configuration file paths
     PG_HBA="/etc/postgresql/$(ls /etc/postgresql)/main/pg_hba.conf"
     POSTGRES_CONF="/etc/postgresql/$(ls /etc/postgresql)/main/postgresql.conf"
     # Allow connections from the frontend subnet (10.1.0.0/16) 
     grep -q "10.1.0.0/16" "$PG_HBA" || echo "host    all             all             10.1.0.0/16            md5" >> "$PG_HBA"
     # Ensure PostgreSQL is listening on all network interfaces
     grep -q "^listen_addresses" "$POSTGRES_CONF" || echo "listen_addresses = '*'" >> "$POSTGRES_CONF"
     systemctl restart postgresql
     # Create 'weather_data' table if it doesn't exist, and insert a sample row
     sudo -u postgres psql -d weatherapp -tc "SELECT 1 FROM information_schema.tables WHERE table_name='weather_data'" | grep -q 1 || \
     sudo -u postgres psql -d weatherapp <<EOF
     CREATE TABLE weather_data (
     id SERIAL PRIMARY KEY,
     city TEXT NOT NULL,
     temperature INTEGER,
     timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
     );
     INSERT INTO weather_data (city, temperature) VALUES ('Tirana', 23);
     EOF
     </details>
     
- Since I was unable to connect to the existing database, I created a new PostgreSQL instance by connecting to the backend VM via SSH.
     Because the backend VM had no internet access, I downloaded the required PostgreSQL .deb packages on the frontend VM (which had internet access) and then transferred them to the backend VM using scp.

     
    
   

   


 </details>

<details>
<summary> Security (NSGs) </summary>

1. Frontend NSG rules: Configured the Network Security Group (NSG) with the following inbound rules:
  - Allow SSH (Port 22): Enables remote access to the frontend VM instances for management and troubleshooting.
  - Allow HTTP (Port 80): Required to serve the application via the browser, since NGINX is configured as a reverse proxy listening on port 80.
 ![alt text](image-25.png)
2. Backend NSG Rules: Configured inbound rules to:
  - Allow SSH (Port 22): Ensures secure remote administration of backend VMs from the frontend network.
  - Allow PostgreSQL traffic (Port 5432): Permits the frontend app to communicate with the PostgreSQL database on the backend.
 ![alt text](image-26.png)



 </details>
 <br>

  
 




 **Conclusion**

<details>
<summary> Resource visualizer & Working APP interface </summary>

1. Resource visualizer

 ![alt text](image-29.png)
 
2. Frontend application accessible through the public IP of the load balance

![alt text](image-30.png)

</details>

<details>
<summary> Challenges faced and solutions </summary>

1. I was unable to install the application and database using cloud-init scripts, so I performed the setup manually by connecting to the VM via SSH. To enable SSH access, I configured a NAT inbound rule on port 22.
2. Since the backend VM lacks internet connectivity, I downloaded the required PostgreSQL .deb packages on the frontend VM (which had internet access) and transferred them to the backend VM.
3. The frontend application initially couldn't connect to the database because it was configured to use the default admin username. I resolved this by updating the database credentials in the db.py file.
4. Despite applying the correct NSG rules, the frontend and backend VMs were unable to communicate. The issue was due to the PostgreSQL configuration—listen_addresses was set to 'localhost'. I fixed this by changing it to '*' in the postgresql.conf file to allow external connections.




















