FROM node:26-trixie-slim AS node

FROM python:3.15-slim-trixie

ARG ANSIBLE_VERSION=15.1.0
ARG ANSIBLE_LINT_VERSION=26.11.1
ARG FNOX_VERSION=1.54.0

COPY --from=node /usr/local/ /opt/node/

ENV PATH="/opt/node/bin:${PATH}"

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
        libatomic1 \
        openssh-client \
        sshpass \
        docker-ce-cli \
        docker-buildx-plugin \
        vault \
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
         "22b6046d90c5bb9dbaee5e0e37a5007ea823166a0889905b470355b4e8f0a616  fnox-lite-x86_64-unknown-linux-gnu.tar.gz" \
         "efbdbf037027ae04cdc3f78915308720ea2d5401b90c36e72735e192e33ecfdf  fnox-lite-aarch64-unknown-linux-gnu.tar.gz" \
       | sha256sum -c --ignore-missing \
    && tar -xzf fnox-lite-*.tar.gz --no-same-owner -C /usr/local/bin fnox \
    && rm fnox-lite-*.tar.gz

RUN mkdir /app
WORKDIR /app
