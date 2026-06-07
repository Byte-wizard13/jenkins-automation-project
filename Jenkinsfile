pipeline {
    agent any

    stages {
        stage('१. GitHub Pull') {
            steps {
                echo 'गिटहबवरून नवीन कोड ओढला जात आहे...'
                checkout scm
            }
        }
        
        stage('२. Docker Build') {
            steps {
                echo 'डॉकर इमेज तयार केली जात आहे...'
                sh 'docker build -t my-jenkins-app:latest .'
            }
        }
        
        stage('३. Deploy to Production') {
            steps {
                echo 'जुना कंटेनर बंद करून नवीन कंटेनर सुरू केला जात आहे...'
                sh 'docker rm -f running-jenkins-app || true'
                sh 'docker run -d --name running-jenkins-app my-jenkins-app:latest'
            }
        }
    }
}