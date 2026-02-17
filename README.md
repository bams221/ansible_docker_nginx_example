# 🌐 Ansible + Docker Demo: Автоматизация развертывания Nginx

![Ansible](https://img.shields.io/badge/Ansible-2.20+-ee0000?logo=ansible&logoColor=white)
![Docker](https://img.shields.io/badge/Docker-27.2+-2496ED?logo=docker&logoColor=white)

Демонстрационный проект, показывающий **полный цикл автоматизации** с помощью Ansible на примере развёртывания веб-приложения.

---

## 🎯 Что делает проект?

1. **Запускает 3 демо-сервера** в Docker-контейнерах с преднастроенным SSH-доступом
2. **Автоматически настраивает** каждый сервер через Ansible:
   - Устанавливает Nginx
   - Меняет порт с 80 на 8080
   - Разворачивает кастомную веб-страницу с информацией о хосте
3. **Пробрасывает порты** на локальный хост для мгновенной проверки результата

---

## 📋 Требования

- Docker Engine
- Docker Compose
- Bash/Zsh (для генерации ключей)

---

## Быстрый старт

### 1️⃣ Подготовка

```bash
# Генерация SSH-ключей
ssh-keygen -t ed25519 -f ssh-keys/id_demo -N "" -q

# Создание .env файла с публичным ключом
echo "AUTHORIZED_KEY=$(cat ssh-keys/id_demo.pub)" > .env
```

### 2️⃣ Запуск демо-серверов

```bash
docker compose -f docker-compose.servers.yml up -d --wait
```

> ⏳ Дождитесь статуса `healthy` (обычно 10-15 секунд). Проверить:  
> `docker compose -f docker-compose.servers.yml ps`

Чтобы подключиться к серверам по ssh можно выполнить следующую команду:

```bash
sudo ssh -i ./ssh-keys/id_demo -p 8021 ansible@localhost
```

> Порты ssh для серверов: 8021, 8022, 8023

### 3️⃣ Настройка через Ansible

```bash
docker compose -f docker-compose.ansible.yml up
```

---

## 🔍 Проверка работы

```bash
open http://localhost:8081
open http://localhost:8082
open http://localhost:8083
```

Вы увидите кастомную страницу с:

- Именем хоста (web1/web2/web3)
- Датой развёртывания
- Версией Ansible

---

## 📁 Структура проекта

```explorer
/
├── demo-server/               # Образ демо-сервера с SSH
│   ├── Dockerfile
│   └── setup-keys.sh
├── ansible-runner/            # Контейнер для запуска Ansible
│   ├── Dockerfile
│   ├── ansible.cfg
│   ├── requirements.txt       # Python-зависимости
│   └── requirements.yml       # Коллекции Ansible
├── playbooks/
│   └── nginx-deploy.yml       # Основной плейбук
├── inventory/
│   └── docker-hosts.ini       # Инвентарь хостов
├── ssh-keys/                  # Ваши SSH-ключи
├── .env                       # Переменные окружения
├── docker-compose.servers.yml # Запуск демо серверов
├── docker-compose.ansible.yml # Запуск Ansible
└── README.md
```

---

## 🌐 Что происходит под капотом?

1. **Серверы** запускаются в отдельной сети `ansible_demo_net`
2. **Ansible** подключается по SSH, устанавливает Nginx и настраивает конфигурацию
3. **Nginx запускается** через нативную команду
4. **Порты пробрасываются** на хост
