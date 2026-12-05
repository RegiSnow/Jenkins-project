pipeline {
    agent any

    stages {
        stage('Package site') {
            steps {
                archiveArtifacts artifacts: 'index.html, styles.css, script.js, manifest.webmanifest, sw.js, app-icon.svg', fingerprint: true
            }
        }
    }
}
