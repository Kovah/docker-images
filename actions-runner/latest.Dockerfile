FROM node:24-trixie-slim AS node

FROM python:3.14-slim-trixie

ARG ANSIBLE_VERSION=13.8.0
ARG ANSIBLE_LINT_VERSION=26.10.1

COPY --from=node /usr/local/ /opt/node/

RUN install -m 0755 -d /etc/apt/keyrings \
    && curl -fsSL https://download.docker.com/linux/debian/gpg -o /etc/apt/keyrings/docker.asc \
    && echo "deb [signed-by=/etc/apt/keyrings/docker.asc] https://download.docker.com/linux/debian trixie stable" > /etc/apt/sources.list.d/docker.list \
    && apt-get update \
    && apt-get install -y --no-install-recommends \
        ca-certificates \
        git \
        wget \
        curl \
        jq \
        openssh-client \
        sshpass \
        docker-ce-cli \
        docker-buildx-plugin \
    && ln -sf /opt/node/bin/node /usr/local/bin/node \
    && ln -sf /opt/node/bin/npm /usr/local/bin/npm \
    && ln -sf /opt/node/bin/npx /usr/local/bin/npx \
    && ln -sf /opt/node/bin/corepack /usr/local/bin/corepack \
    && pip install --no-cache-dir --upgrade pip \
    && pip install --no-cache-dir "ansible==${ANSIBLE_VERSION}" \
    && pip install --no-cache-dir "ansible-lint==${ANSIBLE_LINT_VERSION}" \
    && python --version \
    && pip --version \
    && ansible --version \
    && ansible-playbook --version \
    && node --version \
    && npm --version \
    && rm -rf /var/lib/apt/lists/*

RUN mkdir /app
WORKDIR /app
