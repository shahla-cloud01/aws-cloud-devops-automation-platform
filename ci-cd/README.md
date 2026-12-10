
# CI/CD Automation

This directory contains Continuous Integration and Continuous Deployment (CI/CD) pipeline configurations.

## AWS Services

- AWS CodePipeline
- AWS CodeBuild
- AWS CodeDeploy
- Amazon S3

## CI/CD Workflow

1. Developer pushes code to GitHub.
2. CodePipeline detects the changes.
3. CodeBuild builds and tests the application.
4. Build artifacts are stored in Amazon S3.
5. CodeDeploy deploys the application to EC2.

## Project Status

In Progress
