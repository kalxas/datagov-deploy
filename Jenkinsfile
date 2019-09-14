pipeline {
  agent any
  stages {
    stage('test') {
      environment {
        PIPENV_VENV_IN_PROJECT = "1"
      }
      steps {
        sh 'pipenv sync --dev'
        sh 'pipenv run make update-vendor-force'
        sh 'pipenv run make test-molecule-software/ckan/catalog/www'
      }
    }
    stage('build') {
      steps {
        ansiColor('xterm') {
          sh 'docker build -t datagov/datagov-deploy .'
        }
      }
    }
    stage('check') {
      environment {
        ANSIBLE_VAULT_FILE = credentials('ansible-vault-secret')
      }
      steps {
        ansiColor('xterm') {
          sh 'docker run --rm datagov/datagov-deploy:latest pipenv run ansible-playbook --vault-password-file=$ANSIBLE_VAULT_FILE --inventory inventories/ci --syntax-check site.yml'
        }
      }
    }
    stage('deploy-develop') {
      when { anyOf { branch 'feature/jenkinsfile' } }
      environment {
        ANSIBLE_VAULT_FILE = credentials('ansible-vault-secret')
      }
      steps {
        ansiColor('xterm') {
          sh 'docker run --rm datagov/datagov-deploy:latest pipenv run ansible-playbook --vault-password-file=$ANSIBLE_VAULT_FILE --inventory inventories/ci site.yml'
        }
      }
    }
  }
}
