pipeline {
    agent any

    stages {
        stage('checkout') {
            steps {
                echo "Checking out the code from the repository"
            }
        }
        stage('Package site') {
            steps {
                archiveArtifacts artifacts: 'myapp/index.html, myapp/styles.css, myapp/script.js, myapp/manifest.webmanifest, myapp/sw.js, myapp/app-icon.svg', fingerprint: true
            }
        }
        stage('Build site') {
            steps {
                echo "Building the site"
                sh 'docker build -t myapp:latest .'
                sh 'docker run -d -p 8080:80 myapp:latest'
            }
        }
        stage('Test site') {
            steps {
                echo "Testing the site"
                sh 'curl -f http://localhost:8080 || exit 1'
            }
        }
        stage('Deploy site') {
            steps {
                echo "Deploying the site"
                sh 'docker stop $(docker ps -q --filter ancestor=myapp:latest)'
                sh 'docker rm $(docker ps -a -q --filter ancestor=myapp:latest)'
                sh 'docker run -d -p 8080:80 myapp:latest'
            }
        }
    }
    post {
        always {
            echo "Cleaning up"
            sh 'docker stop $(docker ps -q --filter ancestor=myapp:latest) || true'
            sh 'docker rm $(docker ps -a -q --filter ancestor=myapp:latest) || true'
        }
        success {
            echo "Pipeline completed successfully"
        }
        failure {
            echo "Pipeline failed"  
    }
}
