pipeline {
    agent any

    environment {
        DOCKER_IMAGE = "malamhomework:jenkins"
    }

    stages {
        stage('Build Docker Image') {
            steps {
                echo "Building Docker image: $DOCKER_IMAGE"
                sh "docker build -t $DOCKER_IMAGE ."
            }
        }
        stage('Test Docker Image') {
            steps {
                echo "Running tests inside Docker container"
                sh "docker run --rm $DOCKER_IMAGE npm test"
            }
        }
        stage('Deploy to Kubernetes') {
            steps {
                echo "Deploying to Kubernetes"
                sh "kubectl apply -f k8s/deployment.yaml"
                sh "kubectl apply -f k8s/ingress.yaml"
                sh "kubectl apply -f k8s/service.yaml"
            }
        }
    }
}