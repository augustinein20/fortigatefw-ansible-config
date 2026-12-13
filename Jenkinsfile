pipeline {

    agent any

    options {

        buildDiscarder(logRotator(numToKeepStr: '20'))

        disableConcurrentBuilds()

    }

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
                    ansible-playbook \
                    -i inventory/hosts.ini \
                    -e ansible_user="$FORTIGATE_USERNAME" \
                    -e ansible_password="$FORTIGATE_PASSWORD" \
                    environments/us/us-fw-1/deploy.yml
                    '''

                }

            }

        }

        stage('Validate') {

            steps {

                withCredentials([

                    usernamePassword(

                        credentialsId: 'fortigate-us-fw-1-creds',

                        usernameVariable: 'FORTIGATE_USERNAME',

                        passwordVariable: 'FORTIGATE_PASSWORD'

                    )

                ]) {

                    sh '''
                    ansible-playbook \
                    -i inventory/hosts.ini \
                    -e ansible_user="$FORTIGATE_USERNAME" \
                    -e ansible_password="$FORTIGATE_PASSWORD" \
                    environments/us/us-fw-1/validate.yml
                    '''

                }

            }

        }

    }

    post {

        success {

            echo 'FortiGate Ansible deployment completed successfully.'

        }

        failure {

            echo 'FortiGate Ansible deployment failed.'

        }

        always {

            echo 'Pipeline execution completed.'

        }

    }

}