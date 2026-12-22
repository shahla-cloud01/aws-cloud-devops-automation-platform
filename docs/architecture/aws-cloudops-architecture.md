
# AWS Cloud & DevOps Platform Architecture

## Architecture Overview

```mermaid
flowchart TD
    GH[GitHub Repository]
    CP[AWS CodePipeline]
    CB[AWS CodeBuild]
    CD[AWS CodeDeploy - Pending]

    GH --> CP
    CP --> CB
    CB -. Deployment pending .-> CD

    subgraph VPC["AWS VPC - 10.20.0.0/16"]
        ALB[Application Load Balancer]
        TG[Target Group]
        ASG[Auto Scaling Group]
        EC2[EC2 - Apache Web Server]

        ALB --> TG
        TG --> ASG
        ASG --> EC2

        RDS[(Amazon RDS MySQL)]
        EC2 -. Database connectivity .-> RDS
    end

    S3[(Amazon S3)]
    CF[AWS CloudFormation]
    CW[Amazon CloudWatch]
    SNS[Amazon SNS]
    CT[AWS CloudTrail]
    EB[Amazon EventBridge]
    L[AWS Lambda]

    CF --> S3
    CW --> SNS
    EB --> L
    EC2 --> CW
    AWSUser[AWS Management Activity] --> CT
```

## AWS Region

Asia Pacific (Mumbai) - ap-south-1

## Project Components

- Networking: VPC, Public and Private Subnets, Internet Gateway
- Compute: EC2, Auto Scaling
- Load Balancing: Application Load Balancer, Target Group
- Storage: Amazon S3
- Database: Amazon RDS MySQL
- Infrastructure as Code: AWS CloudFormation
- CI/CD: CodePipeline and CodeBuild
- Monitoring: CloudWatch and SNS
- Auditing: CloudTrail Event History
- Automation: Lambda and EventBridge

## Deployment Status

CodeBuild validation: Successful

CodePipeline Source and Build: Configured

CodeDeploy: Pending

## Project Status

In Progress
