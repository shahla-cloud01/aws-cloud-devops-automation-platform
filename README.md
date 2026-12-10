# AWS Cloud & DevOps Automation Platform

\<p align="center">   \*\*End-to-End Cloud Infrastructure, CI/CD Automation & High Availability\*\* \</p>

## Project Overview

This project focuses on designing and implementing an automated, secure, and highly available cloud infrastructure using Amazon Web Services (AWS).

It demonstrates practical Cloud and DevOps engineering concepts, including Infrastructure as Code (IaC), Continuous Integration and Continuous Deployment (CI/CD), automated application deployment, cloud monitoring, and security best practices.

## Project Objectives

- Provision AWS infrastructure using AWS CloudFormation.
- Build automated CI/CD workflows integrated with GitHub.
- Deploy a web application on Amazon EC2.
- Configure Application Load Balancing and Auto Scaling.
- Integrate Amazon RDS for database management.
- Implement centralized monitoring, logging, and notifications.
- Apply AWS IAM and network security best practices.
- Practice cost-aware cloud resource management.

## AWS Services & Technologies

| Service                   | Purpose                   |
| ------------------------- | ------------------------- |
| Amazon VPC                | Network isolation         |
| Amazon EC2                | Application hosting       |
| Application Load Balancer | Traffic distribution      |
| Auto Scaling              | Instance scaling          |
| Amazon RDS                | Database management       |
| Amazon S3                 | Artifact and file storage |
| AWS CloudFormation        | Infrastructure as Code    |
| AWS CodePipeline          | CI/CD orchestration       |
| AWS CodeBuild             | Build and testing         |
| AWS CodeDeploy            | Application deployment    |
| Amazon CloudWatch         | Monitoring and logs       |
| Amazon SNS                | Notifications             |
| AWS CloudTrail            | Activity auditing         |
| AWS Lambda                | Serverless automation     |
| Amazon EventBridge        | Scheduled automation      |
| AWS IAM                   | Access management         |

## Architecture

The proposed architecture includes:

- GitHub as the source code repository.
- AWS CloudFormation for infrastructure provisioning.
- AWS CI/CD services for automated deployment.
- EC2 instances behind an Application Load Balancer.
- Auto Scaling across multiple Availability Zones.
- Amazon RDS for database connectivity.
- CloudWatch, CloudTrail, and SNS for monitoring and security.

## DevOps Workflow

GitHub → CodePipeline → CodeBuild → Amazon S3 → CodeDeploy → Amazon EC2

## Security & Best Practices

- IAM-based access control.
- Network isolation using VPC and security groups.
- Private database connectivity.
- Secure storage practices.
- Monitoring and audit logging.
- Cost-conscious resource management.

## Project Status

**Status:** In Progress

**AWS Region:** Asia Pacific (Mumbai) – ap-south-1

## Learning Outcomes

- AWS infrastructure management.
- Infrastructure as Code.
- CI/CD pipeline implementation.
- High Availability and Auto Scaling.
- Cloud security and monitoring.
- DevOps automation practices.

---

**Developed as a hands-on Cloud & DevOps engineering portfolio project.**
