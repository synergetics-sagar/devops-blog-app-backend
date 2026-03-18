pipeline {
    agent any

    environment {
        CONTAINER_NAME = 'devops-blog-app-backend-container'
        IMAGE_NAME = 'devops-blog-app-backend'
    }

    stages {

        stage('Checkout') {
            steps {
                checkout scm
            }
        }

        stage('Build Docker Image') {
            steps {
                sh 'docker build -t $IMAGE_NAME .'
            }
        }

        stage('Stop Old Container') {
            steps {
                sh '''
                docker stop $CONTAINER_NAME || true
                docker rm $CONTAINER_NAME || true
                '''
            }
        }

        stage('Run New Container') {
            steps {
                sh '''
                docker run -d -p 80:80 \
                --name $CONTAINER_NAME $IMAGE_NAME
                '''
            }
        }
    }
}