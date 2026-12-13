```groovy
pipeline {
    agent any

    environment {
        TERRAFORM_VERSION = '1.6.6'
        TF_IN_AUTOMATION = 'true'
    }

    stages {

        stage('Install Dependencies') {
            steps {
                sh '''
                    echo "Installing required packages..."

                    if command -v apt-get >/dev/null 2>&1; then
                        sudo apt-get update
                        sudo apt-get install -y git wget curl unzip
                    elif command -v yum >/dev/null 2>&1; then
                        sudo yum install -y git wget curl unzip
                    elif command -v dnf >/dev/null 2>&1; then
                        sudo dnf install -y git wget curl unzip
                    fi

                    git --version
                    wget --version
                    curl --version
                '''
            }
        }

        stage('Install Terraform') {
            steps {
                sh '''
                    echo "Installing Terraform..."

                    wget -q https://releases.hashicorp.com/terraform/${TERRAFORM_VERSION}/terraform_${TERRAFORM_VERSION}_linux_amd64.zip

                    unzip -o terraform_${TERRAFORM_VERSION}_linux_amd64.zip

                    sudo mv terraform /usr/local/bin/terraform

                    terraform version
                '''
            }
        }

        stage('Terraform Version') {
            steps {
                sh 'terraform version'
            }
        }

        stage('Terraform Format') {
            steps {
                sh 'terraform fmt -recursive -check'
            }
        }

        stage('Terraform Init') {
            steps {
                sh 'terraform init -input=false'
            }
        }

        stage('Terraform Validate') {
            steps {
                sh 'terraform validate'
            }
        }

        stage('Terraform Plan') {
            steps {
                sh 'terraform plan -input=false -out=tfplan'
            }
        }

        stage('Terraform Apply') {
            steps {
                sh 'terraform apply -input=false -auto-approve tfplan'
            }
        }
    }

    post {
        success {
            echo 'Terraform pipeline completed successfully!'
        }

        failure {
            echo 'Terraform pipeline failed. Check Console Output.'
        }

        always {
            echo 'Jenkins pipeline execution completed.'
        }
    }
}
```
