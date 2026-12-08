\# Отчёт по лабораторной работе №4: n8n



\## Студент

\- ФИО: Рогунович Анастасия Дмитриевна

\- Группа: СДП-УИР-241



\## Способ установки

Docker Desktop, образ n8nio/n8n



\## Версии

\- n8n: 3.5.4

\- ОС: Windows 11



\## Запуск контейнера

docker run -it -p 5678:5678 -v C:\\n8n-data:/home/node/.n8n -v C:\\n8n-data:/data --name myn8n n8nio/n8n



\## Выполненные задания

\- \[x] 1. Установка и запуск n8n

\- \[x] 2.1. Manual Trigger → Set → Code
## 2.1. Manual Trigger → Set → Code
Собран workflow Manual Trigger → Set → Code.
- Manual Trigger (When clicking 'Execute workflow'): запускает workflow вручную.
- Set (Edit Fields): задаёт payload = "Rogunovich", topic = "lab4/Rogunovich/basic".
- Code (JavaScript): получает данные из Set, выводит в консоль, возвращает объект с полями message, payload, topic.
- Файл: flows/flow-01-manual-set.json
- Скриншот:

  ![02-manual-set-code](../screenshots/02-manual-set-code.png)

\- \[x] 2.2. Code node
## 2.2. Code node
Собран workflow Manual Trigger → Code → NoOp.
- Manual Trigger: запускает workflow вручную.
- Code (JavaScript): использует let, const, if/else, цикл for, массив и объект. Вычисляет средний балл студента Rogunovich и определяет уровень (отличник/хорошист/троечник). Возвращает объект с полем payload.
- NoOp: пустая нода, пропускает данные дальше.
- Файл: flows/flow-02-code.json
- Скриншот:

  ![03-code](../screenshots/03-code.png)
  
\- \[x] 2.3. IF node
## 2.3. IF node
Собран workflow Manual Trigger → Code → IF → (true) NoOp / (false) NoOp.
- Code: вычисляет средний балл (4.33) и уровень ("хорошист").
- IF: ветвление по payload.average >= 4.5.
- Так как 4.33 < 4.5, срабатывает false ветка.
- Файл: flows/flow-03-if.json
- Скриншот:

  ![04-if](../screenshots/04-if.png)

\- \[x] 2.4. Set node
## 2.4. Set node (изменение полей)
Собран workflow Manual Trigger → Set → Code.
- Set (Edit Fields): задаёт payload = "Rogunovich", topic = "lab4/Rogunovich/set", timestamp = текущее время (через выражение {{ $now.toISO() }}).
- Code: выводит "complete msg object" — все поля сообщения целиком.
- Файл: flows/flow-04-set.json
- Скриншот:

  ![05-set](../screenshots/05-set.png)

\- \[x] 2.5. HTTP Request node
## 2.5. HTTP Request node
Собран workflow Manual Trigger → HTTP Request → Code.
- HTTP Request: метод GET, URL = https://api.chucknorris.io/jokes/random.
- Code: показывает результат запроса (шутка, категория, URL).
- Файл: flows/flow-05-http.json
- Скриншот:

  ![06-http](../screenshots/06-http.png)

\- \[x] 2.6. Schedule Trigger
## 2.6. Schedule Trigger
Собран workflow Schedule Trigger → Code.
- Schedule Trigger: интервал Minutes, каждые 1 минуту (для демонстрации).
- Code: возвращает текущее время в ISO-формате, timestamp и читаемом виде.
- Файл: flows/flow-06-schedule.json
- Скриншот:

  ![07-schedule](../screenshots/07-schedule.png)

\- \[x] 3. Redis: создание и удаление ключа
Запущен Redis через Docker (образ redis:7, порт 6379).
Созданы credentials в n8n (Host: host.docker.internal, Port: 6379).

### Workflow 1: Создание и чтение
- Manual Trigger → Redis (Set) → Redis (Get)
- Ключ: Rogunovich, значение: "Привет из n8n, я Rogunovich"
- Файл: flows/flow-09-redis.json
- Скриншот:

  ![08-redis-set-get](../screenshots/08-redis-set-get.png)

### Workflow 2: Удаление и проверка
- Manual Trigger → Redis (Delete) → Redis (Exists)
- Ключ: Rogunovich, результат Exists: 0 (ключ удалён)
- Файл: flows/flow-10-redis.json
- Скриншот:

  ![09-redis-delete-exists](../screenshots/09-redis-delete-exists.png)


\## Выводы

В ходе лабораторной работы я освоила n8n как low-code платформу автоматизации. Установила её через Docker, изучила базовые ноды (Manual Trigger, Set, Code, IF, HTTP Request, Schedule Trigger) и продвинутые (Redis). Настроила взаимодействие n8n с Redis через host.docker.internal, что позволяет контейнеру n8n обращаться к контейнеру Redis на хост-машине. В отличие от Node-RED, в n8n сообщения представляются массивом items, а доступ к данным идёт через $json и $input. Платформа удобна для интеграции внешних API и построения сложных цепочек обработки данных.

