# Wisecow – DevOps Assessment Project

A DevOps implementation of the Wisecow application using Docker, Kubernetes, GitHub Actions, TLS, and Bash automation scripts.

## 1. Project Overview

Wisecow is a simple web application that displays random quotes using a cow-themed interface.

This project demonstrates containerization, Kubernetes deployment, CI/CD automation, TLS configuration, and Linux system monitoring.

## 2. Technologies Used

- Linux / Ubuntu
- Bash Scripting
- Docker
- Kubernetes
- Minikube
- Git and GitHub
- GitHub Actions
- GitHub Container Registry (GHCR)
- NGINX Ingress
- TLS / SSL
- curl

## 3. Project Structure

```text
wisecow/
├── .github/
│   └── workflows/
│       └── ci-cd.yml
├── k8s/
│   ├── deployment.yaml
│   ├── service.yaml
│   └── ingress.yaml
├── scripts/
│   ├── system_health.sh
│   └── app_health_check.sh
├── Dockerfile
├── wisecow.sh
├── .gitignore
└── README.md
```

## 4. Docker Containerization

Build the Docker image:

```bash
docker build -t wisecow:1.4 .
```

Run the container:

```bash
docker run -d -p 4499:4499 --name wisecow wisecow:1.4
```

Access the application:

```text
http://localhost:4499
```

## 5. Kubernetes Deployment

Minikube is used as the local Kubernetes environment.

Start the cluster:

```bash
minikube start
```

Apply Kubernetes manifests:

```bash
kubectl apply -f k8s/
```

Check deployment:

```bash
kubectl get deployments
kubectl get pods
kubectl get services
```

Access the application through port forwarding:

```bash
kubectl port-forward service/wisecow-service 8080:4499
```

Open:

```text
http://localhost:8080
```

## 6. CI/CD Using GitHub Actions

The GitHub Actions workflow automates the following process:

1. Checkout source code.
2. Build Docker image.
3. Authenticate with GitHub Container Registry.
4. Push the Docker image to GHCR.
5. Deploy the updated image to Minikube.
6. Verify Kubernetes rollout status.

The deployment job uses a self-hosted GitHub Actions runner connected to the local Minikube cluster.

Workflow file:

```text
.github/workflows/ci-cd.yml
```

## 7. TLS Configuration

NGINX Ingress is configured to enable HTTPS communication.

- Generated a self-signed TLS certificate.
- Created a Kubernetes TLS Secret.
- Configured TLS in the Ingress resource.
- Enabled HTTPS redirection.

TLS Secret:

```text
wisecow-tls
```

Ingress resource:

```text
k8s/ingress.yaml
```

Local HTTPS testing:

```bash
curl -k --resolve wisecow.local:443:127.0.0.1 https://wisecow.local/
```

Note: This is a local development setup using a self-signed certificate, not a publicly trusted production certificate.

## 8. Problem Statement 2 – Bash Automation

### Objective 1: System Health Monitoring

Script:

```text
scripts/system_health.sh
```

Features:

- Monitors CPU utilization.
- Monitors memory utilization.
- Checks disk utilization.
- Counts running processes.
- Generates warning alerts when CPU, memory, or disk usage exceeds 80%.

Execution:

```bash
chmod +x scripts/system_health.sh
./scripts/system_health.sh
```

### Objective 2: Application Health Checker

Script:

```text
scripts/app_health_check.sh
```

Features:

- Checks application availability using curl.
- Captures HTTP response status.
- Reports application UP or DOWN.
- Generates alerts when the application is unavailable or returns an unsuccessful HTTP status.
- Returns appropriate exit codes.

Execution:

```bash
chmod +x scripts/app_health_check.sh
./scripts/app_health_check.sh http://127.0.0.1:8080
```

You can also provide a custom application URL:

```bash
./scripts/app_health_check.sh https://example.com
```

HTTP responses from 200 to 399 are considered healthy.

## 9. Verification

The following validations were performed:

- Docker image build and container execution.
- Kubernetes Pod and Service verification.
- Application HTTP response verification.
- GitHub Actions build and deployment workflow execution.
- Local HTTPS verification through NGINX Ingress.
- System Health Monitoring script execution.
- Application Health Checker execution with HTTP 200 response.

## 10. Author

**Piyush Chhakuriya**

GitHub: https://github.com/piyushchhakuriya

Project Repository: https://github.com/piyushchhakuriya/wisecow
