FROM node:24-trixie-slim AS node

FROM python:3.14-slim-trixie

ARG ANSIBLE_VERSION=13.8.0
ARG ANSIBLE_LINT_VERSION=26.10.1
ARG FNOX_VERSION=1.50.0

COPY --from=node /usr/local/ /opt/node/

RUN apt-get update \
    && apt-get install -y --no-install-recommends ca-certificates curl \
    && install -m 0755 -d /etc/apt/keyrings \
    && curl -fsSL https://download.docker.com/linux/debian/gpg -o /etc/apt/keyrings/docker.asc \
    && curl -fsSL https://apt.releases.hashicorp.com/gpg -o /etc/apt/keyrings/hashicorp.asc \
    && echo "deb [signed-by=/etc/apt/keyrings/docker.asc] https://download.docker.com/linux/debian trixie stable" > /etc/apt/sources.list.d/docker.list \
    && echo "deb [signed-by=/etc/apt/keyrings/hashicorp.asc] https://apt.releases.hashicorp.com trixie main" > /etc/apt/sources.list.d/hashicorp.list \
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
        vault \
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
    && rm -rf /var/lib/apt/lists/* \
    && cd /tmp \
    && curl -fsSLO "https://github.com/jdx/fnox/releases/download/v${FNOX_VERSION}/fnox-lite-$(uname -m)-unknown-linux-gnu.tar.gz" \
    && printf '%s\n' \
         "533ad3f981c21c3d2cdd1f336c2e488261de4ed18d56d13d9ff2f039f42f011f  fnox-lite-x86_64-unknown-linux-gnu.tar.gz" \
         "9b5209111d35cf29d260b6e313cd093d997f47d93ddca7a331ace20dc9fd7c62  fnox-lite-aarch64-unknown-linux-gnu.tar.gz" \
       | sha256sum -c --ignore-missing \
    && tar -xzf fnox-lite-*.tar.gz --no-same-owner -C /usr/local/bin fnox \
    && rm fnox-lite-*.tar.gz

RUN mkdir /app
WORKDIR /app
