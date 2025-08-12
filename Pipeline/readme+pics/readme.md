**Inventory Management System - DevOps Pipeline**

A complete DevOps pipeline that deploys two projects using Terraform for Azure infrastructure and Helm for Kubernetes deployment.


**Project Structure**

```
├── Pipeline/                     # Azure DevOps pipeline templates
│   ├── azure-pipeline.yml       # Main pipeline
│   └── templates/               # Modular pipeline templates
├── Terraform/final-project/     # Infrastructure as Code
├── Kubernetes/final-project/    # Kubernetes manifests
│   └── inventory-app/
│       └── helm-inventory-chart/ # Helm chart for application
```

**Pipeline Stages**

1. **Verify** - Validate Terraform and Helm templates
2. **Terraform Plan** - Create infrastructure deployment plan
3. **Terraform Deploy** - Deploy Azure infrastructure
4. **Helm Deploy** - Deploy application to AKS
5. **Testing** - Verify deployment and fix any issues

<details>
<summary> Screenshots </summary>

1. Terraform Infrastructure

 ![alt text](image.png)



2. Helm Deployment
 
 ![alt text](image-1.png)

3. Stages completed

  ![alt text](image-2.png)

