pipeline {
     agent any
    
    // Available to all stages and steps
    environment {
        baseURL='https://conduit.bondaracademy.com/'
        TESTUSER='admin@abc.com'
        TESTPASSWORD='asDF!@34'
    }

    stages {
        stage('Build') {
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
                    PLAYWRIGHT_JUNIT_OUTPUT_NAME=test-results/results.xml npx playwright test tests/API-Post-Request.spec.ts --project chromium --reporter=junit
                '''
            }
        }
    }
    post {
        always {
            junit 'test-results/results.xml'
        }
    }
}
