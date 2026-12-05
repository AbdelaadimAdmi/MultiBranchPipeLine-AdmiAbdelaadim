pipeline {
    agent any
    options { timestamps() }
    stages {
        stage('Checkout') {
            steps {
                checkout scm
                echo "Branch: ${env.BRANCH_NAME}"
                echo "Build: ${env.BUILD_NUMBER}"
            }
        }
        stage('Compile and test') {
            steps {
                script {
                    if (isUnix()) {
                        sh './mvnw'
                    } else {
                        bat 'mvnw.cmd'
                    }
                }
            }
        }
    }
    post {
        success { echo 'Compilation and tests passed.' }
        failure { echo 'Compilation or tests failed. See the stage logs.' }
        always { echo "Result: ${currentBuild.currentResult}" }
    }
}
