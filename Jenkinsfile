pipeline {
  agent any
  environment {
    IMAGE = "gabby-web:v1"
  }
  stages {
    stage('Checkout') {
      steps {
        checkout scm
      }
    }
    stage('Secret Scan') {
      steps {
        sh 'docker run --rm -v "$WORKSPACE:/path" zricethezav/gitleaks:latest detect --source="/path"'
      }
    }
    stage('IaC & K8s Scan') {
      steps {
        sh 'docker run --rm -v "$WORKSPACE/k8s:/k8s" bridgecrew/checkov:latest -d /k8s --compact'
        sh 'docker run --rm -v "$WORKSPACE/terraform:/tf" bridgecrew/checkov:latest -d /tf --compact'
      }
    }
    stage('Build Image') {
      steps {
        sh 'docker build -t "$IMAGE" app'
      }
    }
    stage('Trivy Image Scan') {
      steps {
        sh 'docker run --rm -v /var/run/docker.sock:/var/run/docker.sock aquasec/trivy:latest image --severity HIGH,CRITICAL "$IMAGE"'
      }
    }
  }
}
