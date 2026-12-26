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
        // This is a comment - add details about the stage here
        /* 
            here build stage can be completely commented because we are not cleaning workspace and build 
            is reused. we have set  reuseNode true hence earlier workspace is reused and not cleaned and
            no need to create build every time
            PLAYWRIGHT_JUNIT_OUTPUT_NAME=test-results/results.xml npx playwright test tests/API-Post-Request.spec.ts --project chromium --reporter=junit
                
        */
        stage('AWS') {
            agent {
                docker {
                    image 'amazon/aws-cli'
                    args "--entrypoint=''"
                }
            }
            steps {
                ssh ''' 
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
        }
        stage('Build without custome image') {
            agent {
                docker {
                    image 'mcr.microsoft.com/playwright:v1.65.1-noble'
                    reuseNode true
                }
            }
            steps {
                sh '''
                    echo "Checking Node and NPM versions"
                    node --version
                    npm --version

                    echo "Configuring NPM cache"
                    export npm_config_cache="$WORKSPACE/.npm-cache"

                    echo "Installing dependencies"
                    npm ci

                    echo "Running Playwright tests"
                    npx playwright test tests/API-Post-Request.spec.ts --project chromium --reporter=html
                '''    
            }
        }
    }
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
