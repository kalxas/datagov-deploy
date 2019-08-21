pipeline {
  agent any
  stages {
    stage('docker-build') {
      steps {
        ansiColor('xterm') {
          sh 'docker build -t datagov/datagov-deploy .'
        }
      }
    }
    stage('build') {
      environment {
        PIPENV_VENV_IN_PROJECT = "1"
        ANSIBLE_VAULT_FILE = credentials('ansible-vault-secret')
      }
      steps {
        sh 'pipenv sync --dev'
        sh 'pipenv run make update-vendor-force'
        sh 'pipenv run ansible-playbook --vault-password-file=$ANSIBLE_VAULT_FILE --inventory ansible/inventories/ci --syntax-check ansible/site.yml'
        sh 'pipenv run make test-molecule-software/ckan/catalog/www'
      }
    }
  }
}
