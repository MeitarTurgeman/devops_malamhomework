# DevOps Home Assignment – malamhomework

This repository contains my solution for the DevOps home assignment (Kubernetes CI/CD).  
The application is based on the Node.js demo [malamhomework](https://github.com/dandolinsky1/malamhomework).

## 🛠 What's Included

- Node.js demo application (in `/malamhomework`)
- Dockerfile for containerization
- Kubernetes manifests (`k8s/`: Deployment, Service, Ingress)
- Jenkinsfile for CI/CD automation
- Step-by-step instructions to run locally with Minikube

---

## 🛠 Jenkins Setup

Jenkins was set up using the official Jenkins Docker image.  
All required tools (Node.js, npm, Docker CLI, and kubectl) were installed inside the Jenkins container to support the pipeline steps.  
This allows Jenkins to build, test, and work with Docker images and Kubernetes manifests as required by the assignment.

---

## 🚀 How to Run Locally

1. **Clone the repository:**
    ```bash
    git clone https://github.com/MeitarTurgeman/devops_malamhomework.git
    cd devops-malamhomework
    ```
2. **Build Docker image with Minikube Docker:**
    ```bash
    eval $(minikube docker-env)
    docker build -t malamhomework:latest .
    ```
3. **Apply Kubernetes manifests:**
    ```bash
    kubectl apply -f k8s/
    ```
4. **Enable Ingress and run tunnel (in a new terminal):**
    ```bash
    minikube addons enable ingress
    minikube tunnel
    ```
5. **Update `/etc/hosts`:**
    ```
    127.0.0.1 demoapp.com
    ```
6. **Open your browser at:** [http://demoapp.com](http://demoapp.com)

---

## 🏗 CI/CD Pipeline

- Jenkins pulls this repository, builds the Docker image, runs tests, and (optionally) deploys to the local Kubernetes cluster automatically on every push.
- The pipeline logic is defined in the [`Jenkinsfile`](./Jenkinsfile) at the root of the repo.

### Pipeline Steps

1. **Install & Test:**  
   Installs dependencies and runs unit tests automatically.  
   <br>
   <img src="./tests_screenshot.png" width="500" alt="Jenkins Test Stage Screenshot">

2. **Build Docker Image:**  
   Builds the Docker image via Jenkins.  
   <br>
   <img src="./build_docker_image_screenshot.png" width="500" alt="Jenkins Build Docker Image Screenshot">

---

## 🔄 Automatic Updates from GitHub

Jenkins is configured to build the project automatically on every push using a GitHub webhook and the GitHub hook trigger for GITScm polling.  
This ensures that every code change is built and tested automatically.

**Jenkins Trigger Configuration:**  
<img src="./update_auto.png" width="500" alt="Jenkins Build Trigger">

**GitHub Webhook Example:**  
<img src="./webhook_github.png" width="500" alt="GitHub Webhook Settings">

---

## 📸 Application Screenshot

**Application running in the browser:**  
![Demo App Screenshot](./demoapp.com_screenshot.png)

---

**⚠️ Note for macOS/Minikube/Jenkins:**  
Due to Minikube networking on Mac, the `kubectl apply -f k8s/` step may **not work automatically from Jenkins**.  
If needed, run this command manually from your terminal after building the Docker image.

---

**Note:**  
This setup uses Minikube, so a host file entry is required for local Ingress testing.  
In cloud deployments, a public LoadBalancer would be configured.

---

## Author

Meitar Turgeman