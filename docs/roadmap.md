# Roadmap

These are the near-term priorities for us:

- Keep our ansible playbooks and roles under version control with continuous
  integration tests
- Deploy to all of our environments (sandbox, dev, production, etc) via Ansible
- Deploy services as docker containers instead of configured instances
- Leverage Ansible Playbook Bundles to broker services automatically


Milestone | Status
--------- | ------
Continuous integration   | <img src="https://img.shields.io/badge/status-complete-green.svg" />
Ansible deploy           | <img src="https://img.shields.io/badge/status-complete-green.svg" />
Major upgrades           | <img src="https://img.shields.io/badge/status-started-yellow.svg" />
Harvester stability      | <img src="https://img.shields.io/badge/status-started-yellow.svg" />
Dockerize services       | <img src="https://img.shields.io/badge/status-not_started-lightgrey.svg" />


## In progress

### Major upgrades

OS, frameworks, and libraries must be upgraded to stay in compliance.


### Harvester stability

Ensure harvesters are running successfully and consistently.

- eliminate any sources of duplicate datasets


## Not started

### Dockerize services

We're using [docker-compose](https://docs.docker.com/compose/) for development
already. These docker images are published to [Docker
Hub](https://hub.docker.com/) where they can be composed together but are
currently for development only. We plan to move to a Docker-centric workflow
that allows us to deploy production services as Docker containers.


## Complete

### Continuous Integration

[datagov-deploy](https://github.com/GSA/datagov-deploy) is a huge repo and
difficult to develop on. We're breaking out roles into individual repos that can
are easier to develop and test.

We're using [Molecule](https://molecule.readthedocs.io/en/stable/) to develop and test these roles
locally and on CI.


### Ansible deploy

Ensure ansible consistently deploys the Data.gov Platform.
