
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
                echo "Packaging website artifacts"

                archiveArtifacts(
                    artifacts: 'myapp/index.html, myapp/styles.css, myapp/script.js, myapp/manifest.webmanifest, myapp/sw.js, myapp/app-icon.svg',
                    fingerprint: true
                )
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
                echo "Deploying website"

                sh '''
                    docker network inspect jenkins-net >/dev/null 2>&1 || docker network create jenkins-net
                    docker rm -f myapp || true

                    docker run -d \
                        --name myapp \
                        --network jenkins-net \
                        -p 8000:80 \
                        myapp:latest

                    docker ps -a --filter name=myapp
                '''
            }
        }

        stage('Test Site') {
            steps {
                echo "Testing deployed website"

                sh '''
                    for i in $(seq 1 15); do

                        if curl -fsS http://myapp:80/ -o /dev/null; then
                            echo "Website is responding successfully"
                            exit 0
                        fi

                        echo "Waiting for Nginx..."
                        sleep 2

                    done

                    echo "Website test failed"

                    docker logs myapp

                    exit 1
                '''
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
            echo "Pipeline failed - preserving container for troubleshooting"
        }
    }
}
