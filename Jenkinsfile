```groovy
pipeline {
    agent any

    environment {
        AWS_DEFAULT_REGION = 'ap-south-1'
        EC2_INSTANCE_ID = 'i-0a6257b2815890879'
        AWS_CLI = '"C:\\Program Files\\Amazon\\AWSCLIV2\\aws.exe"'
    }

    stages {
        stage('Checkout') {
            steps {
                checkout scm
            }
        }

        stage('Verify Dashboard') {
            steps {
                bat '''
                if exist dashboard-updated.html (
                    echo Dashboard file found
                ) else (
                    echo Dashboard file missing
                    exit /b 1
                )
                '''
            }
        }

        stage('Deploy to AWS EC2') {
            steps {
                withCredentials([
                    usernamePassword(
                        credentialsId: 'aws-jenkins-credentials',
                        usernameVariable: 'AWS_ACCESS_KEY_ID',
                        passwordVariable: 'AWS_SECRET_ACCESS_KEY'
                    )
                ]) {
                    script {
                        writeFile file: 'ssm-request.json', text: """
{
  "DocumentName": "AWS-RunShellScript",
  "InstanceIds": ["${env.EC2_INSTANCE_ID}"],
  "Parameters": {
    "commands": [
      "set -e; curl -fL https://raw.githubusercontent.com/shahla-cloud01/aws-cloud-devops-automation-platform/main/dashboard-updated.html -o /tmp/dashboard-updated.html; test -s /tmp/dashboard-updated.html; install -o root -g root -m 644 /tmp/dashboard-updated.html /var/www/html/dashboard.html; systemctl reload httpd; test -s /var/www/html/dashboard.html; echo Dashboard deployment completed"
    ]
  }
}
"""

                        def commandId = bat(
                            returnStdout: true,
                            script: """@echo off
${env.AWS_CLI} ssm send-command --cli-input-json file://ssm-request.json --region ap-south-1 --query "Command.CommandId" --output text"""
                        ).trim()

                        echo "SSM Command ID: ${commandId}"

                        def status = 'Pending'

                        for (int i = 0; i < 60; i++) {
                            sleep(time: 5, unit: 'SECONDS')

                            status = bat(
                                returnStdout: true,
                                script: """@echo off
${env.AWS_CLI} ssm get-command-invocation --command-id ${commandId} --instance-id ${env.EC2_INSTANCE_ID} --region ap-south-1 --query Status --output text"""
                            ).trim()

                            echo "Deployment status: ${status}"

                            if (status == 'Success') {
                                break
                            }

                            if (['Failed', 'Cancelled', 'TimedOut'].contains(status)) {
                                error("EC2 deployment failed: ${status}")
                            }
                        }

                        if (status != 'Success') {
                            error("Deployment timed out. Last status: ${status}")
                        }

                        echo 'AWS EC2 deployment successful!'
                    }
                }
            }
        }
    }

    post {
        always {
            bat 'if exist ssm-request.json del /q ssm-request.json'
        }
    }
}
```
