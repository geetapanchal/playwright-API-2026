pipeline {
     agent any
    
    // Available to all stages and steps
    environment {
        baseURL='https://conduit.bondaracademy.com/'
        TESTUSER='admin@abc.com'
        TESTPASSWORD='asDF!@34'
        GITHUB_TOKEN = credentials('github-token')
    }

     stages {

        stage('AWS') {
            agent {
                docker {
                    image 'amazon/aws-cli'
                    args '--entrypoint=""'
                    reuseNode true
                }
            }

            steps {
                sh '''
                    aws --version
                '''
            }
        }

        stage('Build Docker Image') {
            steps {
                sh '''
                    echo "Building custom Playwright image"
                    docker build -t my-playwright:v1 .
                '''
            }
        }

        stage('Run Playwright Tests') {
            agent {
                docker {
                    image 'my-playwright:v1'
                    reuseNode true
                }
            }

            steps {
                sh '''
                    echo "Checking Node version"
                    node --version

                    echo "Checking NPM version"
                    npm --version

                    echo "Running Playwright tests"

                    npx playwright test \
                        tests/API-Post-Request.spec.ts \
                        --project=chromium \
                        --reporter=html
                '''
            }

            // IMPORTANT: Post block is inside this stage
            post {
                always {
                    publishHTML(target: [
                        allowMissing: false,
                        alwaysLinkToLastBuild: true,
                        keepAll: true,
                        reportDir: 'playwright-report',
                        reportFiles: 'index.html',
                        reportName: 'Playwright HTML Report',
                        useWrapperFileDirectly: false
                    ])
                }
            }
        }
    }

}
