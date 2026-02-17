#!/bin/bash
set -e

# Генерация хостовых ключей при первом запуске
if [ ! -f /etc/ssh/ssh_host_ed25519_key ]; then
    ssh-keygen -A -t ed25519
fi

# Добавление авторизованного ключа из переменной окружения
if [ -n "$AUTHORIZED_KEY" ]; then
    mkdir -p /home/ansible/.ssh
    echo "$AUTHORIZED_KEY" > /home/ansible/.ssh/authorized_keys
    chmod 700 /home/ansible/.ssh
    chmod 600 /home/ansible/.ssh/authorized_keys
    chown -R ansible:ansible /home/ansible/.ssh
fi

# Запуск SSHD
exec /usr/sbin/sshd -D -e "$@"