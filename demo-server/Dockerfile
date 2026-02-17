FROM ubuntu:24.04

# Установка ПОЛНОГО Python 3 + SSH + sudo
RUN apt-get update && \
    DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
        openssh-server \
        sudo \
        python3 \         
        python3-pip \
        iproute2 && \
    rm -rf /var/lib/apt/lists/* && \
    mkdir -p /var/run/sshd /etc/ssh/sshd_config.d

# Настройка SSH (безопасные параметры)
RUN sed -i 's/#\?PermitRootLogin.*/PermitRootLogin no/' /etc/ssh/sshd_config && \
    sed -i 's/#\?PasswordAuthentication.*/PasswordAuthentication no/' /etc/ssh/sshd_config && \
    echo "HostKey /etc/ssh/ssh_host_ed25519_key" > /etc/ssh/sshd_config.d/keys.conf

# Создание пользователя
RUN useradd -m -s /bin/bash ansible && \
    echo "ansible ALL=(ALL) NOPASSWD:ALL" > /etc/sudoers.d/ansible && \
    chmod 440 /etc/sudoers.d/ansible

# Автоматическое добавление SSH-ключа при запуске
COPY setup-keys.sh /usr/local/bin/setup-keys.sh
RUN chmod +x /usr/local/bin/setup-keys.sh

# Healthcheck для Docker
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
    CMD nc -z localhost 22 || exit 1

EXPOSE 22
CMD ["/usr/local/bin/setup-keys.sh"]