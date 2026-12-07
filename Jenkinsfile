
pipeline {
    agent any

    stages {

        stage('Checkout') {
            steps {
                echo "Checking out the code from the repository"
                checkout scm
            }
        }

        stage('Package Site') {
            steps {
                archiveArtifacts artifacts: 'myapp/index.html, myapp/styles.css, myapp/script.js, myapp/manifest.webmanifest, myapp/sw.js, myapp/app-icon.svg',
                                 fingerprint: true
            }
        }

        stage('Build Site') {
            steps {
                echo "Building the Docker image"
                sh 'docker build -t myapp:latest .'
            }
        }

        stage('Deploy Site') {
            steps {
                echo "Deploying the website"

                sh 'docker rm -f myapp || true'

                sh 'docker run -d --name myapp -p 8000:80 myapp:latest'
            }
        }

        stage('Test Site') {
            steps {
                echo "Testing the deployed website"

                sh 'for i in $(seq 1 15); do curl -fsS http://localhost:8000 && exit 0 || sleep 2; done; exit 1'
            }
        }
    }

    post {
        always {
            echo "Pipeline execution completed"
        }

        success {
            echo "Pipeline completed successfully"
        }

        failure {
            echo "Pipeline failed"
            sh 'docker rm -f myapp || true'
        }
    }
}
