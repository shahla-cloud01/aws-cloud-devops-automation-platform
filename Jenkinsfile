pipeline {
    agent any

    stages {
        stage('Checkout') {
            steps {
                checkout scm
            }
        }

        stage('Verify Dashboard') {
            steps {
                bat 'if exist dashboard-updated.html (echo Dashboard file found) else (exit 1)'
            }
        }

        stage('Deployment Preparation') {
            steps {
                echo 'Dashboard is ready for AWS deployment.'
                echo 'AWS Systems Manager connection will be used.'
            }
        }
    }
}
