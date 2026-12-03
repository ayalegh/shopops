pipeline {
  agent any
  environment {
    AWS_REGION = 'us-east-1'
    CLUSTER = 'eks-shopops'
    AWS_ACCOUNT = sh(script: 'aws sts get-caller-identity --query Account --output text', returnStdout: true).trim()
    ECR_REGISTRY = "${AWS_ACCOUNT}.dkr.ecr.${AWS_REGION}.amazonaws.com"
    IMAGE = "${ECR_REGISTRY}/retail-ui:${BUILD_NUMBER}"
  }
  stages {
    stage('Checkout') {
      steps { checkout scm }
    }
    stage('Build') {
      steps { sh 'docker build -t $IMAGE src/ui' }
    }
    stage('Trivy Scan') {
      steps { sh 'trivy image --severity HIGH,CRITICAL --exit-code 0 $IMAGE' }
    }
    stage('Push ECR') {
      steps {
        sh 'aws ecr get-login-password --region $AWS_REGION | docker login --username AWS --password-stdin $ECR_REGISTRY'
        sh 'docker push $IMAGE'
      }
    }
    stage('Deploy EKS') {
      steps {
        sh 'aws eks update-kubeconfig --name $CLUSTER --region $AWS_REGION'
        sh 'kubectl set image deployment/ui ui=$IMAGE -n retail'
        sh 'kubectl rollout status deployment/ui -n retail --timeout=180s'
      }
    }
  }
  post {
    always { deleteDir() }
  }
}