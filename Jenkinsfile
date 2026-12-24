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
    }
}
