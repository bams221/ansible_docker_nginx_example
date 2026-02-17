FROM python:3.12-slim-bookworm

# Системные зависимости
RUN apt-get update && \
    DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
        openssh-client \
        git \
        iputils-ping && \
    rm -rf /var/lib/apt/lists/*

# Настройка SSH
RUN mkdir -p /root/.ssh && \
    printf "Host *\n  StrictHostKeyChecking no\n  UserKnownHostsFile /dev/null\n  IdentitiesOnly yes\n" > /root/.ssh/config && \
    chmod 600 /root/.ssh/config

# КРИТИЧНО: обновление pip + установка ansible-core
COPY requirements.txt .
RUN pip install --upgrade pip setuptools wheel && \
    pip install --no-cache-dir -r requirements.txt

# Установка коллекций
COPY requirements.yml .
RUN ansible-galaxy collection install -r requirements.yml --force

WORKDIR /workspace
VOLUME ["/workspace"]
USER root