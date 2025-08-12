# Inventory Management System

A complete Kubernetes-based inventory management application built for a logistics startup. Features a Flask REST API, HTML/JS frontend, PostgreSQL database with pgAdmin, and automated cleanup via CronJob. Demonstrates production-grade DevOps practices including Helm deployment, RBAC security, network policies, and container orchestration.

---

**Architecture**

![alt text](image-1.png)

**Technology Stack**

**Application Layer**
- Frontend: HTML5, JavaScript, CSS (served by NGINX)
- Backend: Python Flask REST API
- Database: PostgreSQL 15
- Admin: pgAdmin 4

**Infrastructure**
- Containerization: Docker
- Orchestration: Kubernetes
- Deployment: Helm Charts
- Ingress: NGINX Ingress Controller
- Storage: Persistent Volumes

**DevOps & Security**
- Secrets & ConfigMaps
- RBAC & ServiceAccounts
- Network Policies
- SecurityContext (non-root, dropped capabilities)
- CronJob for cleanup

---

**Project Structure**


![alt text](image.png)                 


**Features**

**Core Functionality**
- Add, view, and delete inventory items via web interface
- RESTful API with full CRUD operations (`/api/products`)
- Real-time data persistence with PostgreSQL
- Responsive HTML/JS frontend

**Automation**
- CronJob automatically removes discontinued products (every 2 minutes)
- Health checks and auto-restart for high availability
- Zero-downtime deployments with Helm

**Administration**
- pgAdmin web interface for database management
- Pre-loaded sample data for testing
- Resource limits and monitoring for production use
---


**Quick Start**

**Prerequisites**
- Docker
- Kind Kubernetes cluster 
- Helm 3.x
- kubectl configured

**Installation**

```bash
# Clone the repository
git clone https://lhind-devops-bootcamp@dev.azure.com/lhind-devops-bootcamp/lhind-devboot-04-25/_git/gloria-speci
cd inventory-app

# Install Ingress Controller (for Kind)
kubectl apply -f https://raw.githubusercontent.com/kubernetes/ingress-nginx/main/deploy/static/provider/kind/deploy.yaml

# Deploy the app using Helm
helm install inventory-app ./helm-inventory-chart
```

**Access the App**

```bash
# Port-forward Ingress Controller
kubectl port-forward -n ingress-nginx service/ingress-nginx-controller 8080:80

# Add to hosts (Linux/macOS)
echo "127.0.0.1 inventory.local" | sudo tee -a /etc/hosts
echo "127.0.0.1 pgadmin.local" | sudo tee -a /etc/hosts

# Open in browser:
http://inventory.local:8080         # Main App
http://pgadmin.local:8080          # pgAdmin
```

---

**Database Access**

**pgAdmin Login:**
- Email: `admin@email.com`
- Password: `admin`

**PostgreSQL Connection:**
- Host: `postgres-service`
- Port: `5432`
- Username: `postgres`
- Password: `password`
- Database: `inventory`

---

<details>
<summary> APP interface </summary>


 ![alt text](image-2.png)
 </details>

<details>
<summary> pgAdmin </summary>


![alt text](image-3.png)
</details>

<details>
<summary> Cronjob </summary>

- Added a Discontinued Product

![alt text](image-4.png)

- CronJob Logic: Deletes Discontinued Products

![alt text](image-5.png)

- Cronjob Logs

![alt text](image-6.png)
</details>

<details>
<summary> K8S Overview </summary>

![alt text](image-7.png)
</details>

<details>
<summary> Helm Deployment </summary>

![alt text](image-8.png)
</details>

<details>
<summary>  Security Features  </summary>

![alt text](image-9.png)

![alt text](image-11.png)
</details>

<details>
<summary> RBAC </summary>

![alt text](image-10.png)
</details>
<br> 







