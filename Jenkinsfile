
pipeline {
  agent any

  environment {
    AWS_REGION = 'us-east-1'
    CLUSTER = 'eks-shopops'
  }

  stages {
    stage('Checkout') {
      steps {
        checkout scm
      }
    }

    stage('Initialize') {
      steps {
        script {
          env.AWS_ACCOUNT = sh(
            script: 'aws sts get-caller-identity --query Account --output text',
            returnStdout: true
          ).trim()

          env.ECR_REGISTRY = "${env.AWS_ACCOUNT}.dkr.ecr.${env.AWS_REGION}.amazonaws.com"
          env.IMAGE = "${env.ECR_REGISTRY}/retail-ui:${env.BUILD_NUMBER}"
        }
      }
    }

    stage('Build') {
      steps {
        sh 'docker build -t $IMAGE src/ui'
      }
    }

    stage('Trivy Scan') {
      steps {
        sh 'trivy image --severity HIGH,CRITICAL --exit-code 0 $IMAGE'
      }
    }

    stage('Push ECR') {
      steps {
        sh 'aws ecr get-login-password --region $AWS_REGION | docker login --username AWS --password-stdin $ECR_REGISTRY'
        sh 'docker push $IMAGE'
      }
    }

    stage('Deploy EKS') {
      steps {
        withCredentials([file(credentialsId: 'kubeconfig-eks', variable: 'KUBECONFIG')]) {
          sh '''
            kubectl set image deployment/ui ui=$IMAGE -n retail
            kubectl rollout status deployment/ui -n retail --timeout=180s
          '''
        }
      }
    }
  }

  post {
    always {
      deleteDir()
    }
  }
}
