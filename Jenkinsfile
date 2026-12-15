pipeline {
    agent any

    options {
        disableConcurrentBuilds()
        skipDefaultCheckout()
    }

    triggers {
        pollSCM('H/2 * * * *')
    }

    stages {

        stage('Checkout') {
            steps {
                git branch: 'master',
                    url: 'https://github.com/rushidivase/jenkins-demo.git'
            }
        }

        stage('Build') {
            steps {
                sh 'mvn clean compile'
            }
        }

        stage('Test') {
            steps {
                sh 'mvn test'
            }
        }

        stage('Package') {
            steps {
                sh 'mvn package -DskipTests'
                archiveArtifacts artifacts: 'target/*.jar'
            }
        }

        stage('Deploy') {
            steps {
                withEnv(['JENKINS_NODE_COOKIE=keepAlive']) {
                    sh 'bash deploy.sh'
                }
            }
        }

        stage('Verify') {
            steps {
                sh '''
                    for i in $(seq 1 15)
                    do
                        if curl -fsS http://localhost:8081/
                        then
                            exit 0
                        fi
                        sleep 2
                    done
                    exit 1
                '''
            }
        }
    }

    post {
        success {
            echo 'CI/CD Pipeline Successful'
        }

        failure {
            echo 'CI/CD Pipeline Failed'
        }
    }
}
