\# Redis: установка и настройка



\## Запуск Redis через Docker

docker run -d --name redis -p 6379:6379 redis:7



\## Настройка credentials в n8n

\- Host: host.docker.internal
\- Port: 6379
- Password: (пусто)
- Database: 0
- Имя credential: Rogunovich Redis



\## Workflow 1: Создание и чтение ключа

Файл: flows/flow-09-redis.json
- Manual Trigger → Redis (Set) → Redis (Get)
- Ключ: Rogunovich
- Значение: "Привет из n8n, я Rogunovich"
- Результат Get: значение прочитано из Redis

Скриншот: screenshots/08-redis-set-get.png


\## Workflow 2: Удаление и проверка
Файл: flows/flow-10-redis.json
- Manual Trigger → Redis (Delete) → Redis (Exists)
- Ключ: Rogunovich
- Результат Exists: 0 (ключ удалён)

Скриншот: screenshots/09-redis-delete-exists.png

