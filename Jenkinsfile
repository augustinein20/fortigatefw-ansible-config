pipeline {

    agent any

    triggers {

        pollSCM('H/2 * * * *')

    }

    stages {

        stage('Checkout') {

            steps {

                checkout scm

            }

        }

        stage('Precheck') {

            steps {

                sh './scripts/precheck.sh 192.168.1.25'

            }

        }

        stage('Install Collections') {

            steps {

                sh 'ansible-galaxy collection install -r requirements.yml'

            }

        }

        stage('Deploy') {

            steps {

                withCredentials([

                    usernamePassword(

                        credentialsId: 'fortigate-us-fw-1-creds',

                        usernameVariable: 'FORTIGATE_USERNAME',

                        passwordVariable: 'FORTIGATE_PASSWORD'

                    )

                ]) {

                    sh '''
                    export ANSIBLE_NET_USERNAME=$FORTIGATE_USERNAME
                    export ANSIBLE_NET_PASSWORD=$FORTIGATE_PASSWORD

                    ansible-playbook environments/us/us-fw-1/deploy.yml
                    '''

                }

            }

        }

        stage('Validate') {

            steps {

                sh './scripts/validate.sh 192.168.1.25'

            }

        }

    }
}