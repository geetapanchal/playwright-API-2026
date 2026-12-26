pipeline {
     agent any
    
    // Available to all stages and steps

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

            echo "Configuring npm cache"

            export npm_config_cache="$WORKSPACE/.npm-cache"

            mkdir -p "$npm_config_cache"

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

}
