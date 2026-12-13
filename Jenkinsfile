pipeline {
    agent any
    options { timestamps() }
    stages {
        stage('Checkout') {
            steps { checkout scm }          // dépôt GitHub privé (credentials Jenkins), branche develop
        }
        stage('Fichiers modifiés') {
            steps { sh 'git diff --name-status HEAD~1 HEAD -- site || echo "premier commit"' }
        }
        stage('Déploiement Nginx') {
            steps { sh 'bash scripts/deploy.sh' }
        }
    }
    post {
        success { echo 'Déployé sur http://localhost:8082' }
        failure { echo 'Echec du déploiement' }
    }
}
