# k8s-gitops-platform

This repository contains the Infrastructure as Code (Terraform), Application Source Code (Flask), and Kubernetes Manifests (Helm & ArgoCD) for a GitOps-based platform on AWS EKS.

## Directory Structure

- `terraform/`: Terraform configuration for AWS EKS, VPC, and Subnets.
- `app/`: Python Flask microservice source code and Dockerfile.
- `helm-charts/`: Custom Helm chart for the application.
- `k8s-manifests/`: ArgoCD application manifests and monitoring setup.

## Prerequisites

- AWS CLI configured
- Terraform installed
- kubectl installed
- Helm installed
- Docker installed

## Getting Started

1. **Infrastructure**: Navigate to `terraform/` and apply the configuration.
   ```bash
   cd terraform
   terraform init
   terraform apply
   ```

2. **Application**: Build and push the Docker image.
   ```bash
   cd app
   docker build -t <your-registry>/my-app:latest .
   docker push <your-registry>/my-app:latest
   ```
   *Note: Update `helm-charts/my-app/values.yaml` with your image repository.*

3. **GitOps**: Apply the ArgoCD manifest.
   ```bash
   kubectl apply -f k8s-manifests/argocd-app.yaml
   ```

4. **Monitoring**: Install kube-prometheus-stack using the override values.
   ```bash
   helm repo add prometheus-community https://prometheus-community.github.io/helm-charts
   helm repo update
   helm install prometheus prometheus-community/kube-prometheus-stack -f k8s-manifests/monitoring-values.yaml
   ```

## Metrics

The application exposes Prometheus metrics at `/metrics`.
