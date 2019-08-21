FROM python:3.6-alpine

# Configure pipenv to install to the project directory
ENV PIPENV_VENV_IN_PROJECT=1

# Install build dependencies
RUN apk add \
  gcc \
  git \
  libc-dev \
  libffi-dev \
  make \
  openssl-dev \
  pkgconfig

# Copy ansible and dependency files
COPY Pipfile Pipfile.lock ansible/ /app/

# Install python dependencies and ansible role dependencies
WORKDIR /app
RUN pip install pipenv && pipenv sync
RUN pipenv run ansible-galaxy -vvv install -p roles/vendor -r roles/vendor/requirements.yml
