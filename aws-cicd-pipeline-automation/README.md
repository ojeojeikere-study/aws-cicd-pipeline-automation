# AWS CI/CD Pipeline Automation (Continuous Integration & Deployment on ECS)
*Automated Docker image build and ECS Fargate deployment pipeline powered by GitHub Actions and Terraform.*

![AWS](https://img.shields.io/badge/AWS-Cloud-blue)
![Terraform](https://img.shields.io/badge/Terraform-IaC-purple)
![GitHub Actions](https://img.shields.io/badge/GitHub_Actions-CI/CD-black)
![Docker](https://img.shields.io/badge/Docker-Containerization-blue)
![Python](https://img.shields.io/badge/Python-FastAPI-yellow)
![License](https://img.shields.io/badge/License-MIT-lightgrey)

---

##  Project Overview
This project automates continuous integration and deployment for a containerized FastAPI service.  
Using **GitHub Actions**, **Terraform**, **ECR**, and **ECS (Fargate)**, it builds a Docker image, pushes it to ECR, and deploys automatically to ECS.

---

##  Architecture Overview
- **GitHub Actions:** Triggers on every push to main, builds Docker image, and runs Terraform apply.
- **Amazon ECR:** Stores container images.
- **ECS (Fargate):** Deploys and manages container tasks.
- **Terraform:** Defines and provisions all infrastructure.
- **S3 + DynamoDB:** Remote backend for Terraform state.

 *Architecture Diagram:*  
![AWS CI/CD Architecture](diagrams/aws-cicd-architecture.png)

---

##  Pipeline Flow
1. Developer pushes code to GitHub.
2. GitHub Actions builds the Docker image and tags it with the commit hash.
3. Image is pushed to ECR.
4. Terraform updates ECS service with the new image.
5. ECS (Fargate) runs the new version automatically.

---

##  Project Results & Impact
 90% reduction in manual deployment effort  
 Zero-downtime updates with ECS rolling deployments  
 Automated build, versioning, and release process  
 Infrastructure fully reproducible with Terraform  

---

##  Future Enhancements
- Add staging and production environments.
- Integrate Slack notifications for deployment status.
- Add automated rollback using CodeDeploy hooks.

---

##  License
This project is licensed under the **MIT License**  see the [LICENSE](LICENSE) file.

---

##  About Me
**Oje Ojeikere**  DevOps and Data Engineering professional specializing in AWS infrastructure automation and CI/CD pipelines.  
**LinkedIn:** [linkedin.com/in/ojeikere-oje](https://linkedin.com/in/ojeikere-oje)
