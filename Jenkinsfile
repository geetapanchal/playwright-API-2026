pipeline {
    agent any

    stages {
        stage('Hello') {
            steps {
                echo 'Hello World'
                sh 'echo "Current date and time: $(date)"'
                sh 'whoami'
            }
        }
    }
}
