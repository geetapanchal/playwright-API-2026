pipeline {
     agent any
    
    // Available to all stages and steps
    environment {
        baseURL='https://conduit.bondaracademy.com/'
        TESTUSER='admin@abc.com'
        TESTPASSWORD='asDF!@34'
    }

    stages {
        // This is a comment - add details about the stage here
        /* 
            here build stage can be completely commented because we are not cleaning workspace and build 
            is reused. we have set  reuseNode true hence earlier workspace is reused and not cleaned and
            no need to create build every time
        */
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
                    npx playwright test tests/API-Post-Request.spec.ts --project chromium --reporter=html
                '''
                //PLAYWRIGHT_JUNIT_OUTPUT_NAME=test-results/results.xml npx playwright test tests/API-Post-Request.spec.ts --project chromium --reporter=junit
                    
            }
        }
    }
    post {
        always {
            junit 'test-results/results.xml'
            publishHTML([allowMissing: false, alwaysLinkToLastBuild: false, icon: '', keepAll: false, reportDir: 'playwright-report', reportFiles: 'index.html', reportName: 'Playwright HTML Report', reportTitles: '', useWrapperFileDirectly: true])
        }
    }
}
