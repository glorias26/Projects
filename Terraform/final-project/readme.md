**Terraform Project: Azure Production Environment Deployment**

This project demonstrates how to design and deploy a full production-ready cloud infrastructure in Microsoft Azure using Terraform. It follows best practices for network segmentation, scalability, and secure service exposure.

**Architecture Summary**

•	2 VM Scale Sets (VMSS): frontend and backend
•	2 Load Balancers: public (frontend) and internal (backend)
•	Python app hosted behind the public load balancer
•	PostgreSQL database hosted on backend VMSS
•	Separated VNets with peering
•	Secrets managed in Azure Key Vault

![alt text](image.png)

**Building the infrastructure step-by-step**

<details>
<summary> Frontend Python App & PostgreSQL Setup </summary> 

1. This is a frontend-facing web application that allows users to interact with weather data through a browser interface.
 - Structure

 ![alt text](image-1.png)
 - Hosted on: https://lhind-devops-bootcamp@dev.azure.com/lhind-devops-bootcamp/lhind-devboot-04-25/_git/gloria-speci
2. PostgreSQL Setup 

 ![alt text](image-2.png)
 </details>


<details>
<summary> Networking </summary>

1.  Created 2 Virtual Networks: 
 - vnet-frontend → Address space: 10.1.0.0/16  
 - vnet-backend → space: 10.2.0.0/16 

 ![alt text](image-3.png)
 ![alt text](image-4.png)

2. Created subnets within each VNet:
 - frontend-subnet & backend-subnet
 
 ![alt text](image-5.png)
 ![alt text](image-6.png)

3. Peered the VNets to enable cross-communication
  
  ![alt text](image-7.png)

  </details>

<details>
<summary> Creating loadbalancers </summary> 

1. PUBLIC LOAD BALANCER: 
 Created a frontend load balancer associated with the vnet-frontend virtual network. Since the frontend needs to be accessible from outside the network, the load balancer is configured with a public IP address to handle external traffic.
 ![alt text](image-8.png)
2. Added Health Probe and Load Balancing Rule for port 80
3. INTERNAL LOAD BALANCER: 
 Created a backend load balancer associated with the vnet-backend virtual network. Since the backend is only meant to be accessed internally the load balancer is configured with a private IP address to handle internal traffic only within the virtual network.
 ![alt text](image-9.png)
4. Added Health Probe and Load Balancing Rule for port 5432

 </details>
 

<details>
<summary> Creating VMSS </summary> 

1. Deployed a Virtual Machine Scale Set (VMSS) in vnet-frontend. Configured with the Ubuntu image. Intended to host the frontend application. 
 ![alt text](image-10.png)
2. Deployed a Virtual Machine Scale Set (VMSS) in vnet-backend.  Configured with the Ubuntu image. Designed to host the backend PostgreSQL database.
![alt text](image-11.png)

     
     
 </details>

<details>
<summary> Security (NSGs) </summary>

1. Frontend NSG rules: Configured the Network Security Group (NSG) with the following inbound rules:
  - Allow SSH (Port 22): Enables remote access to the frontend VM instances for management and troubleshooting.
  - Allow HTTP (Port 80): Required to serve the application via the browser, since NGINX is configured as a reverse proxy listening on port 80.
 ![alt text](image-12.png)
2. Backend NSG Rules: Configured inbound rules to:
  - Allow SSH (Port 22): Ensures secure remote administration of backend VMs from the frontend network.
  - Allow PostgreSQL traffic (Port 5432): Permits the frontend app to communicate with the PostgreSQL database on the backend.
 ![alt text](image-13.png)

 </details>

<details>
<summary> Key Vault </summary>
Secrets managed in Azure Key Vault
 
 ![alt text](image-14.png)

 </details>

 <br>

  
 




 **Conclusion**

<details>
<summary> Resource visualizer & Not Working APP interface </summary>

1. Resource visualizer

 ![alt text](image-15.png)
 
2. Although the frontend tier is publicly accessible via the internet, the deployed web application is not responding or functioning correctly.

![alt text](image-16.png)

</details>


<details>
<summary> Challenges faced and solutions </summary>

1. **Resource Discovery and Integration**  
   A significant portion of the time was spent identifying the correct Azure resources and ensuring that all components were properly connected. This included configuring networking, load balancers, VM Scale Sets, and dependencies across modules.

2. **SSH Access to VMSS Instances**  
   I encountered issues accessing VM instances via SSH due to the use of the `orchestration_mode = "Uniform"` setting in the VM Scale Set configuration. At the time, no Terraform resource supported `Flexible` orchestration mode, which would allow individual VM access.  
   I attempted to use the `single_placement_group = false` setting to simulate some flexibility, but it did not resolve the issue. 












