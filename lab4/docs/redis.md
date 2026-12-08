\# Redis: установка и настройка



\## Запуск Redis через Docker

docker run -d --name redis -p 6379:6379 redis:7



\## Настройка credentials в n8n

\- Host: host.docker.internal

\- Port: 6379



\## Workflow 1: Создание и чтение ключа

\- Manual Trigger → Redis (Set) → Redis (Get)

\- Ключ: Rogunovich

\- Значение: произвольная строка



\## Workflow 2: Удаление и проверка

\- Manual Trigger → Redis (Delete) → Redis (Exists)

