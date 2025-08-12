**Introduction**

This Terraform project focuses on deploying a scalable and secure Linux Virtual Machine Scale Set (VMSS) in Azure using modular Infrastructure as Code (IaC) principles. It includes:

1. A reusable VMSS module that leverages for_each  to provision multiple instances efficiently.

2. An Azure Key Vault to securely store a randomly generated administrator password.

3. A Virtual Network (VNet) and Subnet to provide networking infrastructure for the VMSS.

**Architecture Summary**

RG= 1 Vnet, 1 Subnet, 2 VMSS, 1 NSG

![alt text](image-1.png)

<details>
<summary> Resource visualizer </summary>

![alt text](image.png)

</details>

<details>
<summary> Virtual Network </summary>

![alt text](image-2.png)

</details>

<details>
<summary> Subnet </summary>

![alt text](image-3.png)

</details>

<details>
<summary> VMSS </summary>

![alt text](image-4.png)
![alt text](image-5.png)

</details>

<details>
<summary> NSG </summary>

![alt text](image-6.png)

</details>

<details>
<summary> KEY VAULT </summary>

![alt text](image-7.png)

</details>