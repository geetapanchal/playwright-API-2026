pipeline {
    agent any
    environment {
        baseURL='https://conduit.bondaracademy.com/'
        TESTUSER='admin@abc.com'
        TESTPASSWORD='asDF!@34'
    }

    stages {

        stage('AWS') {
            agent {
                docker {
                    image 'amazon/aws-cli:latest'
                    args '--entrypoint=""'
                    reuseNode true
                }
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

                    echo "Checking current user"
                    id

                    echo "Checking workspace"
                    pwd
                    ls -ld "$WORKSPACE"

                    echo "Configuring writable NPM cache"
                    export npm_config_cache="$WORKSPACE/.npm-cache"
                    mkdir -p "$npm_config_cache"

                    echo "NPM cache location:"
                    npm config get cache

                    echo "Checking Playwright installation"
                    if [ ! -x node_modules/.bin/playwright ]; then
                        echo "Playwright is not installed in the workspace."
                        echo "Installing project dependencies..."
                        npm ci
                    fi

                    echo "Running Playwright tests"
                    npx --no-install playwright test \
                        tests/API-Post-Request.spec.ts \
                        --project=chromium \
                        --reporter=html
                '''
            }
            post {
                always {
                    publishHTML(target: [
                        allowMissing: true,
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
        stage('AWS upload report') {
            steps {
                withCredentials([usernamePassword(credentialsId: 'my-aws', passwordVariable: 'AWS_SECRET_ACCESS_KEY', usernameVariable: 'AWS_ACCESS_KEY_ID')]) {
                    sh '''
                        echo "Checking AWS CLI version"
                        aws --version
                        aws s3 cp myplaywright-reportDir s3://learn-jenkins-202612260840/ --recursiv
                    '''
                }

            }
        }
    }
}