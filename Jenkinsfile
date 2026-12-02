        stage('Security Scan') {
            steps {
                sh '''
                    trivy image \
                      --ignore-unfixed \
                      --severity HIGH,CRITICAL \
                      --exit-code 1 \
                      "$IMAGE_NAME:$BUILD_NUMBER"
                '''
            }
        }

        stage('Push to Docker Hub') {
            steps {
                withCredentials([usernamePassword(
                    credentialsId: 'dockerhub-creds',
                    usernameVariable: 'DOCKER_USER',
                    passwordVariable: 'DOCKER_PASSWORD'
                )]) {
                    sh '''
                        set +x
                        trap 'docker logout >/dev/null 2>&1 || true' EXIT

                        printf '%s' "$DOCKER_PASSWORD" |
                            docker login --username "$DOCKER_USER" --password-stdin

                        docker push "$IMAGE_NAME:$BUILD_NUMBER"
                    '''
                }
            }
        }
